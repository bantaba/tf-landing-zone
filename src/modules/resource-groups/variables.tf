
variable "resource_group_name" {
  description = ""
  type        = map(string)
  nullable    = false
}

variable "tags" {
  description = ""
  type        = map(string)
  nullable    = false
}

variable "location" {
  description = ""
  type        = string
  nullable    = false

}