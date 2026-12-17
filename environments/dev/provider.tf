terraform {
	required_providers {
		azurerm = {
			source  = "hashicorp/azurerm"
			version = "5.16.0"
		}
	}

	backend "azurerm" {
        resource_group_name  = "rg-nextops-dev"
        storage_account_name = "stnextopsdev"
        container_name       = "tfstate"
        key                  = "terraform.tfstate"
    }
}

provider "azurerm" {
	features {}
}
