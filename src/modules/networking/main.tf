# --- HUB VNET ---
resource "azurerm_virtual_network" "hub" {
  name                = "${var.rg_prefix}-hub-vnet"
  address_space       = [var.hub_vnet_address]
  location            = var.location
  resource_group_name = var.hub_rg_name
}

# Required Subnets for Platform Services
resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = var.hub_rg_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.0.0/26"] # Standard sizing for VPN Gateway
}

resource "azurerm_subnet" "firewall" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = var.hub_rg_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.1.0/26"]
}

resource "azurerm_subnet" "internal" {
  name                 = "internal"
  resource_group_name  = var.hub_rg_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.2.0/24"]
}

# --- SPOKE VNETS ---
resource "azurerm_virtual_network" "spoke_iaas" {
  name                = "${var.rg_prefix}-spoke-iaas-vnet"
  address_space       = [var.spoke_iaas_address]
  location            = var.location
  resource_group_name = var.spoke_iaas_rg_name
}

resource "azurerm_virtual_network" "spoke_paas" {
  name                = "${var.rg_prefix}-spoke-paas-vnet"
  address_space       = [var.spoke_paas_address]
  location            = var.location
  resource_group_name = var.spoke_paas_rg_name
}

resource "azurerm_virtual_network" "spoke_micro" {
  name                = "${var.rg_prefix}-spoke-micro-vnet"
  address_space       = [var.spoke_micro_address]
  location            = var.location
  resource_group_name = var.spoke_micro_rg_name
}

# --- ROUTE TABLES (UDR) ---
# Every spoke must route 0.0.0.0/0 to the Firewall IP
resource "azurerm_route_table" "spoke_rt" {
  name                = "${var.rg_prefix}-spoke-rt"
  location            = var.location
  resource_group_name = var.spoke_iaas_rg_name

  route {
    name                   = "to-firewall"
    address_prefix         = "0.0.0.0/0"
    next_hop_in_ip_address = "10.0.1.4"  # The IP of the Azure Firewall
    next_hop_type          = "VnetLocal" # ["Internet" "None" "VirtualAppliance" "VirtualApplianceEcmp" "VirtualNetworkGateway" "VnetLocal"]
  }
}

resource "azurerm_subnet" "spoke_iaas_internal" {
  name                 = "internal"
  resource_group_name  = var.spoke_iaas_rg_name
  virtual_network_name = azurerm_virtual_network.spoke_iaas.name
  address_prefixes     = ["10.1.0.0/24"]
  route_table_id       = azurerm_route_table.spoke_rt.id
}

# --- PEERING ---
# Hub to IaaS Spoke
resource "azurerm_virtual_network_peering" "hub_to_iaas" {
  name                      = "hub-to-iaas"
  resource_group_name       = var.hub_rg_name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
  virtual_network_name      = azurerm_virtual_network.hub.name
  #   remote_virtual_network_name = azurerm_virtual_network.spoke_iaas.name
  #   remote_subnet_id            = azurerm_subnet.spoke_iaas_internal.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
}

# Hub to PaaS Spoke
resource "azurerm_virtual_network_peering" "hub_to_paas" {
  name                      = "hub-to-paas"
  resource_group_name       = var.hub_rg_name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
  virtual_network_name      = azurerm_virtual_network.hub.name
  #   remote_virtual_network_name = azurerm_virtual_network.spoke_paas.name
  #   remote_subnet_id            = "NOT_DEFINED_YET" # Add actual subnet ID here
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

# Hub to Microservices Spoke
resource "azurerm_virtual_network_peering" "hub_to_micro" {
  name                      = "hub-to-micro"
  resource_group_name       = var.hub_rg_name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
  #   remote_virtual_network_name = azurerm_virtual_network.spoke_micro.name
  #   remote_subnet_id            = "NOT_DEFINED_YET"
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}