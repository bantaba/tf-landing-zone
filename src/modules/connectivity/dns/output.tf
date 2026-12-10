output "dns_zone_id" {
  description = "The ID of the private DNS zone"
  value       = azurerm_private_dns_zone.corp_zone.id
}

output "dns_zone_name" {
  description = "The name of the private DNS zone"
  value       = azurerm_private_dns_zone.corp_zone.name
}

/*

output "private_dns_zone_ids" {
  description = "Map of Private DNS zone names to their Azure resource IDs."
  value       = { for k, v in azurerm_private_dns_zone.this : k => v.id }
}
*/