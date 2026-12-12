[CmdletBinding(DefaultParameterSetName = "ReviewedRelease")]
param(
  [Parameter(Mandatory = $true, ParameterSetName = "LocalMigration")]
  [string]$InstallerPath,
  [Parameter(Mandatory = $true, ParameterSetName = "LocalMigration")]
  [ValidatePattern('^[0-9A-Fa-f]{64}$')]
  [string]$ExpectedSha256
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

if ($PSVersionTable.PSVersion.Major -lt 6) {
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

function Invoke-WithRetry {
  param(
    [Parameter(Mandatory = $true)][scriptblock]$Operation,
    [Parameter(Mandatory = $true)][string]$Label
  )
  for ($Attempt = 1; $Attempt -le 3; $Attempt++) {
    try {
      return & $Operation
    } catch {
      if ($Attempt -eq 3) {
        throw "$Label failed after $Attempt attempts: $($_.Exception.Message)"
      }
      Start-Sleep -Seconds (2 * $Attempt)
    }
  }
}

function Test-IsFullyQualifiedWindowsPath {
  param([AllowEmptyString()][string]$Path)
  return $Path -match '^(?:[A-Za-z]:[\\/]|\\\\[^\\/]+[\\/][^\\/]+(?:[\\/]|$))'
}

# The fork release identity is reviewed before this pin changes. Assets must always originate
# from the maintained fork, never from the upstream repository.
$Repository = "SanHsien/codex-chatgpt-web"
$Version = "5.0.6"

if (-not [Environment]::Is64BitOperatingSystem) {
  throw "The packaged Windows launcher requires 64-bit Windows"
}
$Arch = "x64"

$Temp = $null
try {
  if ($PSCmdlet.ParameterSetName -eq "LocalMigration") {
    $LocalAsset = Get-Item -LiteralPath $InstallerPath
    if ($LocalAsset -isnot [IO.FileInfo] -or $LocalAsset.Name -notmatch '^codex-web-gpt-\d+\.\d+\.\d+-win-x64\.exe$') {
      throw "Select a local Codex Web GPT Windows x64 installer"
    }
    $Installer = $LocalAsset.FullName
    $Expected = $ExpectedSha256.ToLowerInvariant()
  } else {
    $Asset = "codex-web-gpt-$Version-win-$Arch.exe"
    $BaseUrl = "https://github.com/$Repository/releases/download/v$Version"
    $Temp = Join-Path ([System.IO.Path]::GetTempPath()) "codex-web-gpt-$([guid]::NewGuid().ToString('N'))"
    New-Item -ItemType Directory -Path $Temp | Out-Null
    $Installer = Join-Path $Temp $Asset
    $Checksums = Join-Path $Temp "checksums.txt"
    $null = Invoke-WithRetry -Label "Downloading $Asset" -Operation {
      Remove-Item -LiteralPath $Installer -Force -ErrorAction SilentlyContinue
      Invoke-WebRequest "$BaseUrl/$Asset" -OutFile $Installer -TimeoutSec 900 -UseBasicParsing
    }
    $null = Invoke-WithRetry -Label "Downloading checksums.txt" -Operation {
      Remove-Item -LiteralPath $Checksums -Force -ErrorAction SilentlyContinue
      Invoke-WebRequest "$BaseUrl/checksums.txt" -OutFile $Checksums -TimeoutSec 60 -UseBasicParsing
    }
    $Lines = @(Get-Content -LiteralPath $Checksums | Where-Object {
      $_ -match "^[0-9a-f]{64}\s+$([regex]::Escape($Asset))$"
    })
    if ($Lines.Count -ne 1) { throw "checksums.txt must contain one entry for $Asset" }
    $Expected = ($Lines[0] -split "\s+")[0].ToLowerInvariant()
  }
  $Actual = (Get-FileHash -Algorithm SHA256 -LiteralPath $Installer).Hash.ToLowerInvariant()
  if ($Actual -ne $Expected) { throw "SHA-256 verification failed for $([IO.Path]::GetFileName($Installer))" }
  if (Get-Process -Name "Codex Web GPT" -ErrorAction SilentlyContinue) {
    throw "Quit Codex Web GPT before updating it"
  }
  $Process = Start-Process -FilePath $Installer -ArgumentList "/S", "/currentuser" -WindowStyle Hidden -Wait -PassThru
  if ($Process.ExitCode -ne 0) { throw "Installer exited with code $($Process.ExitCode)" }
  $InstallRegistry = "HKCU:\Software\d1a6026a-6210-588e-9a2b-da3936f94e02"
  $InstallLocation = [string](Get-ItemPropertyValue -LiteralPath $InstallRegistry -Name "InstallLocation")
  if (-not (Test-IsFullyQualifiedWindowsPath $InstallLocation)) {
    throw "Installer recorded an invalid InstallLocation: $InstallLocation"
  }
  $Executable = Join-Path $InstallLocation "Codex Web GPT.exe"
  if (-not (Test-Path -LiteralPath $Executable -PathType Leaf)) {
    throw "Installed launcher was not found at $Executable"
  }
  Start-Process -FilePath $Executable
  Write-Host "Installed $Executable"
} finally {
  if ($Temp -and (Test-Path -LiteralPath $Temp -PathType Container)) {
    Remove-Item -LiteralPath (Join-Path $Temp $Asset), (Join-Path $Temp "checksums.txt") -Force -ErrorAction SilentlyContinue
    if (!(Get-ChildItem -LiteralPath $Temp -Force)) {
      [IO.Directory]::Delete($Temp)
    }
  }
}
