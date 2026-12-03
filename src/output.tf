# output.tf
output "platform_rg_id" {
  value = azurerm_resource_group.platform.id
}

output "workload_rg_id" {
  value = azurerm_resource_group.workload.id
}
