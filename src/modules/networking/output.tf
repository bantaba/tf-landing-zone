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

output "spoke_iaas_vnet_id" {
  value = azurerm_virtual_network.spoke_iaas.id
}

output "spoke_paas_vnet_id" {
  value = azurerm_virtual_network.spoke_paas.id
}

output "spoke_micro_vnet_id" {
  value = azurerm_virtual_network.spoke_micro.id
}

output "firewall_id" {
  value = azurerm_firewall.hub_fw.id
}

output "vpn_gateway_id" {
  value = azurerm_virtual_network_gateway.vpn_gateway.id
}

output "private_dns_zone_id" {
  value = azurerm_private_dns_zone.corp_zone.id
}
output "iaas_nsg_id" {
  value = azurerm_network_security_group.spoke_iaas_nsg.id
}

output "micro_nsg_id" {
  value = azurerm_network_security_group.spoke_micro_nsg.id
}


# NSG Variables
variable "allow_internal_traffic" {
  type        = bool
  description = "Allow internal traffic between spokes"
  default     = true
}

# Observability Variables
variable "log_analytics_workspace_id" {
  type        = string
  description = "The ID of the Log Analytics Workspace for Flow Logs"
}
