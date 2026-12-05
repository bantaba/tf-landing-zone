# output "network_id" {
#   description = "A synthetic identifier for the network module instance."
#   value       = azurerm_virtual_network.vnet.id
# }

# output "subnet_ids_map" {
#   description = "Output as a map (key:value pair)"
#   value       = { for id, subnet in azurerm_subnet.subnet : id => subnet.id }
# }

# # To get a clean List: ["id1"]
# output "subnet_ids_list" {
#   description = "Output as a list"
#   # value = [ for subnet in azurerm_subnet.subnet : subnet.id ]
#   value = values(azurerm_subnet.subnet) # more cleaner
# }


# # To get a unique Set (removes duplicates, though subnet IDs are always unique):
# output "subnet_ids_set" {
#   description = "Output as set"
#   value       = toset([for subnet in azurerm_subnet.subnet : subnet.id])
# }

## NSG Output
# output "nsg_name" {
#   value = azurerm_network_security_group.nsg.name
# }

# output "nsg_id" {
#   value = azurerm_network_security_group.nsg.id
# }