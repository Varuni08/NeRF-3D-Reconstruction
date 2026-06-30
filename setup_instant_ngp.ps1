param(
    [string]$InstallDirectory = (Join-Path $PSScriptRoot "instant-ngp")
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is required. Install Git and run this script again."
}

if (Test-Path $InstallDirectory) {
    Write-Host "Instant-NGP already exists at: $InstallDirectory"
    exit 0
}

Write-Host "Downloading NVIDIA Instant-NGP..."

git clone --recursive https://github.com/NVlabs/instant-ngp.git $InstallDirectory

if ($LASTEXITCODE -ne 0) {
    throw "Instant-NGP download failed."
}

Write-Host ""
Write-Host "Instant-NGP downloaded successfully."
Write-Host "Location: $InstallDirectory"
Write-Host "Follow NVIDIA's build instructions for your CUDA and Visual Studio setup."