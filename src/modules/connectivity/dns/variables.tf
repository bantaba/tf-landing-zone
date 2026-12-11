variable "dns_zone_rg_name" {
  description = "The name of the hub resource group"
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


/*


variable "cname_records" {
  description = "A map of CNAME records to create"
  type = map(object({
    ttl    = number
    target = string
  }))
  default = {}
}

variable "dns_zone_rg_name" {
  description = "The name of the resource group for the DNS zone"
  type        = string
}
locals {
  zone_vnet_links = {
    for pair in setproduct(keys(azurerm_private_dns_zone.this), keys(var.virtual_network_ids)) :
    "${pair[0]}-${pair[1]}" => {
      zone_name = pair[0]
      vnet_name = pair[1]
      vnet_id   = var.virtual_network_ids[pair[1]]
    }
  }
}

variable "private_dns_zones" {
  type        = set(string)
  description = "Set of Azure Private Link DNS zone names to provision centrally."
  default = [
    "privatelink.blob.core.windows.net",
    "privatelink.file.core.windows.net",
    "privatelink.vaultcore.azure.net",
    "privatelink.database.windows.net",
    "privatelink.azurecr.io"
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

*/