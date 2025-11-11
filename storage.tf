# Resource Group
#------------------------------------------------------------------------------
# Azure Resource Group
#
# Creates a resource group to host storage resources used for demos/tests.
# - Name: rg-storage-demo
# - Location: East US
#
# Downstream resources reference this group's name and location.
#------------------------------------------------------------------------------
resource "azurerm_resource_group" "rg" {
  name     = "rg-storage-demo"
  location = "East US"
}

# Storage Account
resource "azurerm_storage_account" "storage" {
  name                     = "staccountdemo123"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "dev"
  }
}
