resource "azurerm_container_registry" "main" {
  name                = "rohandevsecopsacr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = {
    project    = "devsecops-project"
    managed_by = "terraform"
  }
}

