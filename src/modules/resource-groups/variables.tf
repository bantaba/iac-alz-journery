
variable "resource_group_name" {
  type        = map(string)
  description = "value"
  nullable    = false
}

variable "tags" {
  description = "value"
  type        = map(string)
  nullable    = false
}

variable "location" {
  description = "value"
  type        = string
  nullable    = false

}