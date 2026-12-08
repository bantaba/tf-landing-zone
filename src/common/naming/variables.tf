variable "prefix" {
  type        = string
  description = "The prefix to use for resource naming."
  default     = "wk"
}

variable "workload_name" {
  type        = string
  description = "The specific name of the workload."
}

variable "environment" {
  type        = string
  description = "The deployment environment."
}

variable "region" {
  type        = string
  description = "The Azure region."
}
