resource "azurerm_resource_group" "main" {
  name     = "rg-${var.application_name}-${var.environment_name}"
  location = var.primary_location
}

resource "random_string" "key_vault_suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_key_vault" "main" {
  name                = "kv-${var.application_name}-${var.environment_name}-${random_string.key_vault_suffix.result}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tenant_id           = "74a6c90d-1b0e-4acc-a2a3-539f5300d129"
  sku_name            = "standard"
  rbac_authorization_enabled = true
}
