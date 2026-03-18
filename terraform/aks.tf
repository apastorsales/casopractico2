# Cluster de Kubernetes gestionado por Azure (AKS). 1 nodo
resource "azurerm_kubernetes_cluster" "main" {
  name                = var.aks_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.aks_kubernetes_version
  sku_tier            = var.aks_sku_tier
  tags                = local.common_tags

  default_node_pool {
    name       = "nodepool1"
    node_count = var.node_count
    vm_size    = var.aks_node_size
  }

  identity {
    type = "SystemAssigned"
  }

  role_based_access_control_enabled = true
  
  # Ignorar cambios no explicitos.
  lifecycle {
    ignore_changes = [
      default_node_pool[0].upgrade_settings
    ]
  }
}

# Asignación de rol para permitir que AKS extraiga imágenes del ACR.
resource "azurerm_role_assignment" "aks_acr_pull_cluster_identity" {
  principal_id         = azurerm_kubernetes_cluster.main.identity[0].principal_id
  role_definition_name = "AcrPull"
  scope                = azurerm_container_registry.main.id
}

resource "azurerm_role_assignment" "aks_acr_pull_kubelet_identity" {
  principal_id         = azurerm_kubernetes_cluster.main.kubelet_identity[0].object_id
  role_definition_name = "AcrPull"
  scope                = azurerm_container_registry.main.id
}
