$ErrorActionPreference = 'Stop'
$root = Join-Path $env:RUNNER_TEMP 'v6116-upgrade-evidence'
New-Item -ItemType Directory -Path $root | Out-Null
$oldInstaller = @(Get-ChildItem -LiteralPath 'old-artifact' -Recurse -File -Filter 'codex-web-gpt-5.0.6-win-x64.exe')
if ($oldInstaller.Count -ne 1) { throw 'Expected one v5.0.6 Windows installer' }
$newInstaller = 'new-artifact/codex-web-gpt-6.1.16-win-x64.exe'
$expected = 'C773464233FEE33F8BB4537256A3E852BAFC2E28D93609312000A9E4E1189B1A'
if ((Get-FileHash -LiteralPath $newInstaller).Hash -cne $expected) { throw 'Wrong v6.1.16 public installer' }
Write-Output "v5.0.6 installer SHA-256: $((Get-FileHash -LiteralPath $oldInstaller[0].FullName).Hash)"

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
Assert-LauncherVersion $old '5.0.6'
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

$new = Install-Package $newInstaller
if ($new -cne $old) { throw 'The newer installer did not retain the previous install location' }
Assert-LauncherVersion $new '6.1.16'
$after = Get-Content -Raw -LiteralPath $statePath | ConvertFrom-Json
if ($after.language -cne 'en' -or $after.autoStart -or $after.keepRunningOnClose) { throw 'Launcher preferences changed' }
if ((Get-FileHash -LiteralPath $browserFixture).Hash -cne $beforeBrowser -or (Get-FileHash -LiteralPath $codexConfig).Hash -cne $beforeCodex) {
    throw 'Synthetic browser or Codex/MCP configuration changed'
}
Write-Output 'MANUAL_UPGRADE_FIXTURES_PRESERVED 5.0.6 -> 6.1.16'
