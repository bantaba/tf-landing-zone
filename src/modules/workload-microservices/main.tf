# Container Registry
resource "azurerm_container_registry" "acr" {
  name                = "acr${random_string.suffix.result}"
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "Standard"
  admin_enabled       = false
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# AKS Cluster
resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = "aks-cluster"

  node_provisioning_profile {
    default_node_pool_ids = ["default"]
    mode                  = "UserProvisioned"
  }

  default_node_pool {
    name           = "default"
    node_count     = 2
    vm_size        = "Standard_DS2_v2"
    vnet_subnet_id = var.vnet_id # Connects AKS to the Microservices Spoke
  }

  identity {
    type = "SystemAssigned"
  }

  #   default_node_pool {
  #     name       = "default"
  #     node_count = 2
  #     vm_size    = "Standard_DS2_v2"
  #     vnet_subnet_id = var.vnet_id
  #   }
}
