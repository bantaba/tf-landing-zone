variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "dns_zone_name" {
  description = "The name of the private DNS zone"
  type        = string
  default     = "hub-zone"
}

variable "dns_vnet_link_name" {
  description = "he name of the Private DNS Zone Virtual Network Link. "
  type        = string
}

variable "vnet_id" {
  description = "The ID of the Virtual Network that should be linked to the DNS Zone."
  type        = string
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
}




locals {
  zone_vnet_links = {
    for pair in setproduct(keys(azurerm_private_dns_zone.private_dns), keys(var.virtual_network_ids)) :
    "${pair[0]}-${pair[1]}" => {
      zone_name = pair[0]
      vnet_name = pair[1]
      vnet_id   = var.virtual_network_ids[pair[1]]
    }
  }
}


#A list of sub-resource names of the PaaS service, can be of blob, file, table, or queue, loganalytics, vault, sqlServer, ...
variable "private_dns_zones" { # update to be map(set(strings)) # TODO: these costs, just enable ones to be used
  type        = set(string)
  description = "Set of Azure Private Link DNS zone names to provision centrally."
  default = [
    "privatelink.blob.core.windows.net",
    # "privatelink.file.core.windows.net",
    # "privatelink.queue.core.windows.net",
    # "privatelink.table.core.windows.net",
    # "privatelink.web.core.windows.net",
    # "privatelink.dfs.core.windows.net"
  ]
}

variable "virtual_network_ids" {
  type        = map(string)
  description = "Map of VNet names to VNet resource IDs (Hub and Spokes) to link to the Private DNS zones."
  # Example:
  # {
  #   hub     = "/subscriptions/.../virtualNetworks/vnet-hub"
  #   spoke-1 = "/subscriptions/.../virtualNetworks/vnet-spoke-1"
  # }
}

/*
variable "private_dns_zones" {
  description = "Private DNS zones grouped by Azure service type."

  type = map(set(string))

  default = {
    keyvault = [
      "privatelink.vaultcore.azure.net"
    ]

    acr = [
      "privatelink.azurecr.io"
    ]

    storage = [
      "privatelink.blob.core.windows.net",
      "privatelink.dfs.core.windows.net",
      "privatelink.file.core.windows.net",
      "privatelink.queue.core.windows.net",
      "privatelink.table.core.windows.net",
      "privatelink.web.core.windows.net"
    ]

    sql = [
      "privatelink.database.windows.net"
    ]

    postgresql = [
      "privatelink.postgres.database.azure.com"
    ]

    mysql = [
      "privatelink.mysql.database.azure.com"
    ]

    cosmosdb = [
      "privatelink.documents.azure.com"
    ]
  }
}
locals {
  all_private_dns_zones = toset(flatten([
    for service, zones in var.private_dns_zones : tolist(zones)
  ]))
}

resource "azurerm_private_dns_zone" "private" {
  for_each = local.all_private_dns_zones

  name                = each.value
  resource_group_name = azurerm_resource_group.hub.name
}
*/
