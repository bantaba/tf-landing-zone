# This module handles the peering connections between Hub and Spoke VNets.
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                = "${var.peering_name}-hub-to-spoke"
  resource_group_name = var.hub_rg_name
  # virtual_network_id        = var.hub_vnet_id
  remote_virtual_network_id    = var.spoke_vnet_id
  virtual_network_name         = ""
  allow_virtual_network_access = true
  allow_gateway_transit        = false # Spoke side doesn't need gateway transit usually
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                = "${var.peering_name}-spoke-to-hub"
  resource_group_name = var.spoke_rg_name
  # virtual_network_id        = var.spoke_vnet_id
  remote_virtual_network_id    = var.hub_vnet_id
  virtual_network_name         = ""
  allow_virtual_network_access = true
  allow_gateway_transit        = true # Hub side needs gateway transit
}
