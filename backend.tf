terraform {
  backend "azurerm" {
    resource_group_name = "my-resource-group"
    storage_account_name = "mystoragestate"
    container_name = "tfstate"
    key = " terraform.tfstate"
  }
}