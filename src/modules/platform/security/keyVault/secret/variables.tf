variable "vault_secret_name" {
  type        = string
  description = ""
}

variable "vault_secret_value" {
  type        = string
  description = ""
}

variable "vault_id" {
  type        = string
  description = ""
}

variable "secret_expiration_date" {
  type        = string
  description = "requires RFC3339 format, provided natively by time_offset"
}

variable "not_before_date" {
  type        = string
  nullable    = true
  description = "requires RFC3339 format, provided natively by time_offset"
}

variable "content_type" {
  type        = string
  nullable    = true
  default     = "password"
  description = ""
}

variable "tags" {
  type        = map(string)
  description = ""
}