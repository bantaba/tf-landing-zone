resource "azurerm_public_ip" "vpn_gateway_pip" {
  name                = "${var.rg_prefix}-vpn-pip"
  location            = var.location
  resource_group_name = var.hub_rg_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = "${var.rg_prefix}-vpn-gw"
  location            = var.location
  resource_group_name = var.hub_rg_name
  sku                 = "Basic" #VpnGw1
  type                = "VpnGateway"

  active_active = false
  bgp_enabled   = true

  ip_configuration {
    name                 = "default"
    public_ip_address_id = azurerm_public_ip.vpn_gateway_pip.id
    subnet_id            = azurerm_subnet.gateway.id
  }
}
