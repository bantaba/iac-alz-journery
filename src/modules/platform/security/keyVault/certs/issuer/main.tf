resource "azurerm_key_vault_certificate_issuer" "issuer" {
  name          = var.kv_cert_issuer_name
  key_vault_id  = var.key_vault_id
  provider_name = var.provider_name
  org_id        = "oneCert"
  account_id    = "try(var.settings.provider_name, null)0000"
  password      = "example-password"
}
