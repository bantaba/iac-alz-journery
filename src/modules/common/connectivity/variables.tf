variable "hub_vnet_id" {
  description = "The ID of the Hub VNet"
  type        = string
}

variable "spoke_vnet_id" {
  description = "The ID of the Spoke VNet"
  type        = string
}

variable "hub_rg_name" {
  description = "The Resource Group name for the Hub"
  type        = string
}

variable "hub_vnet_name" {
  description = "The name of the Hub VNet"
  type        = string
}

variable "spoke_rg_name" {
  description = "The Resource Group name for the Spoke"
  type        = string
}

variable "peering_name" {
  description = "The name of the peering connection"
  type        = string
  default     = "hub-to-spoke-peering"
}

variable "allow_gateway_transit" {
  description = "Whether to allow gateway transit (Hub side)"
  type        = bool
}

variable "spoke_vnet_name" {
  description = "The name of the Spoke VNet."
  type        = string
}

variable "allow_virtual_network_access" {
  description = "Whether to allow virtual network access (Spoke side)"
  type        = bool
  default     = true
}



variable "private_link_service_provider_id" {
  description = "The ID of the private link service provider."
  type        = string
  default     = null
}


variable "region" {

  description = "The Azure region."
  type        = string
}

variable "private_link_enabled" {
  description = "Whether to enable Private Links"
  type        = bool
  default     = false
}

variable "service_endpoint_enabled" {
  description = "Whether to enable Service Endpoints"
  type        = bool
  default     = false
}

variable "private_link_subnet_id" {
  description = "The ID of the subnet for Private Links"
  type        = string
  default     = null
}

variable "service_endpoint_subnet_id" {
  description = "The ID of the subnet for Service Endpoints"
  type        = string
  default     = null
}

