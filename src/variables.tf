variable "platform_rg_name" {
  description = "Name of the Resource Group for the Platform"
  type        = map(string)
  nullable    = false
  default = {
    "network"  = "platform-network"
    "identity" = "platform-identity"
    "mgmt"     = "platform-mgmt"
  }
}

variable "workload_rg_name" {
  description = "Name of the Resource Group for the Platform"
  type        = map(string)
  nullable    = false
  default = {
    "iaas"  = "workload-iaas"
    "paas"  = "workload-pass"
    "micro" = "workload-micro"
  }
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westus"
}

variable "hub_vnet_address" {
  description = "CIDR for the Hub VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "spoke_vnet_address_iaas" {
  description = "CIDR for the IaaS Spoke VNet"
  type        = string
  default     = "10.1.0.0/16"
}

variable "spoke_vnet_address_paas" {
  description = "CIDR for the PaaS Spoke VNet"
  type        = string
  default     = "10.2.0.0/16"
}

variable "spoke_vnet_address_micro" {
  description = "CIDR for the Microservices Spoke VNet"
  type        = string
  default     = "10.3.0.0/16"
}

variable "platform_hub" {
  type = object({
    resource_group_key = string
    address_space      = list(string)
    subnets = map(object({
      name           = string
      address_prefix = list(string)
    }))
  })
  default = {
    resource_group_key = "network"
    address_space      = ["10.0.0.0/16"]

    subnets = {
      firewall = {
        name           = "AzureFirewallSubnet"
        address_prefix = ["10.0.1.0/26"]
      }
      gateway = {
        name           = "GatewaySubnet"
        address_prefix = ["10.0.0.0/26"]
      }
      bastion = {
        name           = "AzureBastionSubnet"
        address_prefix = ["10.0.3.0/26"]
      }
      internal = {
        name           = "internal"
        address_prefix = ["10.0.2.0/24"]
      }
    }
  }
}

locals {
  environment = "${terraform.workspace}"
}

variable "default_tags" {
  description = "Tags to apply to the resource group"
  type        = map(string)
  nullable    = false
  default = {
    environment  = "Test"
    deploye_by   = "terraform"
    owner        = "TBD"
    Team         = "TDB"
    Contact      = "TBD"
    CostCenter   = "TDB"
    Organization = "TDB"
    RequestID    = "TBD"
  }
}