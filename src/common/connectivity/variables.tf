variable "hub_vnet_id" {
  description = "The ID of the Hub VNet"
  type        = string
}

variable "spoke_vnet_id" {
  description = "The ID of the Spoke VNet"
  type        = string
}

variable "hub_rg_name" {
  description = "The Resource Group name for the Hub"
  type        = string
}

variable "spoke_rg_name" {
  description = "The Resource Group name for the Spoke"
  type        = string
}

variable "peering_name" {
  description = "The name of the peering connection"
  type        = string
  default     = "hub-to-spoke-peering"
}

variable "allow_gateway_transit" {
  description = "Whether to allow gateway transit (Hub side)"
  type        = bool
  default     = true
}

variable "allow_virtual_network_access" {
  description = "Whether to allow virtual network access (Spoke side)"
  type        = bool
  default     = true
}

