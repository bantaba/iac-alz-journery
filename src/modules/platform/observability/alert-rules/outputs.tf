output "alert_rules_id" {
  description = "The ID of the alert rules"
  value       = azurerm_monitor_metric_alert.example.id
}
