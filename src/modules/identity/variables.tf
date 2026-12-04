variable "rg_name" {
  description = "The Resource Group for Identity"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "hub_vnet_id" {
  type        = string
  description = "The ID of the Hub VNet where ADDS VMs will reside"
}

variable "vm_name_prefix" {
  description = "Prefix for naming the domain controller VMs"
  type        = string
  default     = "adds-dc"
}

variable "vm_size" {
  description = "Size of the Domain Controller VMs"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "admin_username" {
  description = "Admin username for the Domain Controller VMs"
  type        = string
  default     = "admin"
}

variable "admin_password" {
  type        = string
  sensitive   = true
}
