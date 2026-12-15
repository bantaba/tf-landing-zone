module "tags" {
  source        = "../../../common/tags"
  project_name  = var.project_name
  environment    = var.environment
  owner          = var.owner
  deployed_by    = var.deployed_by
  team           = var.team
  contact        = var.contact
  cost_center    = var.cost_center
  organization   = var.organization
  request_id     = var.request_id
  extra_tags     = var.extra_tags
}

resource "azurerm_private_dns_zone" "private_dns" {
  for_each            = var.private_dns_zones
  name                = each.value
  resource_group_name = var.resource_group_name
  tags                = module.tags.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "vnet_links" {
  for_each              = local.zone_vnet_links
  name                  = "link-${each.value.vnet_name}"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.private_dns[each.value.zone_name].name
  virtual_network_id    = each.value.vnet_id
  registration_enabled  = true
  tags                  = module.tags.tags
}
