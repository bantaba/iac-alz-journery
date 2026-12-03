resource "azurerm_key_vault" "vault" {
  name                            = var.vault_name
  location                        = var.vault_location
  resource_group_name             = var.vault_rg_name
  tenant_id                       = var.tenant_id
  sku_name                        = var.sku_name
  enabled_for_deployment          = var.enabled_for_deployment
  enabled_for_disk_encryption     = var.enabled_for_disk_encryption
  enabled_for_template_deployment = var.enabled_for_template_deployment
  public_network_access_enabled   = var.public_network_access_enabled
  network_acls {
    bypass                     = var.network_acls_bypass
    default_action             = var.network_acls_default_action
    virtual_network_subnet_ids = var.virtual_network_subnet_ids
    ip_rules                   = var.allowed_ip_ranges
  }
  purge_protection_enabled   = var.purge_protection_enabled
  rbac_authorization_enabled = var.rbac_authorization_enabled
  soft_delete_retention_days = var.soft_delete_retention_days
  tags                       = var.tags
}