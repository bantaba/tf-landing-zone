# Public IP for Bastion
resource "azurerm_public_ip" "bastion_pip" {
  name                = var.bastion_pip_name
  location            = var.location
  resource_group_name = var.rg_name
  allocation_method   = "Static"
  sku                 = var.pip_sku 
}

# Network Interface for Bastion
resource "azurerm_network_interface" "bastion_nic" {
  name                = var.bastion_nic_name
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration { # TODO: update subnet_id to appropriate value
    name                          = "internal"
    subnet_id                     = azurerm_subnet.gateway.id # GatewaySubnet is required
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.bastion_pip.id
  }
}

#############################################################################
##               BASTION  
#############################################################################

resource "azurerm_bastion_host" "bastion" {
  name                   = var.bastion_name
  location               = var.location
  resource_group_name    = var.rg_name
  sku                    = var.sku
  ip_connect_enabled     = var.ip_connect_enabled
  scale_units            = var.scale_units
  shareable_link_enabled = var.shareable_link_enabled

  ip_configuration {
    name                 = var.ip_configuration_name
    subnet_id            = var.subnet_id
    public_ip_address_id = var.public_ip_address_id
  }


  tunneling_enabled = var.tunneling_enabled
  tags              = var.tags
}