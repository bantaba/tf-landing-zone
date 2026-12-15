# variable "prefix" {
#   type        = string
#   description = "The prefix to use for resource naming."
#   default     = "pf"

#   validation {
#     condition     = contains(["wk", "pf"], var.prefix)
#     error_message = "The prefix must be either Workload(\"wk\") or  Platform(\"pf\")."
#   }
# }

# variable "platform_name" {
#   type        = string
#   description = "The name of the platform."
#   default     = "pf"

#   validation {
#     condition     = can(regex("^[a-z0-9]{2,20}$", var.platform_name))
#     error_message = "The platform_name must be 2-20 characters long and contain only lowercase letters and numbers."
#   }
# }

# variable "workload_name" {
#   type        = string
#   description = "The specific name of the workload."
#   default     = ""

#   validation {
#     condition     = var.workload_name == "" || can(regex("^[a-z0-9]{2,20}$", var.workload_name))
#     error_message = "If provided, the workload_name must be 2-20 characters long and contain only lowercase letters and numbers."
#   }
# }

variable "environment" {
  type        = string
  description = "The deployment environment."
  default     = "test"

  validation {
    condition     = contains(["dev", "test", "prod", "staging", "sandbox"], var.environment)
    error_message = "The environment must be one of: \"dev\", \"test\", \"prod\", \"staging\", \"sandbox\"."
  }
}

variable "region" {
  type        = string
  description = "The Azure region."
  default     = "westus2"

  validation {
    condition     = contains(["westus", "westus2", "westus3", "eastus", "eastus2", "southwestus"], var.region)
    error_message = "The region must be one of: \"westus\", \"westus2\", \"westus3\", \"eastus\", \"eastus2\", \"southwestus\"."
  }
}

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
