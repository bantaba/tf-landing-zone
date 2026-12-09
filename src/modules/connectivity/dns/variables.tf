variable "hub_rg_name" {
  description = "The name of the hub resource group"
  type        = string
}

variable "dns_zone_name" {
  description = "The name of the private DNS zone"
  type        = string
  default     = "corp-zone"
}

variable "vnet_links" {
  description = "A map of virtual network links to create"
  type = map(object({
    virtual_network_id  = string
    private_endpoint_id = string
  }))
  default = {}
}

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

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}
