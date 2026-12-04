variable "resource_group_name" {
  description = "The name of the resource group to create"
  type        = map(string)
  nullable    = false
}

variable "tags" {
  description = "Tags to apply to the resource group"
  type        = map(string)
  nullable    = false
}

variable "location" {
  description = "The Azure region for the resource group"
  type        = string
  nullable    = false
}