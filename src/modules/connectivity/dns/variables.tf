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

variable "project_name" {
  description = "The name of the project for tagging."
  type        = string
  default     = "platform"
}

variable "environment" {
  description = "The deployment environment (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "The team or individual owner of the resource."
  type        = string
  default     = "infrastructure"
}

variable "deployed_by" {
  description = "The entity or tool that deployed the resource."
  type        = string
  default     = "terraform"
}

variable "team" {
  description = "The specific team responsible for the resource."
  type        = string
  default     = "TBD"
}

variable "contact" {
  description = "The contact person for the resource."
  type        = string
  default     = "TBD"
}

variable "cost_center" {
  description = "The cost center associated with the resource."
  type        = string
  default     = "TBD"
}

variable "organization" {
  description = "The organization owning the resource."
  type        = string
  default     = "TBD"
}

variable "request_id" {
  description = "The specific request ID for the resource."
  type        = string
  default     = "TBD"
}

variable "extra_tags" {
  description = "Additional tags to include."
  type        = map(string)
  default     = {}
}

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
