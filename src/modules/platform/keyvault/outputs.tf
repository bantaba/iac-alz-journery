output "keyvault_id" {
  value       = azurerm_key_vault.this.id
  description = "The ID of the Key Vault."
}

output "keyvault_name" {
  value       = azurerm_key_vault.this.name
  description = "The name of the Key Vault."
}

output "keyvault_server_url" {
  value       = azurerm_key_vault.this.default_team_uri
  description = "The server URL for the Key Vault."
}
