variable "project_name" {
  type        = string
  description = "The name of the project for tagging."
  default     = "platform"
}

variable "environment" {
  type        = string
  description = "The deployment environment (e.g., dev, staging, prod)."
  default     = "dev"
}

variable "owner" {
  type        = string
  description = "The team or individual owner of the resource."
  default     = "infrastructure"
}

variable "deployed_by" {
  type        = string
  description = "The entity or tool that deployed the resource."
  default     = "terraform"
}

variable "team" {
  type        = string
  description = "The specific team responsible for the resource."
  default     = "TBD"
}

variable "contact" {
  type        = string
  description = "The contact person for the resource."
  default     = "TBD"
}

variable "cost_center" {
  type        = string
  description = "The cost center associated with the resource."
  default     = "TBD"
}

variable "organization" {
  type        = string
  description = "The organization owning the resource."
  default     = "TBD"
}

variable "request_id" {
  type        = string
  description = "The specific request ID for the resource."
  default     = "TBD"
}

variable "extra_tags" {
  type        = map(string)
  description = "Additional tags to include."
  default     = {}
}

variable "resource_group_name" {
  type        = string
  description = "Resource group where Private Endpoints will be created (typically Hub or shared services RG)."
}

variable "location" {
  type        = string
  description = "Azure region for the Private Endpoints."
  nullable    = false
}

variable "subnet_id" {
  type        = string
  description = "Hub subnet ID dedicated to Private Endpoints."
}

variable "subresource_names" {
  description = "A list of sub-resource names of the PaaS service, can be of blob, file, table, or queue, loganalytics, vault, sqlServer, ...  "
  type        = list(string)
  nullable    = false
}

variable "private_dns_zone_id" {
  type = list(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "private_connection_resource_id" {
  description = "The Resource ID of the PaaS service, can be the IDs of blob, file, table, or queue, loganalytics, vault, sqlServer, ...  "
  type        = string
  nullable    = false
}
