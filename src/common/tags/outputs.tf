output "tags" {
  value = merge({
    Project      = var.project_name
    Environment  = var.environment
    Owner        = var.owner
    DeployedBy   = var.deployed_by
    Team         = var.team
    Contact      = var.contact
    CostCenter   = var.cost_center
    Organization = var.organization
    RequestID    = var.request_id
    ManagedBy    = "Terraform"
  }, var.extra_tags)
  description = "Standardized tags for all resources."
}
