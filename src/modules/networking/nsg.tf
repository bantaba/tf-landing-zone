# --- IaaS Spoke NSG ---
resource "azurerm_network_security_group" "spoke_iaas_nsg" {
  name                = "${var.rg_prefix}-nsg-iaas-internal"
  location            = var.location
  resource_group_name = var.spoke_iaas_rg_name

  # Allow inbound from Hub (Firewall)
  security_rule {
    name                       = "Allow_Hub_Inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80,443"
    source_address_prefix      = var.hub_vnet_address
    destination_address_prefix = "*"
  }

  # Allow outbound to Hub (Firewall)
  security_rule {
    name                       = "Allow_Hub_Outbound"
    priority                   = 110
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80,443"
    source_address_prefix      = "*"
    destination_address_prefix = var.hub_vnet_address
  }

  # Deny all other East-West traffic
  security_rule {
    name                       = "Deny_East_West"
    priority                   = 400
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# --- Microservices Spoke NSG ---
resource "azurerm_network_security_group" "spoke_micro_nsg" {
  name                = "${var.rg_prefix}-nsg-micro-internal"
  location            = var.location
  resource_group_name = var.spoke_micro_rg_name

  security_rule {
    name                       = "Allow_IaaS_to_Micro"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80,443"
    source_address_prefix      = var.spoke_iaas_address
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Deny_East_West"
    priority                   = 400
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# --- Associations ---
# resource "azurerm_subnet_network_security_group_association" "iaas_assoc" {
#   subnet_id                 = azurerm_subnet.spoke_iaas_internal.id
#   network_security_group_id = azurerm_network_security_group.spoke_iaas_nsg.id
# }

# resource "azurerm_subnet_network_security_group_association" "micro_assoc" {
#   subnet_id                 = azurerm_subnet.spoke_micro_internal.id
#   network_security_group_id = azurerm_network_security_group.spoke_micro_nsg.id
# }
