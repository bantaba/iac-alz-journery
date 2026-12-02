
data "azurerm_monitor_diagnostic_categories" "this" {
  resource_id = var.target_resource_id
}

resource "azurerm_monitor_diagnostic_setting" "diagnostics" {
  name                           = var.diagnostics_settings_name
  target_resource_id             = var.target_resource_id
  storage_account_id             = var.storage_account_id
  log_analytics_workspace_id     = var.log_analytics_workspace_id
  log_analytics_destination_type = var.log_analytics_destination_type

  lifecycle {
    precondition {
      condition = (
        var.log_analytics_workspace_id != null ||
        (
          var.log_analytics_destination_type != null &&
          length(var.log_analytics_destination_type) > 0
        )
      )
      error_message = "log_analytics_destination_type must be provided when log_analytics_workspace_id is set."
    }
  }

  dynamic "enabled_log" {
    for_each = data.azurerm_monitor_diagnostic_categories.this.log_category_types

    content {
      category = enabled_log.value
    }
  }

  dynamic "enabled_metric" {
    for_each = data.azurerm_monitor_diagnostic_categories.this.metrics

    content {
      category = enabled_metric.value
    }
  }
}