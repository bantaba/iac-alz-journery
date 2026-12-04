output "resource_group_id" {
  description = "The ID of the resource group"
  value       = azurerm_resource_group.example.id
}

output "resource_group_names" {
  value = {
    for name in keys(var.resource_group_name) : name => azurerm_resource_group.rg[name].name
  }
}

output "resource_group_ids" {
  value = {
    for id in keys(var.resource_group_name) : id => azurerm_resource_group.rg[id].id
  }
}
