
output "azurerm_monitor_diagnostic_category_type" {
  value = data.azurerm_monitor_diagnostic_categories.this.log_category_types
}

output "azurerm_monitor_diagnostic_category_metrics" {
  value = data.azurerm_monitor_diagnostic_categories.this.metrics
}