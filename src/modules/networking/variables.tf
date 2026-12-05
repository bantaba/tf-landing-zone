variable "rg_prefix" {
  description = "Prefix for naming resources (e.g., lz-prod)"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

# Hub Networking
variable "hub_vnet_address" {
  description = "CIDR for Hub VNet"
  type        = string
}

# Spoke Networking
variable "spoke_iaas_address" {
  description = "CIDR for IaaS Spoke"
  type        = string
}

variable "spoke_paas_address" {
  description = "CIDR for PaaS Spoke"
  type        = string
}

variable "spoke_micro_address" {
  description = "CIDR for Microservices Spoke"
  type        = string
}

# Resource Group Names
variable "hub_rg_name" {
  description = "Name of the Resource Group for the Hub Networking"
  type        = string
}

variable "spoke_iaas_rg_name" {
  description = "Name of the Resource Group for the IaaS Spoke"
  type        = string
}

variable "spoke_paas_rg_name" {
  description = "Name of the Resource Group for the PaaS Spoke"
  type        = string
}

variable "spoke_micro_rg_name" {
  description = "Name of the Resource Group for the Microservices Spoke"
  type        = string
}

# Firewall/Gateway Config
variable "firewall_policy_name" {
  description = "Name of the Network Security Group/Firewall Policy"
  type        = string
  default     = "fw-policy-01"
}




# NSG Variables
variable "allow_internal_traffic" {
  type        = bool
  description = "Allow internal traffic between spokes"
  default     = true
}

#TODO: modularize to mgmt module
# Observability Variables
# variable "log_analytics_workspace_id" {
#   type        = string
#   description = "The ID of the Log Analytics Workspace for Flow Logs"
# }
