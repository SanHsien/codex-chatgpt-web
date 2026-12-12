param(
    [Parameter(Mandatory)]
    [ValidateSet('5.0.6', '6.1.16')]
    [string]$PreviousVersion
)
$ErrorActionPreference = 'Stop'
if ($env:GITHUB_ACTIONS -ne 'true' -or !$env:RUNNER_TEMP) { throw 'This fixture requires a disposable Actions runner' }
$root = Join-Path $env:RUNNER_TEMP "v617-migration-$PreviousVersion"
New-Item -ItemType Directory -Path $root | Out-Null
$oldInstaller = @(Get-ChildItem -LiteralPath 'old-artifact' -Recurse -File -Filter "codex-web-gpt-$PreviousVersion-win-x64.exe")
if ($oldInstaller.Count -ne 1) { throw 'Expected one previous installer' }
$expectedOld = @{
    '5.0.6' = '3F96B0885D46DD69C3C62175D1BD1FF54AAD8D87C171536742407FB7F4377955'
    '6.1.16' = 'C773464233FEE33F8BB4537256A3E852BAFC2E28D93609312000A9E4E1189B1A'
}[$PreviousVersion]
if ((Get-FileHash -LiteralPath $oldInstaller[0].FullName).Hash -cne $expectedOld) { throw 'Wrong previous installer' }
$newInstaller = (Resolve-Path -LiteralPath 'candidate/codex-web-gpt-6.1.17-win-x64.exe').Path
$expected = (Get-Content -Raw -LiteralPath 'candidate/installer.sha256').Trim()
if ((Get-FileHash -LiteralPath $newInstaller).Hash -cne $expected) { throw 'Wrong candidate installer' }

$env:CODEX_CHATGPT_WEB_HOME = Join-Path $root 'core'
$env:CODEX_WEB_GPT_LAUNCHER_DATA_DIR = Join-Path $root 'launcher'
$env:CODEX_HOME = Join-Path $root 'codex'
$registry = 'HKCU:\Software\d1a6026a-6210-588e-9a2b-da3936f94e02'
if (Test-Path -LiteralPath $registry) { throw 'Expected a clean Windows runner' }

function Install-Package([string]$file) {
    $install = Start-Process -FilePath (Resolve-Path -LiteralPath $file).Path -ArgumentList '/S','/currentuser' -Wait -PassThru -WindowStyle Hidden
    if ($install.ExitCode -ne 0) { throw "Installer exit code: $($install.ExitCode)" }
    $registered = (Get-ItemProperty -LiteralPath $registry -Name InstallLocation).InstallLocation
    $exe = Join-Path $registered 'Codex Web GPT.exe'
    if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Launcher was not registered and installed' }
    return $exe
}

function Assert-LauncherVersion([string]$exe, [string]$expectedVersion) {
    $env:CODEX_WEB_GPT_SMOKE_FILE = Join-Path $root "$expectedVersion-smoke.json"
    $launcher = Start-Process -FilePath $exe -ArgumentList '--launcher-smoke-test' -Wait -PassThru -WindowStyle Hidden
    if ($launcher.ExitCode -ne 0) { throw "Launcher exit code: $($launcher.ExitCode)" }
    $smoke = Get-Content -Raw -LiteralPath $env:CODEX_WEB_GPT_SMOKE_FILE | ConvertFrom-Json
    if (-not $smoke.ok -or -not $smoke.packaged -or -not $smoke.runtimeVerified -or $smoke.version -cne $expectedVersion) {
        throw "Unexpected startup marker for $expectedVersion"
    }
}

$old = Install-Package $oldInstaller[0].FullName
Assert-LauncherVersion $old $PreviousVersion
$statePath = Join-Path $env:CODEX_WEB_GPT_LAUNCHER_DATA_DIR 'launcher-state.json'
$state = Get-Content -Raw -LiteralPath $statePath | ConvertFrom-Json
$state.language = 'en'
$state.autoStart = $false
$state.keepRunningOnClose = $false
$state | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $statePath -Encoding utf8

$browserPartition = Join-Path $env:CODEX_WEB_GPT_LAUNCHER_DATA_DIR 'Partitions/codex-web-gpt-chatgpt'
New-Item -ItemType Directory -Force -Path $browserPartition,$env:CODEX_HOME | Out-Null
$browserFixture = Join-Path $browserPartition 'upgrade-fixture.txt'
Set-Content -LiteralPath $browserFixture -Value 'isolated-browser-location-fixture' -Encoding utf8
$codexConfig = Join-Path $env:CODEX_HOME 'config.toml'
@(
    'model_reasoning_effort = "medium"',
    '',
    '[mcp_servers.validation_fixture]',
    'command = "fixture-disabled"',
    'enabled = false'
) | Set-Content -LiteralPath $codexConfig -Encoding utf8
$beforeBrowser = (Get-FileHash -LiteralPath $browserFixture).Hash
$beforeCodex = (Get-FileHash -LiteralPath $codexConfig).Hash

& powershell.exe -NoProfile -File ./scripts/install-launcher.ps1 -InstallerPath $newInstaller -ExpectedSha256 $expected
if ($LASTEXITCODE -ne 0) { throw 'Standalone migration failed' }
$new = Join-Path (Get-ItemPropertyValue -LiteralPath $registry -Name InstallLocation) 'Codex Web GPT.exe'
if ($new -cne $old) { throw 'Migration did not retain the previous install location' }
$deadline = [DateTime]::UtcNow.AddSeconds(90)
do {
    $running = @(Get-Process -Name 'Codex Web GPT' -ErrorAction SilentlyContinue | Where-Object Path -CEQ $new)
    $descriptor = Join-Path $env:CODEX_CHATGPT_WEB_HOME 'runtime/launcher-browser.json'
    if ($running.Count -gt 0 -and (Test-Path -LiteralPath $descriptor)) { break }
    Start-Sleep -Milliseconds 500
} until ([DateTime]::UtcNow -ge $deadline)
if (!$running.Count -or !(Test-Path -LiteralPath $descriptor)) { throw 'The upgraded launcher did not relaunch' }
$manifestPath = Join-Path $env:CODEX_CHATGPT_WEB_HOME 'versions/6.1.17-win32-x64/manifest.json'
$manifest = Get-Content -Raw -LiteralPath $manifestPath | ConvertFrom-Json
if ($manifest.appVersion -cne '6.1.17' -or $manifest.arch -cne 'x64') { throw 'Upgraded runtime version mismatch' }
$after = Get-Content -Raw -LiteralPath $statePath | ConvertFrom-Json
if ($after.language -cne 'en' -or $after.autoStart -or $after.keepRunningOnClose) { throw 'Launcher preferences changed' }
if ((Get-FileHash -LiteralPath $browserFixture).Hash -cne $beforeBrowser -or (Get-FileHash -LiteralPath $codexConfig).Hash -cne $beforeCodex) {
    throw 'Synthetic browser or Codex/MCP configuration changed'
}
Write-Output "STANDALONE_MIGRATION_FIXTURES_PRESERVED $PreviousVersion -> 6.1.17 $expected"
