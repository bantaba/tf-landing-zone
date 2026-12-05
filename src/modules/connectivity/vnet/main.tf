locals {
  # This builds a flat map of subnets that the resource can easily loop over
  all_subnets = merge([
    for vnet_key, vnet in var.vnets : {
      for subnet_key, subnet in vnet.subnets :
      "${vnet_key}_${subnet_key}" => {
        vnet_name = azurerm_virtual_network.vnet[vnet_key].name
        rg_name   = vnet.rg_name
        name      = subnet.name
        prefixes  = subnet.address_prefix
      }
    }
  ]...)
}

resource "azurerm_virtual_network" "vnet" {
  for_each = var.vnets

  name                = "${var.rg_prefix}-${each.key}-vnet"
  location            = var.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  tags                = var.vnet_tags
}

resource "azurerm_subnet" "subnet" {
  for_each = local.all_subnets

  name                 = each.value.name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.prefixes


  #   resource_group_name  = var.vnets[each.value.vnet_key].resource_group_name
  #   virtual_network_name = azurerm_virtual_network.vnet[each.value.vnet_key].name
  #   address_prefixes     = each.value.address_prefix
}

