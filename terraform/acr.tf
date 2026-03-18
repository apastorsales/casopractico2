# Registro privado que almacenara las imágenes de contenedores que se desplegarán en el clúster de AKS.
resource "azurerm_container_registry" "main" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"

  # Admin_enabled igual a true siguiendo la recomendación de la guía de la práctica.
  admin_enabled = true

  tags = local.common_tags
}
