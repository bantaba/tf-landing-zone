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

# output "rg_ids" {
#   value = {
#     for id, rg in azurerm_resource_group : id => rg.id
#   }
# }

# output "resource_group_location" {
#   value = {
#     for locaiton in keys(var.resource_group_name) : location => azurerm_resource_group.rg[location].location
#   }
# }