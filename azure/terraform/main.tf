resource "azurerm_resource_group" "main" {
  name     = "rg-devsecops"
  location = "centralindia"

  tags = {
    Project   = "devsecops-project"
    ManagedBy = "terraform"
  }
}