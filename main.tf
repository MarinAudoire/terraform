terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "7ba6907a-62ba-43f3-8c37-c5b895cbc602"
}

data "azurerm_resource_group" "ressourceGroup" {
  name = "ressourceGroup"
}


resource "azurerm_virtual_network" "network1" {
  name                = "network1"
  address_space       = ["10.0.0.0/16"]
  location            = data.azurerm_resource_group.example.location
  resource_group_name = data.azurerm_resource_group.example.name
}

