$ErrorActionPreference = "Stop"

$location = "eastus"
$resourceGroup = "rg-tfstate"
$container = "tfstate"
$storageAccount = "tfstate$([guid]::NewGuid().ToString('N').Substring(0, 8))"

# Sign in first with: az login
az account show --output none
if ($LASTEXITCODE -ne 0) { throw "Run 'az login' first." }

az group create `
  --name $resourceGroup `
  --location $location `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Resource group creation failed." }

az storage account create `
  --name $storageAccount `
  --resource-group $resourceGroup `
  --location $location `
  --sku Standard_LRS `
  --kind StorageV2 `
  --allow-blob-public-access false `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Storage account creation failed." }

# Uses Microsoft Entra ID authentication, not an account key.
az storage container create `
  --name $container `
  --account-name $storageAccount `
  --auth-mode login `
  --public-access off `
  --output none
if ($LASTEXITCODE -ne 0) {
  throw "Container creation failed. Check that your signed-in identity has the required blob data permissions."
}

Write-Host "Resource group: $resourceGroup"
Write-Host "Storage account: $storageAccount"
Write-Host "Container: $container"
