resource "azurerm_virtual_network" "aks" {
  name                = "vnet-project4-aks-dev"
  address_space       = ["10.40.0.0/16"]
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name

  tags = {
    project     = "project4-kubernetes-cloud-native"
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_subnet" "aks_nodes" {
  name                 = "snet-aks-nodes"
  resource_group_name  = azurerm_resource_group.aks.name
  virtual_network_name = azurerm_virtual_network.aks.name
  address_prefixes     = ["10.40.1.0/24"]
}
