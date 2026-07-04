param(
  [string]$Repo = "leenattress/gratuitous",
  [string]$Version = "latest",
  [string]$InstallDir = "$env:LOCALAPPDATA\\Programs\\gratuitous"
)

$ErrorActionPreference = "Stop"

if (-not $PSBoundParameters.ContainsKey("Repo") -and $env:REPO) {
  $Repo = $env:REPO
}

if (-not $PSBoundParameters.ContainsKey("Version") -and $env:VERSION) {
  $Version = $env:VERSION
}

if (-not $PSBoundParameters.ContainsKey("InstallDir") -and $env:INSTALL_DIR) {
  $InstallDir = $env:INSTALL_DIR
}

$asset = "gratuitous-windows-latest.zip"
if ($Version -eq "latest") {
  $url = "https://github.com/$Repo/releases/latest/download/$asset"
} else {
  $url = "https://github.com/$Repo/releases/download/$Version/$asset"
}

$tmpRoot = Join-Path $env:TEMP ("gratuitous-" + [Guid]::NewGuid().ToString("N"))
$zipPath = Join-Path $tmpRoot $asset
$extractDir = Join-Path $tmpRoot "extracted"
$destExe = Join-Path $InstallDir "gratuitous.exe"

New-Item -ItemType Directory -Path $tmpRoot -Force | Out-Null
New-Item -ItemType Directory -Path $extractDir -Force | Out-Null

try {
  Write-Host "Downloading: $url"
  Invoke-WebRequest -Uri $url -OutFile $zipPath

  Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force

  $sourceExe = Join-Path $extractDir "gratuitous.exe"
  if (-not (Test-Path $sourceExe)) {
    throw "Downloaded archive did not contain gratuitous.exe"
  }

  New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
  Copy-Item -Path $sourceExe -Destination $destExe -Force

  $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
  $pathParts = @()
  if ($userPath) {
    $pathParts = $userPath -split ";"
  }

  if (-not ($pathParts -contains $InstallDir)) {
    $newPath = if ([string]::IsNullOrWhiteSpace($userPath)) {
      $InstallDir
    } else {
      "$userPath;$InstallDir"
    }
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Added to user PATH: $InstallDir"
    Write-Host "Restart terminal to use 'gratuitous' command."
  }

  Write-Host "Installed gratuitous to $destExe"
}
finally {
  Remove-Item -Path $tmpRoot -Recurse -Force -ErrorAction SilentlyContinue
}
