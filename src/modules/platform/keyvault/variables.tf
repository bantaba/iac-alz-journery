variable "prefix" {
  type        = string
  description = "The prefix to use for resource naming."
  default     = "wk"
}

variable "workload_name" {
  type        = string
  description = "The specific name of the workload."
}

variable "environment" {
  type        = string
  description = "The deployment environment."
}

variable "region" {
  type        = string
  description = "The Azure region."
}

variable "project_name" {
  type        = string
  description = "The project name for tagging."
  default     = "platform"
}

variable "owner" {
  type        = string
  description = "The owner of the resource."
  default     = "infrastructure"
}

variable "extra_tags" {
  type        = map(string)
  description = "Additional tags."
  default     = {}
}

variable "resource_group_name" {
  type        = string
  description = "The Resource Group name for the Key Vault."
}
