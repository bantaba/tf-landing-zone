
module "tags" {
  source       = "../../../common/tags"
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  deployed_by  = var.deployed_by
  team         = var.team
  contact      = var.contact
  cost_center  = var.cost_center
  organization = var.organization
  request_id   = var.request_id
  extra_tags   = var.extra_tags
}

resource "azurerm_virtual_network" "vnet" {
  for_each = var.vnets

  name                = "${var.rg_prefix}-${each.key}-vnet"
  location            = var.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  tags                = module.tags.tags
}

resource "azurerm_subnet" "subnet" {
  for_each = local.all_subnets

  name                 = each.value.name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.prefixes
}


