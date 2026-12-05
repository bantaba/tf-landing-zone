variable "vnet_name" {
  description = "Name of the network module instance."
  type        = string
  nullable    = false
}


variable "resource_group_name" {
  description = "Name of the Resource Group for the Hub Networking"
  type        = string
}


variable "location" {
  description = "location of resource"
  type        = string
  nullable    = false
}

variable "address_space" {
  description = "The address space that is used the virtual network. You can supply more than one address space."
  type = set(string)
  # default     = ["100.64.0.0/10", "172.16.0.0/12", "192.168.0.0/16"]
  nullable    = false
}


variable "vnet" {
  description = "value"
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


variable "subnets" {
  description = ""
  type = map(object({
    name           = string
    address_prefix = list(string)
  }))
  nullable = false
}

variable "vnet_tags" {
  description = " A mapping of tags to assign to the resource."
  type        = map(string)
}

variable "vnet_configs" {
  description = "Map of VNet configurations"
  type = map(object({
    name           = string
    address_space  = list(string)
    resource_group = string
  }))
  default = {
    hub         = { name = "hub-vnet", address_space = ["10.0.0.0/16"], resource_group = "platform-network" }
    spoke-iaas  = { name = "iaas-vnet", address_space = ["10.1.0.0/16"], resource_group = "workload-iaas" }
    spoke-paas  = { name = "paas-vnet", address_space = ["10.2.0.0/16"], resource_group = "workload-paas" }
    spoke-micro = { name = "micro-vnet", address_space = ["10.3.0.0/16"], resource_group = "workload-micro" }
  }
}

/*
# NSG Variables
variable "nsg_name" {
  type        = string
  nullable    = true
  description = "Specifies the name of the network security group."
}

# variable "resource_group_name" {
#   type        = string
#   nullable    = true
#   description = ""
# }

variable "nsg_tags" {
  type        = map(string)
  nullable    = true
  description = ""
}

variable "subnet_ids" {
  type        = set(string)
  nullable    = true
  description = " ID of the Subnet to be associated with the NSG."
}

*/
# locals {
#   nsg_rules = csvdecode(file("${path.module}/nsg_rules.csv"))

# }

/*
TODO: implement later
variable "networks" {
  type = map(object({
    resource_group_key = string
    address_space      = list(string)

    subnets = map(object({
      name           = string
      address_prefix = list(string)
    }))
  }))
}

*/