output "hub_vnet_id" {
  description = "The ID of the Hub Virtual Network"
  value       = azurerm_virtual_network.hub.id
}

output "spoke_vnet_id" {
  description = "The ID of the Spoke Virtual Network"
  value       = azurerm_virtual_network.spoke_iaas.id
}

output "hub_vnet_name" {
  description = "The name of the Hub Virtual Network"
  value       = azurerm_virtual_network.hub.name
}

output "spoke_vnet_name" {
  description = "The name of the Spoke Virtual Network"
  value       = azurerm_virtual_network.spoke_iaas.name
}
