variable "network_manager_name" {
  type        = string
  description = "Network Manager name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "location of resource"
}

variable "subscription_ids" {
  type        = list(string)
  description = "Subscription Ids"
}

variable "network_manager_network_group_name" {
  type        = string
  description = ""
}

variable "network_manager_conn_config_name" {
  type        = string
  description = ""
}

variable "connectivity_topology" {
  type        = string
  default     = "HubAndSpoke"
  description = "Specifies the connectivity topology type. Possible values are HubAndSpoke and Mesh"
}

variable "group_connectivity" {
  type        = string
  default     = "DirectlyConnected"
  description = "Specifies the group connectivity type. Possible values are None and DirectlyConnected."
}
variable "resource_id" {
  type        = string
  description = " Specifies the resource (vnet) ID used as hub in Hub And Spoke topology."
}

variable "tags" {
  type        = map(string)
  nullable    = false
  description = ""
}