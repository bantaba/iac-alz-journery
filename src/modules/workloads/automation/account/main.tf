resource "azurerm_automation_account" "aa" {
  name                = var.aa_name
  location            = var.aa_location
  resource_group_name = var.aa_rg
  sku_name            = var.aa_sku
  identity {
    type         = var.aa_identity_type
    identity_ids = var.aa_identity_ids
  }
  lifecycle {
    precondition {
      condition = (
        var.aa_identity_type != "UserAssigned" ||
        (
          var.aa_identity_ids != null &&
          length(var.aa_identity_ids) > 0
        )
      )
      error_message = "aa_identity_ids must be specified when aa_identity_type is UserAssigned."
    }
  }
  tags = var.tags
}