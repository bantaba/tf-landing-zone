module "tags" {
  source       = "../../../../common/tags"
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  deployed_by  = var.deployed_by
  team         = var.team
  contact      = var.contact
  cost_center  = var.cost_center
  organization = var.organization
  request_id   = var.request_id
  extra_tags   = var.extra_tags
}

resource "azurerm_storage_account" "sa" {
  name                              = var.storage_account_name
  location                          = var.sa_location
  resource_group_name               = var.sa_rg_name
  access_tier                       = var.access_tier
  account_tier                      = var.account_tier
  account_kind                      = var.account_kind
  account_replication_type          = var.replication_type
  https_traffic_only_enabled        = var.enable_https_traffic_only
  min_tls_version                   = var.min_tls_version
  infrastructure_encryption_enabled = var.infrastructure_encryption_enabled
  allow_nested_items_to_be_public   = var.allow_nested_items_to_be_public

  # enhanced security
  # default_to_oauth_authentication = var.default_to_oauth_authentication
  shared_access_key_enabled = var.shared_access_key_enabled

  # network access config
  # dynamic "network_rules" {
  #   for_each = var.network_rules_enabled ? [1] : []
  #   content {
  #     ip_rules                   = var.allowed_ip_ranges
  #     default_action             = var.network_rules_default_action
  #     bypass                     = var.network_rules_bypass
  #     virtual_network_subnet_ids = var.allowed_subnet_ids
  #   }
  # } # TODO: enable for later

  # Blob properties for enhanced security
  blob_properties {
    versioning_enabled       = var.blob_versioning_enabled
    change_feed_enabled      = var.blob_change_feed_enabled
    last_access_time_enabled = var.blob_last_access_time_enabled

    dynamic "delete_retention_policy" {
      for_each = var.blob_delete_retention_days > 0 ? [1] : []
      content {
        days = var.blob_delete_retention_days
      }
    }

    dynamic "container_delete_retention_policy" {
      for_each = var.container_delete_retention_days > 0 ? [1] : []
      content {
        days = var.container_delete_retention_days
      }
    }
  }

  lifecycle {
    ignore_changes = [shared_access_key_enabled]
  }

  tags = module.tags.tags
}

# resource "azurerm_storage_blob" "sa_blob" { #working but actual file names being truncated
#   depends_on           = [azurerm_storage_account.sa, azurerm_storage_container.sa_container]
#   for_each             = fileset(".", "${path.module}/fileUploads/*") #TODO: check for existance first
#   name                 = trim(each.key, "${path.module}/fileUploads/")
#   storage_container_id = var.storage_container_id != null ? var.storage_container_id : azurerm_storage_account.sa_container.id  # coalesce(var.storage_container_id, azurerm_storage_account.sa_container.id)
#   type                 = var.sa_blob_type
#   source               = each.key
#   content_md5          = filemd5(each.key)
# } #TODO: fix err: A managed resource "azurerm_storage_account" "sa_container" has not been declared in module.sa.


# resource "azurerm_storage_blob" "sa_blob" { #working but actual file names being truncated
#   depends_on           = [azurerm_storage_account.sa, azurerm_storage_container.sa_container]
#   for_each             = fileset(".", "${path.module}/fileUploads/*") #TODO: check for existance first
#   name                 = trim(each.key, "${path.module}/fileUploads/")
#   storage_container_id = var.storage_container_id != null ? var.storage_container_id : azurerm_storage_account.sa_container.id  # coalesce(var.storage_container_id, azurerm_storage_account.sa_container.id)
#   type                 = var.sa_blob_type
#   source               = each.key
#   content_md5          = filemd5(each.key)
# } #TODO: fix err: A managed resource "azurerm_storage_account" "sa_container" has not been declared in module.sa.

# resource "azurerm_storage_blob" "sa_blob" { #working but actual file names being truncated
#   depends_on           = [azurerm_storage_account.sa, azurerm_storage_container.sa_container]
#   for_each             = fileset(".", "${path.module}/fileUploads/*") #TODO: check for existance first
#   name                 = trim(each.key, "${path.module}/fileUploads/")
#   storage_container_id = var.storage_container_id != null ? var.storage_container_id : azurerm_storage_account.sa_container.id  # coalesce(var.storage_container_id, azurerm_storage_account.sa_container.id)
#   type                 = var.sa_blob_type
#   source               = each.key
#   content_md5          = filemd5(each.key)
# } #TODO: fix err: A managed resource "azurerm_storage_account" "sa_container" has not been declared in module.sa.
