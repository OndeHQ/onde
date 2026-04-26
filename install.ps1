#Requires -Version 5.1
[CmdletBinding()]
param(
    [string]$Version = "latest",
    [string]$InstallDir = "$env:USERPROFILE\.onde\bin"
)

$ErrorActionPreference = "Stop"
$Repo = "OndeHQ/onde"
$GitHub = "https://github.com/$Repo"

# Detect platform
$Arch = if ($env:PROCESSOR_ARCHITECTURE -eq "AMD64") { "x86_64" } elseif ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { "aarch64" } else { Write-Error "Unsupported architecture: $($env:PROCESSOR_ARCHITECTURE)"; exit 1 }
$Platform = "windows-$Arch"

# Resolve version
if ($Version -eq "latest") {
    try {
        $Response = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers @{"User-Agent"="PowerShell"}
        $Tag = $Response.tag_name
    } catch {
        Write-Error "Failed to resolve latest release tag: $_"
        exit 1
    }
} else {
    $Tag = $Version
}

$Filename = "onde-$Tag-$Platform.zip"
$DownloadUrl = "$GitHub/releases/download/$Tag/$Filename"
$TmpFile = Join-Path $env:TEMP "onde-install.zip"

Write-Host "Installing onde $Tag for $Platform..."
Write-Host "Downloading from $DownloadUrl"

try {
    Invoke-WebRequest -Uri $DownloadUrl -OutFile $TmpFile -UseBasicParsing
} catch {
    Write-Error "Failed to download: $_"
    exit 1
}

Write-Host "Extracting..."
if (-not (Test-Path $InstallDir)) {
    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
}

Expand-Archive -Path $TmpFile -DestinationPath $InstallDir -Force
Remove-Item $TmpFile -Force

Write-Host ""
Write-Host "onde $Tag installed to $InstallDir\onde.exe"
Write-Host ""
Write-Host "Add to your PATH:"
Write-Host '  $env:PATH = "$env:USERPROFILE\.onde\bin;$env:PATH"'
Write-Host ""
Write-Host "To persist, run:"
Write-Host '  [Environment]::SetEnvironmentVariable("PATH", "$env:USERPROFILE\.onde\bin;" + [Environment]::GetEnvironmentVariable("PATH", "User"), "User")'
Write-Host ""
Write-Host "Verify installation:"
Write-Host "  onde --version"
