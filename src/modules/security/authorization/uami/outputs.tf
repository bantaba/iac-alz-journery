output "uami_name" {
  description = "The name of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.User_identity.name
  sensitive   = false
}

output "uami_client_id" {
  description = "The client ID (application ID) of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.User_identity.client_id
  sensitive   = false
}

output "uami_id" {
  description = "The resource ID of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.User_identity.id
  sensitive   = false
}

output "principal_id" {
  description = "The principal ID (object ID) of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.User_identity.principal_id
  sensitive   = true
}