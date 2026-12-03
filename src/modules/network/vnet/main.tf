resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.tags
}

resource "azurerm_subnet" "subnet" {
  depends_on           = [azurerm_virtual_network.vnet]
  for_each             = var.subnets
  name                 = each.value.name
  address_prefixes     = each.value.address_prefix
  resource_group_name  = azurerm_virtual_network.vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name  

  # service_endpoints = contains(["CoreInfra", "LabNet", "DB_backend", "CachingTier", "WebFE"], each.value["name"]) ? [
  #   "Microsoft.Storage",
  #   "Microsoft.AzureActiveDirectory",
  #   "Microsoft.KeyVault",
  #   "Microsoft.Sql",
  #   "Microsoft.EventHub",
  #   "Microsoft.Web"
  # ] : []
}

