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

variable "extra_tags" {
  type        = map(string)
  description = "Additional tags to include."
  default     = {}
}
