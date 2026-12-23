terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "rohantfstate12345"
    container_name       = "tfstate"
    key                  = "infra.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}