resource "azurerm_private_dns_zone" "corp_zone" {
  name                = var.dns_zone_name
  resource_group_name = var.hub_rg_name
  tags                = var.tags

}

resource "azurerm_private_dns_zone_virtual_network_link" "vnet_links" {
  for_each             = var.vnet_links
  name                 = "link-${each.key}"
  private_dns_zone_id  = azurerm_private_dns_zone.corp_zone.id
  virtual_network_id   = each.value.virtual_network_id
  registration_enabled = true
  tags                 = var.tags
}

resource "azurerm_private_dns_a_record" "dns-zone-record" {
  for_each            = var.cname_records
  name                = each.key
  ttl                 = each.value.ttl
  records             = [each.value.target]
  private_dns_zone_id = azurerm_private_dns_zone.corp_zone.id
  tags                = var.tags
}

/*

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