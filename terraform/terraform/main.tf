data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "rg" {
  name = var.rg_name   # "Kurs2"
}

locals {
  kv_name = lower("kv-${var.kuerzel}-devops")
}

resource "azurerm_key_vault" "kv" {
  name                = local.kv_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  purge_protection_enabled   = false
  soft_delete_retention_days = 7

  # Zugriff für dich
  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id
    secret_permissions = ["Get", "List", "Set", "Delete"]
  }

  # WICHTIG: nie automatisch zerstören (vermeidet Purge-Probleme)
  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_key_vault_secret" "api_token" {
  name         = "apiToken"
  value        = var.api_token_value
  key_vault_id = azurerm_key_vault.kv.id
}

output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "secret_uri" {
  value     = azurerm_key_vault_secret.api_token.id
  sensitive = true
}
