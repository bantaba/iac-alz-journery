output "identity_id" {
 value = azurerm_user_assigned_identity.this.id
 description = "The ID of the managed identity."
}

output "identity_name" {
 value = azurerm_user_assigned_identity.this.name
 description = "The name of the managed identity."
}
