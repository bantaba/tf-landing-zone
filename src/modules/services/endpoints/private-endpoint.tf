# This file implements private endpoint configurations.
# The DNS zone links are handled by the dns module.

resource "azurerm_private_endpoint" "this" {
  for_each            = var.private_endpoints
  name                = "pe-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "psc-${each.key}"
    private_connection_resource_id = each.value.target_resource_id
    subresource_names              = each.value.subresource_names
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = each.value.private_dns_zone_ids
  }
  tags = merge(var.tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}
