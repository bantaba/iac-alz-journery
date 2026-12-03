data "azurerm_subscription" "primary" {}

# Data source for role definition
data "azurerm_role_definition" "builtin_role" {
  role_definition_id = var.role_definition_id
  scope              = data.azurerm_subscription.primary.id
}


resource "azurerm_role_assignment" "role_assignment" {
  scope              = var.scope
  role_definition_id = data.azurerm_role_definition.builtin_role.id #var.role_definition_id
  principal_id       = var.resource_principal_id
  #   principal_type = var.principal_type
  #   condition = 
  #   condition_version = 
  #   delegated_managed_identity_resource_id = 
  #   skip_service_principal_aad_check = 
  #   description = 
}
# data.azurerm_role_definition.roles["KeyVaultAdministratorRole"].role_definition_id
