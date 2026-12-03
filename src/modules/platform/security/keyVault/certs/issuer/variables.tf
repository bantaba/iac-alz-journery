variable "key_vault_id" {
  type        = string
  description = ""
}

variable "kv_cert_issuer_name" {
  type        = string
  nullable    = false
  description = ""
}

variable "provider_name" {
  type        = string
  nullable    = false
  default     = "OneCertV2-PublicCA"
  description = ""
  validation {
    condition     = contains(["DigiCert", "GlobalSign", "OneCertV2-PrivateCA", "OneCertV2-PublicCA", "SslAdminV2"], var.provider_name)
    error_message = "Invalid selection, expects only one of the following: DigiCert, GlobalSign, OneCertV2-PrivateCA, OneCertV2-PublicCA and SslAdminV2"
  }
}