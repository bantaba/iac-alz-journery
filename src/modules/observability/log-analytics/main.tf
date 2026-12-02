resource "azurerm_log_analytics_workspace" "law" {
  name                = var.law_name
  location            = var.law_location
  resource_group_name = var.law_rg_name
  sku                 = var.law_sku
  retention_in_days   = var.retention_in_days
  tags                = var.tags
}

resource "azurerm_log_analytics_linked_service" "lals" {
  workspace_id        = azurerm_log_analytics_workspace.law.id
  resource_group_name = azurerm_log_analytics_workspace.law.resource_group_name
  read_access_id      = var.automation_acct_id
}

# resource "azurerm_log_analytics_storage_insights" "lasi" {
#   name                = var.law_storage_insights_name
#   workspace_id        = azurerm_log_analytics_workspace.law.id
#   storage_account_key = var.log_analytics_insights_storage_account_key
#   storage_account_id  = var.log_analytics_storage_insights_storage_account_id
#   resource_group_name = var.law_storage_insights_rg_name != null ? var.law_storage_insights_rg_name : azurerm_log_analytics_workspace.law.resource_group_name
# }

# resource "azurerm_log_analytics_linked_storage_account" "lalsa" {
#   workspace_id = azurerm_log_analytics_workspace.law.id
#   storage_account_ids = var.storage_account_ids
#   resource_group_name = azurerm_log_analytics_workspace.law.resource_group_name
#   data_source_type = var.data_source_type
# }