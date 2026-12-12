output "private_dns_zone_ids" {
  description = "Map of Private DNS zone names to their Azure resource IDs."
  value       = { for k, v in azurerm_private_dns_zone.private_dns : k => v.id }
}

output "list_private_dns_zone_ids" {
  description = "List of Private DNS zone names to their Azure resource IDs."
  value       = ([for k in azurerm_private_dns_zone.private_dns : k.id])
}

output "private_dns_vnet_links" {
  description = "Map of Private DNS Vnet links  resource IDs."
  # value       = { for k, v in azurerm_private_dns_zone_virtual_network_link.vnet_links : k => v.id }
  value = values(azurerm_private_dns_zone_virtual_network_link.vnet_links)
}
