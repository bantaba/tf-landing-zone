variable "rg_name" {
  type        = string
  description = "The Resource Group for Identity"
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "hub_vnet_id" {
  type        = string
  description = "The ID of the Hub VNet where ADDS VMs will reside"
}

variable "vm_name_prefix" {
  type        = string
  default     = "adds-dc"
}

variable "vm_size" {
  type        = string
  default     = "Standard_DS2_v2"
}

variable "admin_username" {
  type        = string
  default     = "admin"
}

variable "admin_password" {
  type        = string
  sensitive   = true
}
