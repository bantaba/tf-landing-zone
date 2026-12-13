variable "resource_group_name" {
  description = "The name of the resource group to create"
  type        = map(string)
  nullable    = false
}

variable "location" {
  description = "The Azure region for the resource group"
  type        = string
  nullable    = false
}

variable "project_name" {
  description = "The name of the project for tagging."
  type        = string
  default     = "platform"
}

variable "environment" {
  description = "The deployment environment (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "The team or individual owner of the resource."
  type        = string
  default     = "infrastructure"
}

variable "deployed_by" {
  description = "The entity or tool that deployed the resource."
  type        = string
  default     = "terraform"
}

variable "team" {
  description = "The specific team responsible for the resource."
  type        = string
  default     = "TBD"
}

variable "contact" {
  description = "The contact person for the resource."
  type        = string
  default     = "TBD"
}

variable "cost_center" {
  description = "The cost center associated with the resource."
  type        = string
  default     = "TBD"
}

variable "organization" {
  description = "The organization owning the resource."
  type        = string
  default     = "TBD"
}

variable "request_id" {
  description = "The specific request ID for the resource."
  type        = string
  default     = "TBD"
}

variable "extra_tags" {
  description = "Additional tags to include."
  type        = map(string)
  default     = {}
}
