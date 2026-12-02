variable "vnet_name" {
  type        = string
  nullable    = false
  description = "Name of the network module instance."
}

variable "location" {
  type        = string
  nullable    = false
  description = "location of resource"
}

variable "resource_group_name" {
  type        = string
  nullable    = false
  description = "The name of the resource group in which to create the virtual network. "
}

variable "address_space" {
  type = set(string)
  # default     = ["100.64.0.0/10", "172.16.0.0/12", "192.168.0.0/16"]
  nullable    = false
  description = "The address space that is used the virtual network. You can supply more than one address space."
}

variable "tags" {
  type        = map(string)
  description = " A mapping of tags to assign to the resource."
}

variable "subnets" {
  # type = list(string)
  type = map(object({
    name           = string
    address_prefix = list(string)
  }))
  nullable    = false
  description = ""
}