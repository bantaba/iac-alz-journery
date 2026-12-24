# This module handles the peering connections between Hub and Spoke VNets.
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                      = "${var.peering_name}-hub-to-spoke"
  resource_group_name       = var.hub_rg_name
  virtual_network_name      = var.hub_vnet_name
  remote_virtual_network_id = var.spoke_vnet_id

  allow_virtual_network_access = true
  allow_gateway_transit        = false # Spoke side doesn't need gateway transit usually
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                      = "${var.peering_name}-spoke-to-hub"
  resource_group_name       = var.spoke_rg_name
  virtual_network_name      = var.spoke_vnet_name
  remote_virtual_network_id = var.hub_vnet_id

  allow_virtual_network_access = true
  allow_gateway_transit        = true # Hub side needs gateway transit
}

# Private Link Configuration
resource "azurerm_private_endpoint" "this" {
  count               = var.private_link_enabled ? 1 : 0
  name                = "${var.peering_name}-private-link"
  location            = var.region
  resource_group_name = var.spoke_rg_name
  subnet_id           = var.private_link_subnet_id

  private_service_connection {
    name                           = "connection"
    private_connection_resource_id = var.private_link_service_provider_id
    is_manual_connection           = false
  }
}

# Service Endpoints are managed at the subnet level and are not part of this peering module.
