<#
.SYNOPSIS
    Builds, packages, and deploys MedicineAssist AI to Azure App Service.
.DESCRIPTION
    1. Builds the project in Release configuration using MSBuild.
    2. Packages necessary runtime files (bin, .aspx, .Master, Content, Web.config, File Uploading).
    3. Deploys the zip package to Azure App Service using Azure CLI.
.EXAMPLE
    .\deploy.ps1
.EXAMPLE
    .\deploy.ps1 -AppName "app-medassist-prod-abc123" -ResourceGroup "rg-medassist-prod"
#>

[CmdletBinding()]
param (
    [string]$AppName = "",
    [string]$ResourceGroup = ""
)

$ErrorActionPreference = "Stop"
$rootDir = $PSScriptRoot

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  MedicineAssist AI - Azure Build & Deploy Tool" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Resolve App Service and Resource Group names if not provided
if (-not $AppName -or -not $ResourceGroup) {
    $tfStatePath = Join-Path $rootDir "terraform\terraform.tfstate"
    if (Test-Path $tfStatePath) {
        Write-Host "`n[1/4] Reading target App Service details from Terraform state..." -ForegroundColor Yellow
        try {
            $tfOutputJson = terraform -chdir="$rootDir\terraform" output -json | ConvertFrom-Json
            if (-not $AppName -and $tfOutputJson.app_service_name) {
                $AppName = $tfOutputJson.app_service_name.value
            }
            if (-not $ResourceGroup -and $tfOutputJson.resource_group_name) {
                $ResourceGroup = $tfOutputJson.resource_group_name.value
            }
        }
        catch {
            Write-Warning "Could not automatically read terraform outputs: $_"
        }
    }
}

if (-not $AppName) {
    $AppName = Read-Host "`nEnter your Azure App Service Name (e.g. app-medassist-prod-xxxxxx)"
}
if (-not $ResourceGroup) {
    $ResourceGroup = Read-Host "Enter your Azure Resource Group Name (e.g. rg-medassist-prod)"
}

Write-Host "Target App Service : $AppName" -ForegroundColor Green
Write-Host "Target Resource Grp: $ResourceGroup" -ForegroundColor Green

# 2. Locate MSBuild
Write-Host "`n[2/4] Locating MSBuild..." -ForegroundColor Yellow
$msBuildExe = $null

$candidates = @(
    "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files (x86)\Microsoft Visual Studio\2019\Enterprise\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files (x86)\Microsoft Visual Studio\2019\Professional\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files (x86)\Microsoft Visual Studio\2019\Community\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\MSBuild.exe",
    "C:\Windows\Microsoft.NET\Framework\v4.0.30319\MSBuild.exe"
)

foreach ($c in $candidates) {
    if (Test-Path $c) {
        $msBuildExe = $c
        break
    }
}

if (-not $msBuildExe) {
    throw "MSBuild.exe was not found. Please install Visual Studio or .NET Framework 4.7.2 Developer Pack."
}
Write-Host "Found MSBuild: $msBuildExe" -ForegroundColor Gray

# 3. Build project
Write-Host "`n[3/4] Compiling project in Release mode..." -ForegroundColor Yellow
$csprojPath = Join-Path $rootDir "MedicineAssistAI.csproj"
& $msBuildExe "$csprojPath" /p:Configuration=Release /t:Build /v:m
if ($LASTEXITCODE -ne 0) {
    throw "Build failed with exit code $LASTEXITCODE."
}
Write-Host "Build succeeded!" -ForegroundColor Green

# 4. Stage deployment package
Write-Host "`n[4/4] Assembling deployment package..." -ForegroundColor Yellow
$buildDir = Join-Path $rootDir "build"
$stagingDir = Join-Path $buildDir "staged"
$zipPath = Join-Path $buildDir "MedicineAssistAI.zip"

if (Test-Path $buildDir) {
    Remove-Item -Path $buildDir -Recurse -Force
}
New-Item -ItemType Directory -Path $stagingDir -Force | Out-Null

# Directories to copy
$foldersToCopy = @("bin", "Content", "Admin", "Guest", "Patient", "File Uploading")
foreach ($folder in $foldersToCopy) {
    $src = Join-Path $rootDir $folder
    $dest = Join-Path $stagingDir $folder
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dest -Recurse -Force
    }
    else {
        New-Item -ItemType Directory -Path $dest -Force | Out-Null
    }
}

# Root files to copy
$filesToCopy = @("Web.config", "Site.Master", "Site1.Master", "default.aspx")
foreach ($file in $filesToCopy) {
    $src = Join-Path $rootDir $file
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $stagingDir -Force
    }
}

# Create deployment Zip
Write-Host "Creating archive $zipPath..." -ForegroundColor Gray
Compress-Archive -Path "$stagingDir\*" -DestinationPath $zipPath -Force
Write-Host "Package created: $([math]::Round((Get-Item $zipPath).Length / 1MB, 2)) MB" -ForegroundColor Green

# 5. Deploy with Azure CLI
$azCmd = Get-Command "az" -ErrorAction SilentlyContinue
if ($azCmd) {
    Write-Host "`nDeploying to Azure App Service via Azure CLI..." -ForegroundColor Yellow
    & az webapp deploy --resource-group "$ResourceGroup" --name "$AppName" --src-path "$zipPath" --type zip
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n==========================================================" -ForegroundColor Green
        Write-Host "  Deployment Completed Successfully!" -ForegroundColor Green
        Write-Host "  App URL: https://$AppName.azurewebsites.net" -ForegroundColor Cyan
        Write-Host "==========================================================" -ForegroundColor Green
    }
    else {
        Write-Warning "Azure CLI deploy returned exit code $LASTEXITCODE. Verify login status via 'az login'."
    }
}
else {
    Write-Host "`nAzure CLI ('az') is not installed or not in PATH." -ForegroundColor Yellow
    Write-Host "Package is ready at: $zipPath" -ForegroundColor Cyan
    Write-Host "To deploy manually:" -ForegroundColor Cyan
    Write-Host "  1. Install Azure CLI: winget install Microsoft.AzureCLI" -ForegroundColor White
    Write-Host "  2. Run: az login" -ForegroundColor White
    Write-Host "  3. Run: az webapp deploy --resource-group `"$ResourceGroup`" --name `"$AppName`" --src-path `"$zipPath`" --type zip" -ForegroundColor White
    Write-Host "Or upload $zipPath via Azure Portal Kudu (Advanced Tools) > Zip Push Deploy." -ForegroundColor White
}
