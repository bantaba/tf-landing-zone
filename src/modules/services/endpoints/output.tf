# output "private_endpoint_ips" {
#   description = "Map of Private Endpoint names to their allocated private IP addresses."
#   value = {
#     for k, v in azurerm_private_endpoint.this :
#     k => v.private_service_connection[0].private_ip_address
#   }
# }

output "private_endpoint_ids_map" {
  description = "Map of private endpoint IDs"
  # value       = { for k, v in azurerm_private_endpoint.private-endpoint : k => v.id }
  value = values(azurerm_private_endpoint.private-endpoint)
}