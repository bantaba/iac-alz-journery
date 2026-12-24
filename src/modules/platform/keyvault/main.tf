module "naming" {
  source        = "../common/naming"
  prefix        = var.prefix
  workload_name = var.workload_name
  environment   = var.environment
  region        = var.region
}

module "tags" {
  source       = "../common/tags"
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  extra_tags   = var.extra_tags
}

resource "azurerm_key_vault" "this" {
  name                = module.naming.resource_name
  resource_group_name = var.resource_group_name
  location            = var.region
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"
  rbac_authorization_enabled = false
  tags                = module.tags.tags

  # Note: Secrets and certificates management is separate or handled via standard KV features
}

data "azurerm_client_config" "current" {}
