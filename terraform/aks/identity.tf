resource "azurerm_user_assigned_identity" "aks" {
  name                = "id-project4-aks-dev"
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name

  tags = {
    project     = "project4-kubernetes-cloud-native"
    environment = var.environment
    managed_by  = "terraform"
  }
}
