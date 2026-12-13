output "gateway_id" {
  description = "The ID of the VPN gateway."
  value       = azurerm_virtual_network_gateway.vpn_gateway.id
}

output "public_ip" {
  description = "The public IP address of the VPN gateway."
  value       = azurerm_public_ip.vpn_gateway_ip.ip_address
}
