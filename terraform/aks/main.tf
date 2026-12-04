resource "azurerm_resource_group" "aks" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    project     = "project4-kubernetes-cloud-native"
    environment = var.environment
    managed_by  = "terraform"
  }
}
