resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = "project4-aks-dev"
  kubernetes_version  = "1.36.5"
  api_server_access_profile {
    authorized_ip_ranges = var.authorized_ip_ranges
  }
  sku_tier                          = "Free"
  role_based_access_control_enabled = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true

  default_node_pool {
    name                         = "system"
    node_count                   = var.node_count
    vm_size                      = var.node_vm_size
    vnet_subnet_id               = azurerm_subnet.aks_nodes.id
    auto_scaling_enabled         = false
    os_disk_size_gb              = 64
    os_disk_type                 = "Managed"
    os_sku                       = "Ubuntu2404"
    type                         = "VirtualMachineScaleSets"
    only_critical_addons_enabled = false
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.aks.id]
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_policy      = "azure"
    pod_cidr            = "10.244.0.0/16"
    service_cidr        = "10.41.0.0/16"
    dns_service_ip      = "10.41.0.10"
    load_balancer_sku   = "standard"
  }

  tags = {
    project     = "project4-kubernetes-cloud-native"
    environment = var.environment
    managed_by  = "terraform"
  }

  depends_on = [
    azurerm_role_assignment.aks_network_contributor
  ]
}
