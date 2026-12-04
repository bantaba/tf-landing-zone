# 1. Create Resource Groups for Platform
resource "azurerm_resource_group" "platform_network" {
  name     = "${var.resource_group_prefix}-platform-network"
  location = var.location
}

resource "azurerm_resource_group" "platform_identity" {
  name     = "${var.resource_group_prefix}-platform-identity"
  location = var.location
}

resource "azurerm_resource_group" "platform_mgmt" {
  name     = "${var.resource_group_prefix}-platform-mgmt"
  location = var.location
}

# 2. Create Resource Groups for Workloads
resource "azurerm_resource_group" "workload_iaas" {
  name     = "${var.resource_group_prefix}-workload-iaas"
  location = var.location
}

resource "azurerm_resource_group" "workload_paas" {
  name     = "${var.resource_group_prefix}-workload-paas"
  location = var.location
}

resource "azurerm_resource_group" "workload_micro" {
  name     = "${var.resource_group_prefix}-workload_micro"
  location = var.location
}

# 3. Call Networking Module
module "network_hub_spoke" {
  source              = "./modules/networking"
  rg_prefix           = var.resource_group_prefix
  location            = var.location
  hub_rg_name         = azurerm_resource_group.platform_network.name
  hub_vnet_address    = var.hub_vnet_address
  spoke_iaas_address  = var.spoke_vnet_address_iaas
  spoke_iaas_rg_name  = azurerm_resource_group.workload_iaas.name
  spoke_micro_address = var.spoke_vnet_address_micro
  spoke_micro_rg_name = azurerm_resource_group.workload_iaas.name
  spoke_paas_address  = var.spoke_vnet_address_paas
  spoke_paas_rg_name  = azurerm_resource_group.workload_iaas.name

  log_analytics_workspace_id = azurerm_resource_group.platform_mgmt.id
}

# 4. Call Identity Module (ADDS)
module "identity" {
  source   = "./modules/platform/identity"
  rg_name  = azurerm_resource_group.platform_identity.name
  location = var.location
  # This is where the output from the networking module is used!
  hub_vnet_id = module.network_hub_spoke.hub_vnet_id
}

# IaaS Workload
module "workload_iaas" {
  source         = "./modules/workload-iaas"
  rg_name        = azurerm_resource_group.workload_iaas.name
  location       = var.location
  subnet_id      = azurerm_subnet.spoke_iaas_internal.id # Reference from networking module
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
  subnet_id = azurerm_subnet.spoke_paas_internal.id
  app_name  = "customer-portal"
  db_name   = "portal_db"
}

# Microservices Workload
module "workload_micro" {
  source   = "./modules/workload-microservices"
  rg_name  = azurerm_resource_group.workload_micro.name
  location = var.location
  vnet_id  = module.networking.spoke_micro_vnet_id
  aks_name = "prod-aks-cluster"
}
