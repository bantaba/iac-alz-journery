resource "azurerm_network_interface" "nic" {
  for_each                       = var.nics
  name                           = each.value
  location                       = var.nic_location
  resource_group_name            = var.nic_resource_group
  accelerated_networking_enabled = var.accelerated_networking_enabled
  ip_forwarding_enabled          = var.ip_forwarding_enabled
  #   internal_dns_name_label = 
  ip_configuration {
    name                          = var.ip_configuration_name
    subnet_id                     = nic_subnet_id
    private_ip_address_allocation = var.private_ip_address_allocation
    # primary = 
    # gateway_load_balancer_frontend_ip_configuration_id = 
  }
  tags = var.tags
}