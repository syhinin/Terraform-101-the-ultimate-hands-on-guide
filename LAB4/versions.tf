terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.11.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.9.1"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-my101app-dev"
    storage_account_name = "sttv89bye28e" # storage account name for rg-my101app-dev
    container_name       = "tfstate"
    key                  = "devops-dev" # Have to be unique for each environment and application
  }
}

# Configure the Microsoft Azure Provider it required
provider "azurerm" {
  features {}
  subscription_id = "526c60e8-d758-4160-8c31-f6836a5b32c2" # Replace with your Azure subscription ID
}
