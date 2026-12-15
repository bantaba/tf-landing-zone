# output "platform_rg_names" {
#   description = "A map of the names of the Resource Groups within the Platform Zone."
#   value       = module.platform-rg.resource_group_names
# }

# output "platform_rg_ids" {
#   description = "A map of the Resource Group IDs within the Platform Zone."
#   value       = module.platform-rg.resource_group_ids
# }

# output "workload_rg_names" {
#   description = "A map of the names of the Resource Groups within the Workload Zone."
#   value       = module.workload-rg.resource_group_names
# }

# output "workload_rg_ids" {
#   description = "A map of the Resource Group IDs within the Workload Zone."
#   value       = module.workload-rg.resource_group_ids
# }

# output "network_ids" {
#   description = ""
#   value       = module.network_hub_spoke.network_ids
# }

# output "vnet_ids" {
#   description = ""
#   value       = module.network_hub_spoke.vnet_ids
# }


# output "subnet_id_list" { # Deprecated resource attribute "enforce_private_link_endpoint_network_policies" used. Refer to the provider documentation for details.
#   description = "The Azure Resource ID of the Hub Virtual Network."
#   value       = module.network_hub_spoke.subnet_ids_list
#   # value = keys(module.network_hub_spoke.subnet_ids_map)
# }

# output "subnet_id_map" {
#   description = "The Azure Resource ID of the Hub Virtual Network.  "
#   value       = module.network_hub_spoke.subnet_ids_map
# }

# output "nsg_names" {
#   description = "The NSG Names"
#   value       = module.network_hub_spoke.nsg_name
# }

# output "nsg_id" {
#   description = "The NSG Names"
#   value       = module.network_hub_spoke.nsg_id
# }

# output "nsg_rule" {
#   description = "Output NSG Rules info"
#   value       = module.network_hub_spoke.nsg_rule_info
# }

# output "nsg_association" {
#   description = "Output NSG Association info"
#   value       = module.network_hub_spoke.nsg_association
# }

# output "route_info" {
#   description = "Output Route info"
#   value       = module.network_hub_spoke.route
# }

# output "hub_2_iaas_peering" {
#   description = "Output Peering info"
#   value       = module.network_hub_spoke.hub_to_iaas_peering
# }

# output "private_dns_zone_ids" {
#   description = "Output Peering info"
#   value       = module.dns.private_dns_zone_ids
# }

# output "private_dns_vnet_links" {
#   description = "Output Peering info"
#   value       = module.dns.private_dns_vnet_links
# }

# output "list_private_dns_zone_ids" {
#   description = "Output Peering info"
#   value       = module.dns.list_private_dns_zone_ids
# }


# output "private_endpoint_id" {
#   description = "Output PE info"
#   value       = module.private_endpoint_plat-sa.private_endpoint_ids_map
# }



