resource "azurerm_container_registry" "acr" {
  name                = replace("${var.prefix}acr", "/[^a-z0-9]/", "")
  resource_group_name = var.resource_group
  location            = var.location
  sku                 = "Premium"
  admin_enabled       = false

  retention_policy {
    enabled = true
    days    = 30
  }

  tags = var.tags
}
