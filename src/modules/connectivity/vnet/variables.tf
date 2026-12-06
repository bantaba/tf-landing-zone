variable "rg_prefix" {
  description = "Prefix Name of the network module instance."
  type        = string
  nullable    = false
}

variable "location" {
  description = "location of resource"
  type        = string
  nullable    = false
}

variable "vnets" {
  description = "All virtual networks (hub + spokes) and their sub‑nets."
  type = map(object({
    address_space = set(string)
    rg_name       = string
    subnets = map(object({
      name           = string
      address_prefix = list(string)
    }))
  }))
  default = {
    # ------------------- Hub -------------------
    hub = {
      address_space = ["10.0.0.0/16"] #var.hub_vnet_address
      rg_name       = "platform-network"
      subnets = {
        gateway = {
          name           = "GatewaySubnet"
          address_prefix = ["10.0.0.0/26"]
        }
        firewall = {
          name           = "AzureFirewallSubnet"
          address_prefix = ["10.0.1.0/26"]
        }
        bastion = {
          name           = "AzureBastionSubnet"
          address_prefix = ["10.0.2.0/26"]
        }

        internal = {
          name           = "hub-internal"
          address_prefix = ["10.0.3.0/24"]
        }
      }
    }

    # ------------------- Spoke IAAS -------------------
    spoke_iaas = {
      address_space = ["10.1.0.0/16"] #var.spoke_iaas_address  
      rg_name       = "workload-iaas" #var.spoke_iaas_rg_name
      subnets = {
        internal = {
          name           = "spoke-iaas-internal"
          address_prefix = ["10.1.0.0/24"]
        }
      }
    }

    # ------------------- Spoke PAAS -------------------
    spoke_paas = {
      address_space = ["10.2.0.0/16"] #var.spoke_paas_address
      rg_name       = "workload-pass" #var.spoke_paas_rg_name
      subnets = {
        internal = {
          name           = "spoke-paas-internal"
          address_prefix = ["10.2.0.0/24"]
        }
      }
    }

    # ------------------- Spoke MICRO -------------------
    spoke_micro = {
      address_space = ["10.3.0.0/16"]  #var.spoke_micro_address
      rg_name       = "workload-micro" #var.spoke_micro_rg_name
      subnets = {
        internal = {
          name           = "spoke-micro-internal"
          address_prefix = ["10.3.0.0/24"]
        }
      }
    }
  }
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
    # tags = optional(map(string))  # blank --> null
  }))
  default = {
    hub         = { name = "hub-vnet", address_space = ["10.0.0.0/16"], resource_group = "platform-network" }
    spoke-iaas  = { name = "iaas-vnet", address_space = ["10.1.0.0/16"], resource_group = "workload-iaas" }
    spoke-paas  = { name = "paas-vnet", address_space = ["10.2.0.0/16"], resource_group = "workload-paas" }
    spoke-micro = { name = "micro-vnet", address_space = ["10.3.0.0/16"], resource_group = "workload-micro" }
  }
  # validation {
  #   condition     = can(cidrnetmask(var.vnet_configs.address_space))
  #   error_message = "Must be a valid CIDR, like 10.0.1.0/24."
  # }
}


# NSG Variables
variable "nsg_topology" {
  description = "Map of NSGs to create and associate"
  type = map(object({
    name    = string
    rg_name = string
    # subnet_id = string
  }))
  default = {
    iaas = {
      name    = "nsg-iaas-internal"
      rg_name = "workload-iaas"
    },
    micro = {
      name    = "nsg-micro-internal"
      rg_name = "workload-micro"
    },
    paas = {
      name    = "nsg-pass-internal"
      rg_name = "workload-pass"
    },
    hub = {
      name    = "nsg-hub-internal"
      rg_name = "platform-network"
    }
  }
}

variable "nsg_tags" {
  description = ""
  type        = map(string)
  nullable    = true
}


# Route(s) & Peering
variable "hub_rg_name" {
  description = "Name of the Resource Group for the Hub Networking"
  type        = string
}

variable "spoke_iaas_rg_name" {
  description = "Name of the Resource Group for the IaaS Spoke"
  type        = string
}

variable "route-name" {
  description = ""
  type        = string
  default     = "to-firewall"
}

variable "address_prefix" {
  description = ""
  type        = string
  default     = "0.0.0.0/0"
}

variable "next_hop_in_ip_address" {
  description = ""
  type        = string
  default     = "10.0.1.4"
}

variable "next_hop_type" {
  description = " [\"Internet\" \"None\" \"VirtualAppliance\" \"VirtualApplianceEcmp\" \"VirtualNetworkGateway\" \"VnetLocal\"]"
  type        = string
  default     = "VnetLocal"
}

locals {
  nsg_rules = csvdecode(file("${path.module}/nsg_rules.csv"))

}

locals {
  # This builds a flat map of subnets that the resource can easily loop over
  all_subnets = merge([
    for vnet_key, vnet in var.vnets : {
      for subnet_key, subnet in vnet.subnets :
      "${vnet_key}_${subnet_key}" => {
        vnet_name = azurerm_virtual_network.vnet[vnet_key].name
        rg_name   = vnet.rg_name
        name      = subnet.name
        prefixes  = subnet.address_prefix
      }
    }
  ]...)
}

/*
*/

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
variable "nsg_rules_csv_path" {
  type        = string
  description = "Path to the CSV file containing rules"
  default     = "nsg_rules.csv"
}
*/