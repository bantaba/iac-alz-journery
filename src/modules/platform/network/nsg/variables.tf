variable "nsg_name" {
  type        = string
  nullable    = false
  description = "Specifies the name of the network security group."
}

variable "locaiton" {
  type        = string
  nullable    = false
  description = ""
}

variable "resource_group_name" {
  type        = string
  nullable    = false
  description = ""
}

variable "tags" {
  type        = map(string)
  nullable    = false
  description = ""
}

variable "subnet_ids" {
  type        = set(string)
  nullable    = false
  description = " ID of the Subnet to be associated with the NSG."
}

locals {
  nsg_rules = csvdecode(file("${path.module}/nsg_rules.csv"))

}