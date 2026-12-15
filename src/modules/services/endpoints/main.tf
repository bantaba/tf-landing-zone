module "tags" {
  source       = "../../../common/tags"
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

output "tags" {
  value = module.tags.tags
}
