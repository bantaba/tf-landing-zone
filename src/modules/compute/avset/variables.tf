variable "avset_location" {
  description = "Specifies the supported Azure location where the resource exists."
  type        = string
  nullable    = false
}

variable "avset_name" {
  description = "Specifies the name of the availability set. "
  type        = string
  nullable    = false
}

variable "avset_rg_name" {
  description = "The name of the resource group in which to create the availability set."
  type        = string
  nullable    = false
}

variable "platform_fault_domain_count" {
  description = "Specifies the number of fault domains that are used. Defaults to 3."
  type        = number
  default     = 2
}

variable "platform_update_domain_count" {
  description = "Specifies the number of update domains that are used. Defaults to 5. "
  type        = number
  default     = 2
}

variable "managed" {
  description = " Specifies whether the availability set is managed or not. Possible values are true (to specify aligned) or false (to specify classic). Default is true."
  type        = bool
  default     = true
  nullable    = false
}

variable "tags" {
  description = "(optional) describe your variable"
  type        = map(string)
  nullable    = false
}