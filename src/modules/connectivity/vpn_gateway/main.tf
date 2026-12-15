module "naming" {
  source        = "../../../common/naming"
  prefix        = "vpn"
  platform_name = var.d
  workload_name = var.name
  environment   = var.environment
  region        = var.location
}

module "tags" {
  source       = "../../../common/tags"
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  extra_tags   = var.extra_tags
}

resource "azurerm_public_ip" "vpn_gateway_ip" {
  name                = "${module.naming.resource_name}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Standard"
  # sku_tier = "Regional"
  allocation_method = "Static"

  tags = module.tags.tags
}

resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = "${module.naming.resource_name}-vgw"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  type                = "Vpn"

  ip_configuration {
    name                 = "default"
    subnet_id            = var.subnet_id
    public_ip_address_id = azurerm_public_ip.vpn_gateway_ip.id
  }

  tags = module.tags.tags
}
