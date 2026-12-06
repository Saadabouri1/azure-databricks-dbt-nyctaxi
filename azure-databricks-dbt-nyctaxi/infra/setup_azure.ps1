# Provisionne l'infrastructure Azure : groupe de ressources, stockage ADLS Gen2, workspace Databricks.
# Prérequis : Azure CLI (winget install -e --id Microsoft.AzureCLI) puis `az login`
param(
    [string]$ResourceGroup = "rg-nyctaxi-dbt",
    [string]$Location      = "westeurope",
    [string]$StorageName   = "stnyctaxi$((Get-Random -Maximum 99999))",  # nom unique, minuscules/chiffres
    [string]$Workspace     = "dbw-nyctaxi"
)

az extension add --name databricks --only-show-errors

az group create --name $ResourceGroup --location $Location

az storage account create `
    --name $StorageName --resource-group $ResourceGroup --location $Location `
    --sku Standard_LRS --kind StorageV2 --enable-hierarchical-namespace true

az storage container create --name datalake --account-name $StorageName --auth-mode login

az databricks workspace create `
    --name $Workspace --resource-group $ResourceGroup --location $Location --sku premium

Write-Host "Terminé. Ouvre le workspace depuis le portail Azure > $Workspace > Launch Workspace."
Write-Host "Pense à supprimer les ressources après usage : az group delete --name $ResourceGroup"
