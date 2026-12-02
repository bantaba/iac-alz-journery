variable "uami_name" {
  type        = string
  description = "The name of the User Assigned Managed Identity"

  validation {
    condition     = can(regex("^[a-zA-Z0-9-_]{3,128}$", var.uami_name))
    error_message = "UAMI name must be 3-128 characters and contain only alphanumeric characters, hyphens, and underscores."
  }
}

variable "uami_location" {
  type        = string
  description = "The Azure region where the User Assigned Managed Identity will be created"
}

variable "uami_resource_group_name" {
  type        = string
  description = "The name of the resource group where the User Assigned Managed Identity will be created"
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the User Assigned Managed Identity"
  default     = {}
}
