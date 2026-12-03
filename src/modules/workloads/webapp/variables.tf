variable "hub_vnet_id" {
  type        = string
  description = "The ID of the Hub Virtual Network (provided by Platform)."
}

variable "hub_vnet_id" {
  type        = string
  description = "The ID of the Hub Virtual Network (provided by Platform)."
}

variable "vnet_id" {
  type        = string
  description = "The ID of the Virtual Network (provided by Platform)."
}

variable "subnet_id" {
  type        = string
  description = "The ID of the Subnet for VNet Integration (provided by Platform)."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group."
}

variable "location" {
  type        = string
  description = "The Azure region."
}

variable "workload_name" {
  type        = string
  description = "The specific name of the workload."
}

variable "app_service_sku" {
  type        = string
  default     = "F1"
  description = "The SKU for the App Service Plan."
}

variable "extra_tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags to include."
}

output "webapp_url" {
  value       = azurerm_linux_web_app.default.default_hostname
  description = "The FQDN of the deployed Web App."
}

output "webapp_id" {
  value       = azurerm_linux_web_app.default.id
  description = "The resource ID of the Web App."
}

variable "location" {
  type        = string
  description = "The Azure region."
}

variable "workload_name" {
  type        = string
  description = "The specific name of the workload."
}

variable "app_service_sku" {
  type        = string
  default     = "F1"
  description = "The SKU for the App Service Plan."
}

variable "extra_tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags to include."
}


output "webapp_url" {
  value       = azurerm_linux_web_app.default.default_hostname
  description = "The FQDN of the deployed Web App."
}

output "webapp_id" {
  value       = azurerm_linux_web_app.default.id
  description = "The resource ID of the Web App."
}
