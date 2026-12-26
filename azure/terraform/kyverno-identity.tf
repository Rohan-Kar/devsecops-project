resource "azurerm_user_assigned_identity" "kyverno" {
  name                = "id-kyverno-acr-reader"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_federated_identity_credential" "kyverno_admission" {
  name                = "kyverno-admission-controller"
  resource_group_name = azurerm_resource_group.main.name
  parent_id           = azurerm_user_assigned_identity.kyverno.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = azurerm_kubernetes_cluster.main.oidc_issuer_url
  subject             = "system:serviceaccount:kyverno:kyverno-admission-controller"
}

resource "azurerm_federated_identity_credential" "kyverno_reports" {
  name                = "kyverno-reports-controller"
  resource_group_name = azurerm_resource_group.main.name
  parent_id           = azurerm_user_assigned_identity.kyverno.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = azurerm_kubernetes_cluster.main.oidc_issuer_url
  subject             = "system:serviceaccount:kyverno:kyverno-reports-controller"
}

output "kyverno_identity_client_id" {
  value = azurerm_user_assigned_identity.kyverno.client_id
}