# module "naming" {
#   source         = "../../common/naming"
#   prefix          = var.prefix
#   platform_name   = var.platform_name
#   workload_name   = var.workload_name
#   environment      = var.environment
#   region           = var.region
# }

module "tags" {
  source       = "../../common/tags"
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  deployed_by  = var.deployed_by
  team         = var.team
  contact      = var.contact
  cost_center  = var.cost_center
  organization = var.organization
  request_id   = var.request_id
  extra_tags   = var.extra_tags
}

resource "azurerm_resource_group" "rg" {
  for_each = var.resource_group_name
  name     = each.value
  location = var.location
  tags     = module.tags.tags
}
