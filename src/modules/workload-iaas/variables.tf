variable "rg_name" {
  description = "Name of the Resource Group for the IaaS workload"
  type        = string
}
variable "location" {
  description = "Azure region for the IaaS workload"
  type        = string
}
variable "subnet_id" {
  description = "ID of the subnet for the IaaS workload"
  type        = string
}
variable "vm_name" {
  description = "Name of the Virtual Machine"
  type        = string
}
variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
}
variable "admin_username" {
  description = "Admin username for the Virtual Machine"
  type        = string
}
variable "admin_password" {
  description = "Admin password for the Virtual Machine"
  type        = string
  sensitive   = true
}
