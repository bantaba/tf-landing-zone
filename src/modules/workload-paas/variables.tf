variable "rg_name" {
  description = "Name of the Resource Group for the PaaS workload"
  type        = string
}
variable "location" {
  description = "Azure region for the PaaS workload"
  type        = string
}
variable "subnet_id" {
  description = "ID of the subnet for the PaaS workload"
  type        = string
}
variable "app_name" {
  description = "Name of the application"
  type        = string
}
variable "db_name" {
  description = "Name of the database"
  type        = string
}
