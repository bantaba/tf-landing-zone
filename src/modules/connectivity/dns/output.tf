output "dns_zone_id" {
  description = "The ID of the private DNS zone"
  value       = azurerm_private_dns_zone.hub_zone.id
}

output "dns_zone_info" {
  description = "The name of the private DNS zone"
  value       = values(azurerm_private_dns_zone.hub_zone)
}

# output "private_dns_zone_ids" {
#   description = "Map of Private DNS zone names to their Azure resource IDs."
#   value       = { for k, v in azurerm_private_dns_zone.hub_zone : k => v.id }
# }
