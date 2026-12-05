## Create Resource Groups for Platform
module "platform-rg" {
  source              = "./modules/resource-group"
  resource_group_name = var.platform_rg_name
  location            = var.location
  tags                = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}

## Create Resource Groups for  
module "workload-rg" {
  source              = "./modules/resource-group"
  resource_group_name = var.workload_rg_name
  location            = var.location
  tags                = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}

## Call Networking Module

# Create Vnet, subnets, NSG , Routes
module "network_hub_spoke" {
  source             = "./modules/connectivity/vnet"
  rg_prefix          = local.network.vnet_name
  location           = var.location
  vnet_tags          = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
  nsg_tags           = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
  spoke_iaas_rg_name = module.workload-rg.resource_group_names["iaas"]

  hub_rg_name = module.platform-rg.resource_group_names["network"]
}



# module "network_spoke" {
#   source              = "./modules/connectivity/vnet"
#   vnet_name           = "${local.network.vnet_name}-spoke-vnet"
#   location            = var.location
#   resource_group_name = module.workload-rg.resource_group_names[""] #module.platform-rg.resource_group_names[each.value.resource_group_key]
#   address_space = var.platform_hub.address_space
#   vnet_tags           = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))

#   subnets = var.platform_hub.subnets


# }

/*
module "vnet" {
  source = "./modules/connectivity/vnet"

  vnet_configs = local.vnet_configs
  location     = var.location
  vnet_tags    = var.default_tags

  # Example of passing subnets for a specific spoke if needed
  # subnets = {
  #   "internal" = {
  #     name           = "internal"
  #     address_prefix = ["10.0.2.0/24"]
  #   }
  # }
}

module "network_hub_spoke" {
  source              = "./modules/networking"
  rg_prefix           = local.resource_group.main
  location            = var.location
  hub_rg_name         = module.platform-rg.resource_group_names["network"] #azurerm_resource_group.platform_network.name
  hub_vnet_address    = var.hub_vnet_address
  spoke_iaas_address  = var.spoke_vnet_address_iaas
  spoke_iaas_rg_name  = module.workload-rg.resource_group_names["iaas"]
  spoke_micro_address = var.spoke_vnet_address_micro
  spoke_micro_rg_name = module.workload-rg.resource_group_names["micro"]
  spoke_paas_address  = var.spoke_vnet_address_paas
  spoke_paas_rg_name  = module.workload-rg.resource_group_names["pass"]

  # log_analytics_workspace_id = azurerm_resource_group.platform_mgmt.id
}

## Call Identity Module (ADDS)
module "identity" {
  source         = "./modules/identity"
  rg_name        = azurerm_resource_group.platform_identity.name
  location       = var.location
  hub_vnet_id    = module.network_hub_spoke.hub_vnet_id
  admin_password = "TODO"
}

# IaaS Workload
module "workload_iaas" {
  source         = "./modules/workload-iaas"
  rg_name        = azurerm_resource_group.workload_iaas.name
  location       = var.location
  subnet_id      = azurerm_subnet.spoke_iaas_internal.id
  vm_name        = "app-server-01"
  vm_size        = "Standard_B2s"
  admin_username = "azureuser"
  admin_password = "YourSecurePassword123!"
}

# PaaS Workload
module "workload_paas" {
  source    = "./modules/workload-paas"
  rg_name   = azurerm_resource_group.workload_paas.name
  location  = var.location
  subnet_id = module.network_hub_spoke.spoke_paas_vnet_id
  app_name  = "customer-portal"
  db_name   = "portal_db"
}

# Microservices Workload
module "workload_micro" {
  source   = "./modules/workload-microservices"
  rg_name  = azurerm_resource_group.workload_micro.name
  location = var.location
  vnet_id  = module.network_hub_spoke.spoke_micro_vnet_id #.networking.spoke_micro_vnet_id
  aks_name = "prod-aks-cluster"
}
*/