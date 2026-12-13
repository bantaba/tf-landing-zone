variable "name" {
  description = "The name of the VPN gateway."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the gateway subnet of a virtual network in which the virtual network gateway will be created. It is mandatory that the associated subnet is named GatewaySubnet. "
  type        = string
}

variable "sku" { # ["Basic" "VpnGw1AZ" "VpnGw2AZ" "VpnGw3AZ" "VpnGw24Z" "VpnGw5AZ"]
  description = "The SKU of the VPN gateway." 
  type        = string
  default     = "Basic"
}

variable "location" {
  description = "The Azure region where the VPN gateway will be deployed."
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

variable "extra_tags" {
  description = "Additional tags to include."
  type        = map(string)
  default     = {}
}
