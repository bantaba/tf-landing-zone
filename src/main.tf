
# Generate random suffix for Storage Account/KV name to ensure global uniqueness
# Storage Account names must be globally unique across all Azure tenants
resource "random_id" "this" {
  byte_length = 3 # Generates 6-character hex string (3 bytes = 6 hex chars)
}


## Create Resource Groups for Platform
module "platform-rg" {
  source              = "./modules/resource-group"
  resource_group_name = var.platform_rg_name
  location            = var.location
}

## Create Resource Groups for Workloads
module "workload-rg" {
  source              = "./modules/resource-group"
  resource_group_name = var.workload_rg_name
  location            = var.location
}

## Call Networking Module 
module "network_hub_spoke" {
  depends_on         = [module.platform-rg]
  source             = "./modules/connectivity/vnet"
  rg_prefix          = local.network.vnet_name
  location           = var.location
  vnet_tags          = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
  nsg_tags           = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
  spoke_iaas_rg_name = module.workload-rg.resource_group_names["iaas"]
  hub_rg_name        = module.platform-rg.resource_group_names["network"]
  # private_dns_zone_id = module.dns.dns_zone_id
}


## private DNS
module "dns" {
  source = "./modules/connectivity/dns"


  virtual_network_ids = module.network_hub_spoke.vnet_ids
  dns_zone_name       = "hub-private-dns"
  resource_group_name = module.platform-rg.resource_group_names["network"]
  dns_vnet_link_name  = "link-hub-dns"
  vnet_id             = module.network_hub_spoke.vnet_ids["hub"]
  # vnet_links = {
  #   hub         = { virtual_network_id = module.network_hub_spoke.subnet_ids_map["hub_internal"], private_endpoint_id = module.network_hub_spoke.private_endpoint_ids_map["hub"] }
  #   spoke_iaas  = { virtual_network_id = module.network_hub_spoke.subnet_ids_map["spoke_iaas_internal"], private_endpoint_id = module.network_hub_spoke.private_endpoint_ids_map["spoke-iaas"] }
  #   spoke_paas  = { virtual_network_id = module.network_hub_spoke.subnet_ids_map["spoke_paas_internal"], private_endpoint_id = module.network_hub_spoke.private_endpoint_ids_map["spoke-paas"] }
  #   spoke_micro = { virtual_network_id = module.network_hub_spoke.subnet_ids_map["spoke_micro_internal"], private_endpoint_id = module.network_hub_spoke.private_endpoint_ids_map["spoke-micro"] }
  # }
  tags = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}

### Storage Acct
module "platform_sa" {
  source = "./modules/services/storage/storage-account"

  storage_account_name = "${terraform.workspace}platform${random_id.this.hex}"
  sa_location          = var.location
  sa_rg_name           = module.platform-rg.resource_group_names["network"]
  sa_container_name    = local.data.storage_container_name
  tags                 = merge(var.default_tags, tomap({ "DeployedOn" = "${formatdate("YYYY-MMM-DD", timestamp())}" }))
}


## Private Endpoint for platform-sa

# Select the subnet named "app-subnet"
module "private_endpoint_plat-sa" {  # incurs cost, ONLY enable links to be consumed
  source                         = "./modules/services/endpoints"
  location                       = var.location
  resource_group_name            = module.platform-rg.resource_group_names["network"]
  private_connection_resource_id = module.platform_sa.sa_id
  private_dns_zone_id            = module.dns.list_private_dns_zone_ids
  subresource_names              = ["blob"]
  subnet_id                      = module.network_hub_spoke.subnet_ids_map["hub-private-endpoint-internal"]
}

module "plat-gw" {
  source              = "./modules/connectivity/vpn_gateway"
  name                = "test"
  location            = var.location
  resource_group_name = module.platform-rg.resource_group_names["network"]
  subnet_id           = module.network_hub_spoke.subnet_ids_map["GatewaySubnet"]
  # sku                 = "basic"
}

/*
## Call Identity Module (ADDS)
module "identity" {
  source         = "./modules/identity"
  rg_name        = module.platform-rg.resource_group_names["identity"]
  location       = var.location
  hub_vnet_id    = module.network_hub_spoke.hub_vnet_id
  admin_password = "TODO"
}

# IaaS Workload
module "workload_iaas" {
  source         = "./modules/workload-iaas"
  rg_name        = module.workload-rg.resource_group_names["iaas"]
  location       = var.location
  subnet_id      = module.network_hub_spoke.spoke_iaas_vnet_id
  vm_name        = "app-server-01"
  vm_size        = "Standard_B2s"
  admin_username = "azureuser"
  admin_password = "YourSecurePassword123!"
}

# PaaS Workload
module "workload_paas" {
  source    = "./modules/workload-paas"
  rg_name   = module.workload-rg.resource_group_names["paas"]
  location  = var.location
  subnet_id = module.network_hub_spoke.spoke_paas_vnet_id
  app_name  = "customer-portal"
  db_name   = "portal_db"
  private_connection_resource_id = "TODO"
}

# Microservices Workload
module "workload_micro" {
  source   = "./modules/workload-microservices"
  rg_name  = module.workload-rg.resource_group_names["micro"]
  location = var.location
  vnet_id  = module.network_hub_spoke.spoke_micro_vnet_id
  aks_name = "prod-aks-cluster"
}
*/