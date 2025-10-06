terraform {
  backend "azurerm" {
    resource_group_name  = "tf-backend-rg-hajarat"
    storage_account_name = "tfbackendhajarat"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "rg-dummy-hajarat"
  location = "eastus"
}
