variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "sku_tier" {
  type    = string
  default = "Standard"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier must be Basic, Standard, or Premium."
  }
}

variable "subnet_id" {
  description = "ID of the dedicated AzureFirewallSubnet (/26 or larger)."
  type        = string
}

variable "management_subnet_id" {
  description = "ID of AzureFirewallManagementSubnet — required only for forced tunneling."
  type        = string
  default     = null
}

variable "availability_zones" {
  type    = list(string)
  default = ["1", "2", "3"]
}

variable "threat_intelligence_mode" {
  type    = string
  default = "Deny"
  validation {
    condition     = contains(["Alert", "Deny", "Off"], var.threat_intelligence_mode)
    error_message = "Must be Alert, Deny, or Off."
  }
}

variable "private_ip_ranges" {
  description = "Ranges that are NOT SNAT-ed. IANA private ranges = RFC1918 + loopback + link-local."
  type        = list(string)
  default     = ["IANAPrivateRanges"]
}

variable "dns_proxy_enabled" {
  type    = bool
  default = true
}

variable "dns_servers" {
  type    = list(string)
  default = []
}

variable "base_policy_id" {
  description = "Parent policy for hierarchical rule inheritance across hubs."
  type        = string
  default     = null
}

variable "threat_intelligence_allowlist" {
  type    = list(string)
  default = []
}

variable "idps_mode" {
  description = "Premium-only: intrusion detection mode."
  type        = string
  default     = "Alert"
}

variable "log_analytics_workspace_id" {
  type    = string
  default = null
}

variable "log_analytics_destination_type" {
  type    = string
  default = "Dedicated" # use "AzureDiagnostics" with legacy category names instead
}

variable "log_categories" {
  type    = list(string)
  default = ["AZFWApplicationRule", "AZFWNetworkRule", "AZFWDnsQuery", "AZFWNatRule", "AZFWThreatIntel"]
}

variable "metric_categories" {
  type    = list(string)
  default = ["AllMetrics"]
}

variable "rule_collection_group_priority" {
  type    = number
  default = 100
}

variable "application_rule_collections" {
  type = list(object({
    name     = string
    priority = number
    action   = string
    rules = list(object({
      name                  = string
      source_addresses      = optional(list(string))
      source_ip_groups      = optional(list(string))
      destination_fqdns     = optional(list(string))
      destination_fqdn_tags = optional(list(string))
      web_categories        = optional(list(string))
      protocols = list(object({
        type = string # Http, Https, Mssql
        port = number
      }))
    }))
  }))
}

variable "network_rule_collections" {
  type = list(object({
    name     = string
    priority = number
    action   = string
    rules = list(object({
      name                  = string
      protocols             = list(string) # TCP, UDP, ICMP, Any
      destination_ports     = list(string)
      source_addresses      = optional(list(string))
      source_ip_groups      = optional(list(string))
      destination_addresses = optional(list(string))
      destination_ip_groups = optional(list(string))
      destination_fqdns     = optional(list(string))
    }))
  }))
}

variable "nat_rule_collections" {
  type = list(object({
    name     = string
    priority = number
    rules = list(object({
      name                = string
      protocols           = list(string) # TCP, UDP only
      source_addresses    = list(string)
      destination_address = string # the firewall's public IP
      destination_ports   = list(string)
      translated_address  = string
      translated_port     = number
    }))
  }))
}

variable "tags" {
  type    = map(string)
  default = {}
}