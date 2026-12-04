variable "rg_prefix" {
  type        = string
  description = "Prefix for naming resources (e.g., lz-prod)"
}

variable "location" {
  type        = string
  description = "Azure region"
}

# Hub Networking
variable "hub_vnet_address" {
  type        = string
  description = "CIDR for Hub VNet"
}

# Spoke Networking
variable "spoke_iaas_address" {
  type        = string
  description = "CIDR for IaaS Spoke"
}

variable "spoke_paas_address" {
  type        = string
  description = "CIDR for PaaS Spoke"
}

variable "spoke_micro_address" {
  type        = string
  description = "CIDR for Microservices Spoke"
}

# Resource Group Names
variable "hub_rg_name" {
  type = string
}

variable "spoke_iaas_rg_name" {
  type = string
}

variable "spoke_paas_rg_name" {
  type = string
}

variable "spoke_micro_rg_name" {
  type = string
}

# Firewall/Gateway Config
variable "firewall_policy_name" {
  type    = string
  default = "fw-policy-01"
}
