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
