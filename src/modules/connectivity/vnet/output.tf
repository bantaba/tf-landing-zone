output "subnet_ids_map" {
  description = "Output as a map (key:value pair)"
  value       = { for id, subnet in azurerm_subnet.subnet : id => subnet.id }
}

# To get a clean List: ["id1"]
output "subnet_ids_list" {
  description = "Output as a list"
  # value = [ for subnet in azurerm_subnet.subnet : subnet.id ]
  value = values(azurerm_subnet.subnet) # more cleaner
}

output "network_ids" {
  description = ""
  value       = values(azurerm_virtual_network.vnet)
}


# To get a unique Set (removes duplicates, though subnet IDs are always unique):
output "subnet_ids_set" {
  description = "Output as set"
  value       = toset([for subnet in azurerm_subnet.subnet : subnet.id])
}

## NSG Output
output "nsg_name" {
  value = [for nsg in azurerm_network_security_group.nsg : nsg.name]
}

output "nsg_id" {
  value = [for nsg in azurerm_network_security_group.nsg : nsg.id]
}

output "nsg_rule_info" {
  description = "Output nsg rule info"
  value       = values(azurerm_network_security_rule.nsg_rules)
}

output "nsg_association" {
  description = "Ouput nsg association info"
  value       = values(azurerm_subnet_network_security_group_association.nsg_assoc)
}

output "route" {
  description = "Ouput route info"
  value       = values(azurerm_route_table.spoke_rt)
}

output "hub_to_iaas_peering" {
  description = "Ouput peering info"
  value       = values(azurerm_virtual_network_peering.hub_to_iaas)
}