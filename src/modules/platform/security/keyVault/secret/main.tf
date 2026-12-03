################### Creates KV Secret   
resource "azurerm_key_vault_secret" "kv-secret" {
  name            = var.vault_secret_name
  value           = var.vault_secret_value
  key_vault_id    = var.vault_id
  content_type    = var.content_type
  expiration_date = var.secret_expiration_date #"2022-12-31T00:00:00Z"
  not_before_date = var.not_before_date
  tags            = var.tags

}