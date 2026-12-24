resource "azurerm_container_registry" "main" {
  name                = "rohandevsecopsacr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Premium"
  admin_enabled       = false
  retention_policy_in_days = 7
  data_endpoint_enabled = true
  zone_redundancy_enabled = true
  #checkov:skip=CKV_AZURE_139:GitHub-hosted runner needs public push; move to self-hosted runner + private endpoint later
  #checkov:skip=CKV_AZURE_139:Public access needed for GitHub-hosted runner; private endpoint + self-hosted runner planned
  #checkov:skip=CKV_AZURE_164:Legacy content trust deprecated; images signed with Cosign in pipeline
  #checkov:skip=CKV_AZURE_163:Images scanned with Trivy in pipeline; Defender for Containers planned
  #checkov:skip=CKV_AZURE_166:No quarantine release tool yet; scan gate enforced in pipeline before push
  #checkov:skip=CKV_AZURE_165:Single-region lab; geo-replication not needed, cost

  tags = {
    project    = "devsecops-project"
    managed_by = "terraform"
  }
}

