output "network_manager_id" {
  value = azurerm_network_manager.netmgr.id
}

output "network_manager_network_group_name" {
  value = azurerm_network_manager.netmgr.resource_group_name
}

output "netmgr_ng_id" {
  value = azurerm_network_manager_network_group.netmgr_ng.id
}

output "netmgr_cc" {
  value = azurerm_network_manager_connectivity_configuration.netmgr_cc.id
}