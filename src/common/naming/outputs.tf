output "resource_name" {
  value       = "${var.prefix}-${var.workload_name}-${var.environment}-${var.region}"
  description = "The standardized name for the resource."
}
