output "tags" {
  value = merge({
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }, var.extra_tags)
  description = "Standardized tags for all resources."
}
