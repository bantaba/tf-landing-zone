resource "azurerm_private_dns_zone" "corp_zone" {
  name                = "corp.internal"
  resource_group_name = var.hub_rg_name
}

# Link the Hub VNet to the DNS zone
# resource "azurerm_private_zone_group" "hub_dns_link" {
#   name                = "hub-dns-link"
#   resource_group_name = var.hub_rg_name
#   # private_dns_zone_id = azurerm_private_dns_zone.corp_zone.id
#   virtual_network_id = azurerm_virtual_network.hub.id
# }

# # Link the Spoke VNets to the DNS zone
# resource "azurerm_private_zone_group" "spoke_iaas_dns_link" {
#   name                = "iaas-dns-link"
#   resource_group_name = var.spoke_iaas_rg_name
#   # private_dns_zone_id = azurerm_private_dns_zone.corp_zone.id
#   virtual_network_id = azurerm_virtual_network.spoke_iaas.id
# }
