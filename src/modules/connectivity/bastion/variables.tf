# Bastion Public IP
variable "pip_sku" {
  description = "The SKU of the Public IP.  Possible values are Basic, Standard, and StandardV2. Defaults to Standard"
  type        = string
  default     = "Basic"
}

variable "bastion_pip_name" {
  description = "Specifies the Public IP name. "
  type        = string
}

variable "bastion_nic_name" {
  description = "Specifies the name of the Network Interface. "
  type        = string
}

variable "pip_sku" {
  description = "The SKU of the Public IP.  Possible values are Basic, Standard, and StandardV2. Defaults to Standard"
  type        = string
  default     = "Basic"
}

variable "bastion_name" { #The name must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods, or hyphens.

  description = "Specifies the name of the Bastion Host."
  type        = string
  default     = "ibastionDev"
}

variable "location" {
  description = "The name of the resource group in which to create the Bastion Host.."
  type        = string
}

variable "rg_name" {
  description = "The name of the resource group in which to create the Bastion Host."
  type        = string
}

variable "sku" {
  description = "The SKU of the Bastion Host. Accepted values are Basic and Standard. Defaults to Basic."
  type        = string
  default     = "Basic"
}

variable "ip_configuration_name" {
  description = "The name of the IP configuration. Changing this forces a new resource to be created."
  type        = string
}

variable "public_ip_address_id" {
  description = "Reference to a Public IP Address to associate with this Bastion Host. "
  type        = string
}

variable "subnet_id" {
  description = "Reference to a subnet in which this Bastion Host has been created. The Subnet used for the Bastion Host must have the name Azure BastionSubnet and the subnet mask must be at least a /26."
  type        = string
}

variable "tunneling_enabled" {
  description = "Is Tunneling feature enabled for the Bastion Host. Defaults to false. Only supported when sku is Standard."
  type        = bool
  default     = false
}

variable "ip_connect_enabled" {
  description = "Is IP Connect feature enabled for the Bastion Host. Defaults to false. Only supported when sku is Standard."
  type        = bool
  default     = false
}

variable "scale_units" {
  description = "The number of scale units with which to provision the Bastion Host. Possible values are between 2 and 50. Defaults to 2. Can be changed when sku is Standard. scale_units is always 2 when sku is Basic."
  type        = number
  default     = 2
}

variable "shareable_link_enabled" {
  description = "Is Shareable Link feature enabled for the Bastion Host. Defaults to false. Only supported when sku is Standard."
  type        = bool
  default     = false
}
variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the resource."
}