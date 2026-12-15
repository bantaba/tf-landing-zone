# This file implements private endpoint configurations.
# The DNS zone links are handled by the dns module.

resource "azurerm_private_endpoint" "private-endpoint" {
  # for_each            = var.private_endpoints
  name                = "pe-sa-tst" # "pe-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "psc-sa-tst"                       #"psc-${each.key}"
    private_connection_resource_id = var.private_connection_resource_id # each.value.target_resource_id
    subresource_names              = var.subresource_names              #ach.value.subresource_names
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = var.private_dns_zone_id # each.value.private_dns_zone_ids
  }

  # dynamic "private_dns_zone_group" {
  #   for_each = length(each.value.private_dns_zone_ids) > 0 ? [1] : []

  #   content {
  #     name                 = "pdzg-${each.key}"
  #     private_dns_zone_ids = each.value.private_dns_zone_ids
  #   }
  # }

  tags = merge(module.tags.tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}
