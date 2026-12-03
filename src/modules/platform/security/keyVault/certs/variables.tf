variable "key_vault_id" {
  type        = string
  description = ""
}

variable "cert_name" {
  type        = string
  nullable    = false
  description = ""
}

variable "cert_issuer_name" {
  type        = string
  nullable    = false
  default     = "Self"
  description = "The name of the Certificate Issuer. Possible values include Self (for self-signed certificate), or Unknown (for a certificate issuing authority like Let's Encrypt and Azure direct supported ones)."
  validation {
    condition     = contains(["Self", "Unknown"], var.cert_issuer_name)
    error_message = "Invalid selection, expect one of \"Self\" or \"Unknown\". "
  }
}

variable "key_exportable" {
  type        = bool
  default     = false
  description = ""
}

# TODO: validate in lifecycle to cater for which type is selected per description
variable "key_size" {
  type        = number
  default     = 2048
  description = "The size of the key used in the certificate. Possible values include 2048, 3072, and 4096 for RSA keys, or 256, 384, and 521 for EC keys. This property is required when using RSA keys."
  validation {
    condition     = contains(["2048", "3072", "4096"], var.key_size)
    error_message = ""
  }
}

variable "key_type" {
  type    = string
  default = "RSA"
  validation {
    condition     = contains(["EC", "EC-HSM", "RSA", "RSA-HSM", "oct"], var.key_type)
    error_message = "Can ONLY be one of the follwing: EC, EC-HSM, RSA, RSA-HSM and oct."
  }
}

variable "reuse_key" {
  type        = bool
  default     = false
  description = ""
}

variable "san_dnsNames" {
  type        = list(string)
  nullable    = true
  description = ""
}

variable "lifetime_action" {
  type        = string
  default     = "AutoRenew"
  description = ""
  validation {
    condition     = contains(["AutoRenew", "EmailContacts"], var.lifetime_action)
    error_message = "Can ONLY be of the following: \"AutoRenew\" or \"EmailContacts\"."
  }
}

variable "trigger_lifetime_percentage" {
  type        = number
  default     = 30
  description = ""
}

variable "trigger_days_before_expiry" {
  type        = number
  default     = 30
  description = ""
}

variable "content_type" {
  type        = string
  default     = "application/x-pkcs12"
  description = "The Content-Type of the Certificate."
  validation {
    condition     = contains(["application/x-pkcs12", "application/x-pem-file"], var.content_type)
    error_message = "Can ONLY be of the following: application/x-pkcs12 for a PFX or application/x-pem-file"
  }
}

variable "extended_key_usage" {
  type    = list(string)
  default = ["cRLSign", "dataEncipherment", "decipherOnly", "digitalSignature", "encipherOnly", "keyAgreement", "keyCertSign", "keyEncipherment", "nonRepudiation"]
  validation {
    condition     = contains(["cRLSign", "dataEncipherment", "decipherOnly", "digitalSignature", "encipherOnly", "keyAgreement", "keyCertSign", "keyEncipherment", "nonRepudiation"], var.extended_key_usage)
    error_message = "Can ONLY be a list of the following: cRLSign, dataEncipherment, decipherOnly, digitalSignature, encipherOnly, keyAgreement, keyCertSign, keyEncipherment and nonRepudiation and are case-sensitive."
  }
}

variable "san_dns_names" {
  type        = list(string)
  nullable    = true
  default     = []
  description = ""
}

variable "san_emails" {
  type        = list(string)
  nullable    = true
  default     = []
  description = ""
}

variable "san_upns" {
  type        = list(string)
  nullable    = true
  default     = []
  description = ""
}

# TODO:Add validation to ensure it contains CN=somedomain
variable "subject" {
  type        = string
  description = ""
}

variable "validity_period_in_months" {
  type        = number
  default     = 12
  description = ""
}

variable "tags" {
  type        = map(string)
  description = ""
}