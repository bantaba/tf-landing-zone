output "resource_name" {
  value       = var.workload_name != "" ? "${var.prefix}-${var.platform_name}-${var.workload_name}-${var.environment}-${var.region}" : "${var.prefix}-${var.platform_name}-${var.environment}-${var.region}"
  description = "The standardized name for the resource."
}
