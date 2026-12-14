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

variable "vnet_tags" {
  description = " A mapping of tags to assign to the resource."
  type        = map(string)
}

variable "vnets" {
  description = "Map of VNet configurations"
  type = map(object({
    rg_name       = string
    address_space = list(string)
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

        private_endpoint = {
          name           = "hub-private-endpoint-internal"
          address_prefix = ["10.0.4.0/24"]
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
    spoke_micro = { name = "micro-vnet", address_space = ["10.3.0.0/16"], resource_group = "workload-micro" }
  }
}

# NSG Variables
variable "nsg_topology" {
  description = "Map of NSGs to create and associate"
  type = map(object({
    name    = string
    rg_name = string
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
  default     = "VirtualAppliance"
}

# variable "private_dns_zone_id" {
#   description = "The ID of the private DNS zone"
#   type        = string
# }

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

# Tagging Variables
variable "project_name" {
  description = "The name of the project for tagging."
  type        = string
  default     = "platform"
}

variable "environment" {
  description = "The deployment environment (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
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
