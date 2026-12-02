variable "aa_name" {
  type        = string
  nullable    = false
  description = "Specifies the name of the Automation Account."
}

variable "aa_location" {
  type        = string
  nullable    = false
  description = "Specifies the supported Azure location where the resource exists."
}

variable "aa_rg" {
  type        = string
  nullable    = false
  description = "Specifies the supported Azure location where the resource exists."
}

variable "aa_sku" {
  type        = string
  nullable    = false
  description = "The SKU of the account."
  default     = "Basic"
  validation {
    condition     = (contains(["Free", "Basic"], var.aa_sku))
    error_message = "Valid input, can be one of the following: \"Free\" or \"Basic\"."
  }
}

variable "aa_identity_type" {
  type        = string
  nullable    = true
  description = "The type of identity used for this Automation Account. "
  default     = "SystemAssigned"
  validation {
    condition     = (contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], var.aa_identity_type))
    error_message = "Valid input, can be one of the following: \"SystemAssigned\", \"UserAssigned\" or \"SystemAssigned, UserAssigned\"."
  }
}

variable "aa_identity_ids" {
  type        = list(string)
  nullable    = true
  default     = []
  description = "The ID of the User Assigned Identity which should be assigned to this Automation Account."
  #   validation {
  #     condition = contains(["UserAssigned","SystemAssigned, UserAssigned"], var.aa_identity_ids)
  #     error_message = "aa_identity_ids must be provided if aa_identity_type of \"UserAssigned\" or \"SystemAssigned, UserAssigned\" is selected "
  #   }
}

variable "tags" {
  type        = map(string)
  description = ""
}