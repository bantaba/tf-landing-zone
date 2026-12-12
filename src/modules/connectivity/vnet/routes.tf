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
# --- PEERING ---
# Hub to IaaS Spoke
resource "azurerm_virtual_network_peering" "hub_to_iaas" {
  name                         = "hub-to-iaas"
  resource_group_name          =  var.hub_rg_name
  remote_virtual_network_id    = one([for vnet in azurerm_virtual_network.vnet : vnet.id if vnet.name == "lz-default-spoke_iaas-vnet"])
  virtual_network_name         = one([for vnet in azurerm_virtual_network.vnet : vnet.name if vnet.name == "lz-default-hub-vnet"])
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
}

# Hub to PaaS Spoke
resource "azurerm_virtual_network_peering" "hub_to_paas" {
  name                         = "hub-to-paas"
  resource_group_name          = var.hub_rg_name
  remote_virtual_network_id    = one([for vnet in azurerm_virtual_network.vnet : vnet.id if vnet.name == "lz-default-spoke_paas-vnet"])
  virtual_network_name         = one([for vnet in azurerm_virtual_network.vnet : vnet.name if vnet.name == "lz-default-hub-vnet"])
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

# Hub to Microservices Spoke
resource "azurerm_virtual_network_peering" "hub_to_micro" {
  name                         = "hub-to-micro"
  resource_group_name          = var.hub_rg_name
  remote_virtual_network_id    = one([for vnet in azurerm_virtual_network.vnet : vnet.id if vnet.name == "lz-default-spoke_micro-vnet"])
  virtual_network_name         = one([for vnet in azurerm_virtual_network.vnet : vnet.name if vnet.name == "lz-default-hub-vnet"])
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}
