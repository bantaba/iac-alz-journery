output "network_id" {
  description = "A synthetic identifier for the network module instance."
  value       = azurerm_virtual_network.vnet.id
}

output "subnet_ids_map" {
  value       = { for id, subnet in azurerm_subnet.subnet : id => subnet.id }
  description = "Output as a map (key:value pair)"
}

# To get a clean List: ["id1"]
output "subnet_ids_list" {
  # value = [ for subnet in azurerm_subnet.subnet : subnet.id ]
  value       = values(azurerm_subnet.subnet) # more cleaner
  description = "Output as a list"
}


# To get a unique Set (removes duplicates, though subnet IDs are always unique):
output "subnet_ids_set" {
  value = toset([for subnet in azurerm_subnet.subnet : subnet.id])
  # value = toset(values(azurerm_subnet.subnet))
  description = "Output as set"
}


# output "subnet_ids" { # Gives a Map as output
#   value = { # Leaving it here to point out that this isn't efficient, due t
#     for id in keys(var.subnets) : id => azurerm_subnet.subnet[id].id
# for k,v in var.subnets : k => 
#   }
