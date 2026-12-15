output "sa_id" {
  description = "The resource ID of the storage account"
  value       = azurerm_storage_account.sa.id
  sensitive   = false
}

output "sa_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.sa.name
  sensitive   = false
}

output "sa_key" {
  description = "The primary access key for the storage account"
  value       = azurerm_storage_account.sa.primary_access_key
  sensitive   = true
}

output "sa_secondary_key" {
  description = "The secondary access key for the storage account"
  value       = azurerm_storage_account.sa.secondary_access_key
  sensitive   = true
}

output "sa_connection_string" {
  description = "The primary connection string for the storage account"
  value       = azurerm_storage_account.sa.primary_connection_string
  sensitive   = true
}

output "sa_secondary_connection_string" {
  description = "The secondary connection string for the storage account"
  value       = azurerm_storage_account.sa.secondary_connection_string
  sensitive   = true
}

output "sa_blob_endpoint" {
  description = "The primary blob endpoint URL for the storage account"
  value       = azurerm_storage_account.sa.primary_blob_endpoint
  sensitive   = false
}

output "sa_secondary_blob_endpoint" {
  description = "The secondary blob endpoint URL for the storage account"
  value       = azurerm_storage_account.sa.secondary_blob_endpoint
  sensitive   = false
}

output "sa_queue_endpoint" {
  description = "The primary queue endpoint URL for the storage account"
  value       = azurerm_storage_account.sa.primary_queue_endpoint
  sensitive   = false
}

output "sa_table_endpoint" {
  description = "The primary table endpoint URL for the storage account"
  value       = azurerm_storage_account.sa.primary_table_endpoint
  sensitive   = false
}

output "sa_file_endpoint" {
  description = "The primary file endpoint URL for the storage account"
  value       = azurerm_storage_account.sa.primary_file_endpoint
  sensitive   = false
}

output "sa_location" {
  description = "The Azure region where the storage account is deployed"
  value       = azurerm_storage_account.sa.location
  sensitive   = false
}

output "sa_resource_group_name" {
  description = "The name of the resource group containing the storage account"
  value       = azurerm_storage_account.sa.resource_group_name
  sensitive   = false
}

# output "sa_container_name" {
#   description = "The name of the primary storage container"
#   value       = azurerm_storage_container.sa_container.name
#   sensitive   = false
# }

# output "sa_container_id" {
#   description = "The resource ID of the primary storage container"
#   value       = azurerm_storage_container.sa_container.id
#   sensitive   = false
# }