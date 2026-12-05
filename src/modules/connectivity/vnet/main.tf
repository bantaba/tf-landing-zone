
resource "azurerm_virtual_network" "vnet" {
  for_each = var.vnet

  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.vnet_tags
}

resource "azurerm_subnet" "subnet" {
  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = values(azurerm_virtual_network.vnet)[0].name
  address_prefixes     = each.value.address_prefix


  #   resource_group_name  = var.vnets[each.value.vnet_key].resource_group_name
  #   virtual_network_name = azurerm_virtual_network.vnet[each.value.vnet_key].name
  #   address_prefixes     = each.value.address_prefix
}

