# Terraform Settings Block
terraform {
  required_version = ">= 1.0.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 2.0.0" # Optional but recommended in production
    }
  }

  # Adicione este bloco vazio para habilitar o backend remoto
  backend "azurerm" {}
}


# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# Create Resource Group 
resource "azurerm_resource_group" "rg" {
  location = var.location
  name     = "rg-auladevops-002"
  tags = merge(var.tags, {
    "workspace" = "${terraform.workspace}"
    }
  )
}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  error_404_document = "404.html" # Ajuste conforme seu projeto
  index_document     = "index.html"
}

resource "azurerm_storage_account" "site" {
  name                      = "staccdevopsrg09042026"
  resource_group_name       = azurerm_resource_group.rg.name
  location                  = azurerm_resource_group.rg.location
  account_kind              = "StorageV2"
  account_tier              = "Standard"
  account_replication_type  = "LRS"
  https_traffic_only_enabled  = true

  tags = merge(var.tags, {
    "workspace" = "${terraform.workspace}"
    }
  )
}
