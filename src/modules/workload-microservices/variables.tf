variable "rg_name" {
  description = "Name of the Resource Group for the microservices workload"
  type        = string
}
variable "location" {
  description = "Azure region for the microservices workload"
  type        = string
}
variable "vnet_id" {
  description = "ID of the VNet for the microservices workload"
  type        = string
}
variable "aks_name" {
  description = "Name of the AKS cluster"
  type        = string
}
