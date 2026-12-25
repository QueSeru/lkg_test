terraform {
  # required_version = "1.8.2"
  required_version = "1.11.4"
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.22.0"
    }
    azapi = {
      source  = "azure/azapi"
      version = "=2.3.0"
    }
  }
}

provider "azurerm" {
  features {}
}
provider "azapi" {}
