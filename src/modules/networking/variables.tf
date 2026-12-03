variable "rg_prefix" {
  description = "Prefix for naming resources (e.g., lz-prod)"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
}

variable "hub_address" {
  description = "CIDR block for the Hub VNet (e.g., 10.0.0.0/16)"
  type        = string
}

variable "spoke_address" {
  description = "CIDR block for the Spoke VNet (e.g., 10.1.0.0/16)"
  type        = string
}

variable "hub_rg_name" {
  description = "The name of the Resource Group for the Platform/Hub"
  type        = string
}

variable "spoke_rg_name" {
  description = "The name of the Resource Group for the Workload/Spoke"
  type        = string
}

variable "firewall_ip" {
  description = "The internal IP of the Azure Firewall (used for UDRs)"
  type        = string
  default     = "10.0.0.4"
}
