resource "azurerm_private_dns_zone" "hub_zone" {
  name                = var.dns_zone_name
  resource_group_name = var.dns_zone_rg_name
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "vnet_links" {
  name                  = var.dns_vnet_link_name
  resource_group_name   = azurerm_private_dns_zone.hub_zone.name
  private_dns_zone_name = azurerm_private_dns_zone.hub_zone.name
  virtual_network_id    = var.vnet_id
  registration_enabled  = true
  tags                  = var.tags
}

/*


resource "azurerm_private_dns_a_record" "dns-zone-record" {
  for_each            = var.cname_records
  name                = each.key
  resource_group_name = ""
  zone_name = ""
  ttl                 = each.value.ttl
  records             = [each.value.target]
  tags                = var.tags
}
resource "azurerm_private_dns_zone" "this" {
  for_each            = var.private_dns_zones
  name                = each.value
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each              = local.zone_vnet_links
  name                  = "link-${each.value.vnet_name}"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.this[each.value.zone_name].name
  virtual_network_id    = each.value.vnet_id
  registration_enabled  = false
  tags                  = var.tags
}

*/