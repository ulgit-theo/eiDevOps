terraform {
  backend "azurerm" {
    resource_group_name  = "rg-projet-final"
    storage_account_name = "401b9b38-6217-4805-aa8e-06e527ed8130"
    container_name       = "tfstate"
    key                  = "projet-final.tfstate"
  }
}