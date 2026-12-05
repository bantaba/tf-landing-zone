# resource "azurerm_network_security_group" "nsg" {
#   name                = var.nsg_name
#   location            = var.locaiton
#   resource_group_name = var.resource_group_name
#   tags                = var.nsg_tags
# }


# resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
#   for_each = {
#     for id in var.subnet_ids : id => id
#     if !contains(["AzureBastionSubnet", "AzureFirewallSubnet", "GatewaySubnet"], split("/", id)[10])
#   }

#   subnet_id                 = each.key
#   network_security_group_id = azurerm_network_security_group.nsg.id
# }

# resource "azurerm_network_security_rule" "nsg_inbound_rule" {
#   depends_on                  = [azurerm_subnet_network_security_group_association.nsg_assoc]
#   count                       = length(local.nsg_rules) #TODO: move the file to top of module, for cleaner mgmt
#   name                        = "${local.nsg_rules[count.index].name}-${count.index}"
#   direction                   = local.nsg_rules[count.index].direction
#   access                      = local.nsg_rules[count.index].access
#   priority                    = local.nsg_rules[count.index].priority # priority to be in the range (100 - 4096)
#   protocol                    = local.nsg_rules[count.index].protocol
#   source_address_prefix       = local.nsg_rules[count.index].source_address_prefix
#   source_port_range           = local.nsg_rules[count.index].source_port_range
#   destination_address_prefix  = local.nsg_rules[count.index].destination_address_prefix
#   destination_port_range      = local.nsg_rules[count.index].destination_port_range
#   description                 = local.nsg_rules[count.index].description
#   network_security_group_name = azurerm_network_security_group.nsg.name
#   resource_group_name         = azurerm_network_security_group.nsg.resource_group_name
# }