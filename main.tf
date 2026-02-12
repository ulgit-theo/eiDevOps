terraform {
required_providers {
azurerm = {
source  = "hashicorp/azurerm"
version = "~> 3.0"
}
}
}
provider "azurerm" {
features {}
}

# 1. Appel du module Resource Group
module "resource_group" {
  source      = "./modules/resource-group"
  rg_name     = "rg-projet-final"
  location    = "West Europe"
  environment = "production"
}

# 2. Appel du module Network
module "network" {
  source      = "./modules/network"
  rg_name     = module.resource_group.rg_name      # Dépendance implicite
  location    = module.resource_group.rg_location
  environment = "production"
}

# 3. Appel du module Compute
module "compute" {
  source    = "./modules/compute"
  rg_name   = module.resource_group.rg_name
  location  = module.resource_group.rg_location
  subnet_id = module.network.subnet_id             # Récupération de l'output du réseau
  vm_name   = "vm-projet-final"
}