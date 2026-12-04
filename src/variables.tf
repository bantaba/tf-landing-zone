variable "resource_group_prefix" {
  description = "Prefix for naming resources"
  type        = string
  default     = "lz-prod"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "West US"
}

variable "platform_rg_name" {
  description = "Name of the Resource Group for the Platform"
  type        = map(string)
  nullable    = false
}

variable "hub_vnet_address" {
  description = "CIDR for the Hub VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "spoke_vnet_address_iaas" {
  description = "CIDR for the IaaS Spoke VNet"
  type        = string
  default     = "10.1.0.0/16"
}

variable "spoke_vnet_address_paas" {
  description = "CIDR for the PaaS Spoke VNet"
  type        = string
  default     = "10.2.0.0/16"
}

variable "spoke_vnet_address_micro" {
  description = "CIDR for the Microservices Spoke VNet"
  type        = string
  default     = "10.3.0.0/16"
}