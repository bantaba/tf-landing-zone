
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
}

