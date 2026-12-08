output "hub_to_spoke_peering_id" {
  description = "ID of the peering from Hub to Spoke"
  value       = azurerm_virtual_network_peering.hub_to_spoke.id
}

output "spoke_to_hub_peering_id" {
  description = "ID of the peering from Spoke to Hub"
  value       = azurerm_virtual_network_peering.spoke_to_hub.id
}
