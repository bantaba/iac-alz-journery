output "kvault_id" {
  description = "The resource ID of the Key Vault"
  value       = azurerm_key_vault.vault.id
  sensitive   = false
}

output "kvault_name" {
  description = "The name of the Key Vault"
  value       = azurerm_key_vault.vault.name
  sensitive   = false
}

output "kvault_uri" {
  description = "The URI of the Key Vault for accessing secrets, keys, and certificates"
  value       = azurerm_key_vault.vault.vault_uri
  sensitive   = false
}

output "kvault_vault_uri" {
  description = "Alias for kvault_uri for backward compatibility"
  value       = azurerm_key_vault.vault.vault_uri
  sensitive   = false
}