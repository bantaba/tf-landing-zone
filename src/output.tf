output "platform_rg_ids" {
  value = {
    network   = module.rg_platform_network.name
    identity  = module.rg_platform_identity.name
    management = module.rg_platform_mgmt.name
  }
  description = "A map of the names of the Resource Groups within the Platform Zone."
}

output "workload_rg_ids" {
  value = {
    iaas        = module.rg_workload_iaas.name
    paas        = module.rg_workload_paas.name
    microservice = module.rg_workload_micro.name
  }
  description = "A map of the names of the Resource Groups within the Workload Zone."
}

output "hub_vnet_id" {
  value       = module.networking.hub_vnet_id
  description = "The Azure Resource ID of the Hub Virtual Network."
}
