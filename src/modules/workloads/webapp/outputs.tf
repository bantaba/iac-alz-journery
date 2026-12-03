output "webapp_url" {
  description = "The URL of the web app"
  value       = azurerm_webapp.example.default_hostname
}
