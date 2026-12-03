output "app_insights_id" {
  description = "The ID of the application insights"
  value       = azurerm_opentelemetry_application_insights\*.id
}
