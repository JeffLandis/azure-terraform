provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "json-storage-rg"
  location = "East US"
}

resource "azurerm_storage_account" "storage" {
  name                     = "jsonstorageacct"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  blob_properties {
    delete_retention_policy {
      days = 7
    }
  }
}

resource "azurerm_storage_container" "json_container" {
  name                  = "jsonfiles"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}

# - Creates a resource group named json-storage-rg.
# - Deploys a Standard LRS (Locally Redundant Storage) blob storage account.
# - Adds a private container named jsonfiles to store your JSON files.

# - You can upload JSON files using Azure CLI, SDKs, or Terraform azurerm_storage_blob if you want to automate uploads.
# - If you're planning to access this from an app, consider setting up a shared access signature (SAS) or managed identity for secure access.
