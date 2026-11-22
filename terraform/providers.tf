terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  subscription_id = "8f76dc36-b357-4c81-b1ca-57f33f76cda2"
  tenant_id       = "267de468-0312-4e97-b85e-5b2a52eb1949"
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}
