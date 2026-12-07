# Requires the Az PowerShell module:
# Install-Module Az -Scope CurrentUser

$ErrorActionPreference = "Stop"

$location = "eastus"
$resourceGroup = "rg-tfstate"
$containerName = "tfstate"

# Sign in and select the subscription where the backend should live.
Connect-AzAccount
# Optional: Set-AzContext -Subscription "YOUR-SUBSCRIPTION-ID"

# Storage account names must be globally unique, lowercase, and 3–24 characters.
$suffix = ([guid]::NewGuid().ToString("N").Substring(0, 8))
$storageAccountName = "tfstate$suffix"

New-AzResourceGroup `
  -Name $resourceGroup `
  -Location $location | Out-Null

$storageAccount = New-AzStorageAccount `
  -ResourceGroupName $resourceGroup `
  -Name $storageAccountName `
  -Location $location `
  -SkuName Standard_LRS `
  -Kind StorageV2 `
  -AllowBlobPublicAccess $false

New-AzStorageContainer `
  -Name $containerName `
  -Context $storageAccount.Context `
  -Permission Off | Out-Null

Write-Host "Backend storage created."
Write-Host "Resource group: $resourceGroup"
Write-Host "Storage account: $storageAccountName"
Write-Host "Container: $containerName"
