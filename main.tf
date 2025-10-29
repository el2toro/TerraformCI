terraform {
  required_version = ">=1.3.7"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.43.0"
    }
  }

  cloud {
    organization = "terraform-learn001"

    workspaces {
      name = "terraform-remote-state"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = true
}

resource "azurerm_resource_group" "rg" {
  name     = "pm-platform-rg"
  location = "Central US"
}

resource "azurerm_storage_account" "storage" {
  name                     = "terraformstorage002"
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  resource_group_name      = azurerm_resource_group.rg.name
  account_replication_type = "LRS"
}
