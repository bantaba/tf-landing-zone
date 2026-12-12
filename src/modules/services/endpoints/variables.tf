
variable "resource_group_name" {
  type        = string
  description = "Resource group where Private Endpoints will be created (typically Hub or shared services RG)."
}

variable "location" {
  type        = string
  description = "Azure region for the Private Endpoints."
  nullable    = false
}

variable "subnet_id" {
  type        = string
  description = "Hub subnet ID dedicated to Private Endpoints."
}

# variable "private_endpoints" {
#   description = "Map of Private Endpoints to create."
#   type = map(object({
#     target_resource_id   = string
#     subresource_names    = list(string)
#     private_dns_zone_ids = list(string)
#   }))
#   # default = {
#   #   blob = {
#   #     target_resource_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-example/providers/Microsoft.Storage/storageAccounts/stexample"
#   #     subresource_names    = ["blob"]
#   #     private_dns_zone_ids = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-dns/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net"]
#   #   }
#   # }
# }

variable "subresource_names" {
  description = "A list of sub-resource names of the PaaS service, can be of blob, file, table, or queue, loganalytics, vault, sqlServer, ...  "
  type        = list(string)
  nullable    = false
}


variable "private_dns_zone_id" {
  type = list(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}


# variable "rg_name" {
#   description = "The Name of the resource group. In this case the hub RG"
#   type        = string
#   nullable    = false
# }

# variable "subnet_id" {
#   description = "The subnet ID, This will be Hub Subnet ID "
#   type        = string
#   nullable    = false
# }

variable "private_connection_resource_id" {
  description = "The Resource ID of the PaaS service, can be the IDs of blob, file, table, or queue, loganalytics, vault, sqlServer, ...  "
  type        = string
  nullable    = false
}
# variable "vnet" {
#   description = " A mapping of tags to assign to the resource."
#   type        = map(string)
# }