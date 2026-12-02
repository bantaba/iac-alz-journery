resource "azurerm_user_assigned_identity" "user_identity`" {
  name                = var.uami_location
  location            = var.uami_location
  resource_group_name = var.uami_resource_group_name
  tags                = var.tags
}