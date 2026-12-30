
data "azurerm_client_config" "current" {}
variable "admin_ip" {
  type        = string
  description = "Your public IP in CIDR form, allowed to reach the AKS API server"
}

resource "azurerm_kubernetes_cluster" "main" {
  #checkov:skip=CKV_AZURE_115:Private cluster needs VPN or jumpbox; API restricted by authorized IP range instead
  #checkov:skip=CKV_AZURE_116:Kyverno is the policy engine; Azure Policy add-on would double up on a 2 vCPU node
  #checkov:skip=CKV_AZURE_4:Container Insights enabled in the monitoring phase; Log Analytics ingestion costs
  #checkov:skip=CKV_AZURE_117:Disks use platform-managed encryption; CMK disk encryption set planned with Key Vault
  #checkov:skip=CKV_AZURE_170:Lab cluster on Free tier; Standard SLA tier is paid
  #checkov:skip=CKV_AZURE_226:B2ms temp disk too small for a 30 GB ephemeral OS disk
  #checkov:skip=CKV_AZURE_227:Encryption at host needs subscription feature registration; planned
  name                = "aks-devsecops"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix          = "aksdevsecops"
  sku_tier            = "Free"

  automatic_upgrade_channel = "patch"
  node_os_upgrade_channel   = "NodeImage"
  local_account_disabled    = true

  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  api_server_access_profile {
    authorized_ip_ranges = [var.admin_ip]
  }

  azure_active_directory_role_based_access_control {
    azure_rbac_enabled = true
    tenant_id          = data.azurerm_client_config.current.tenant_id
  }

  key_vault_secrets_provider {
    secret_rotation_enabled = true
  }

  oms_agent {
    log_analytics_workspace_id      = azurerm_log_analytics_workspace.main.id
    msi_auth_for_monitoring_enabled = true
  }

  default_node_pool {
    name                         = "system"
    vm_size                      = "Standard_B2s_v2"
    node_count                   = 1
    max_pods                     = 110
    os_disk_size_gb              = 30
    only_critical_addons_enabled = true

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_policy      = "calico"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "user" {
  #checkov:skip=CKV_AZURE_227:Encryption at host needs subscription feature registration; planned
  name                  = "user"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.main.id
  vm_size               = "Standard_B2s_v2"
  node_count            = 1
  max_pods              = 110
  os_disk_size_gb       = 30
  mode                  = "User"
  
  upgrade_settings {
    max_surge = "10%"
  }

}