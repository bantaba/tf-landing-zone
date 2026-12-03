# Hub VNet
resource "azurerm_virtual_network" "hub" {
  name                = "${var.rg_prefix}-hub-vnet"
  address_space       = [var.hub_address]
  location            = var.location
  resource_group_name = var.hub_rg_name
}

# Hub Subnet (Where Firewall and ADDS VMs live)
resource "azurerm_subnet" "hub_internal" {
  name                 = "internal"
  resource_group_name = var.hub_rg_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.0.0/24"]
}

# Spoke VNet
resource "azurerm_virtual_network" "spoke_iaas" {
  name                = "${var.rg_prefix}-spoke-iaas-vnet"
  address_space       = [var.spoke_address]
  location            = var.location
  resource_group_name = var.spoke_rg_name
}

# Spoke Subnet
resource "azurerm_subnet" "spoke_internal" {
  name                 = "internal"
  resource_group_name = var.spoke_rg_name
  virtual_network_name = azurerm_virtual_network.spoke_iaas.name
  address_prefixes     = ["10.1.0.0/24"]
}

# Route Table (UDR)
resource "azurerm_route_table" "spoke_routes" {
  name                = "${var.rg_prefix}-spoke-rt"
  location            = var.location
  resource_group_name = var.spoke_rg_name

  route {
    name                   = "to-hub-firewall"
    address_prefix        = "0.0.0.0/0"
    next_hop              = var.firewall_ip
  }
}

# Associate Route Table with Spoke Subnet
resource "azurerm_subnet_route_table_association" "spoke_assoc" {
  subnet_id      = azurerm_subnet.spoke_internal.id
  route_table_id = azurerm_route_table.spoke_routes.id
}

# Hub to Spoke Peering
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                         = "hub-to-spoke"
  resource_group_name         = var.hub_rg_name
  virtual_network_name        = azurerm_virtual_network.hub.name
  remote_virtual_network_name = azurerm_virtual_network.spoke_iaas.name
  remote_subnet_id            = azurerm_subnet.spoke_internal.id
  allow_virtual_network_access = true
  allow_forwarded_traffic       = true
  allow_gateway_transit         = true
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                         = "spoke-to-hub"
  resource_group_name         = var.spoke_rg_name
  virtual_network_name        = azurerm_virtual_network.spoke_iaas.name
  remote_virtual_network_name = azurerm_virtual_network.hub.name
  remote_subnet_id            = azurerm_subnet.hub_internal.id
  allow_virtual_network_access = true
  allow_forwarded_traffic       = true
  allow_gateway_transit         = false
}
