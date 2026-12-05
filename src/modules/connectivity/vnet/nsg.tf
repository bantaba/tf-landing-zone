resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsg_topology

  name                = each.value.name
  location            = var.location
  resource_group_name = each.value.rg_name
  tags                = var.nsg_tags
}


resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  for_each = {
    for key, subnet in azurerm_subnet.subnet :
    key => subnet
    if (
      !contains(
        ["AzureBastionSubnet", "AzureFirewallSubnet", "GatewaySubnet"],
        subnet.name
      )
      &&
      contains(keys(azurerm_network_security_group.nsg), key)
    )
  }

  subnet_id                 = each.value.id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}

resource "azurerm_network_security_rule" "nsg_rules" {
  for_each = { for rule in local.nsg_rules : "${rule.nsg_key}_${rule.name}" => rule }

  name                       = each.value.name
  priority                   = tonumber(each.value.priority)
  direction                  = each.value.direction
  access                     = each.value.access
  protocol                   = each.value.protocol
  source_address_prefix      = each.value.source_address_prefix
  source_port_range          = each.value.source_port_range
  destination_address_prefix = each.value.destination_address_prefix
  destination_port_range     = each.value.destination_port_range
  description                = each.value.description

  # This is the magic: it looks up the NSG properties from the topology variable
  # using the 'nsg_key' column from your CSV
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_key].name
  resource_group_name         = var.nsg_topology[each.value.nsg_key].rg_name
}