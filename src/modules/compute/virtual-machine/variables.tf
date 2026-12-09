# Variables required for the single Virtual Machine module.

variable "name" {
  description = "The name of the Virtual Machine."
  type        = string
}

variable "rg_name" {
  description = "The name of the Resource Group containing the VM."
  type        = string
}

variable "location" {
  description = "The Azure region where the VM will be deployed."
  type        = string
}

variable "vm_size" {
  description = "The size (SKU) of the VM (e.g., Standard_D2s_v3)."
  type        = string
}

variable "admin_username" {
  description = "The administrative username for the VM."
  type        = string
}

variable "admin_password" {
  description = "The administrative password for the VM."
  type        = string
  sensitive   = true
}

variable "network_interface_id" {
  description = "The ID of the Network Interface Card (NIC) to associate with the VM."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to all resources."
  type        = map(string)
  default     = {}
}