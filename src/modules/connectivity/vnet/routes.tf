resource "azurerm_route_table" "spoke_rt" {
  name                = "${var.rg_prefix}-spoke-rt"
  location            = var.location
  resource_group_name = var.spoke_iaas_rg_name

  route {
    name                   = var.route-name
    address_prefix         = var.address_prefix
    next_hop_in_ip_address = var.next_hop_in_ip_address # The IP of the Azure Firewall
    next_hop_type          = var.next_hop_type
  }
}