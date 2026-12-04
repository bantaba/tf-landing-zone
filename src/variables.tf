variable "resource_group_prefix" {
  default = "lz-prod"
}

variable "location" {
  default = "East US"
}

variable "hub_vnet_address" {
  default = "10.0.0.0/16"
}

variable "spoke_vnet_address_iaas" {
  default = "10.1.0.0/16"
}

variable "spoke_vnet_address_paas" {
  default = "10.2.0.0/16"
}

variable "spoke_vnet_address_micro" {
  default = "10.3.0.0/16"
}
