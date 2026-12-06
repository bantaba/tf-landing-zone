variable "network_manager_name" {
  description = "Network Manager name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  type        = string
  description = "location of resource"
}

variable "subscription_ids" {
  description = "Subscription Ids"
  type        = list(string)
}

variable "network_manager_network_group_name" {
  description = ""
  type        = string
}

variable "network_manager_conn_config_name" {
  description = ""
  type        = string
}

variable "connectivity_topology" {
  description = "Specifies the connectivity topology type. Possible values are HubAndSpoke  and Mesh"
  type        = string
  default     = "HubAndSpoke"
}

variable "group_connectivity" {
  description = "Specifies the group connectivity type. Possible values are None and DirectlyConnected."
  type        = string
  default     = "DirectlyConnected"
}
variable "resource_id" {
  description = " Specifies the resource (vnet) ID used as hub in Hub And Spoke topology."
  type        = string
}

variable "tags" {
  description = ""
  type        = map(string)
  nullable    = false
}