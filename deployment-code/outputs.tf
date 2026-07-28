output "log_analytics_workspace_id" {
  value       = module.log_analytics_workspace.resource_id
  description = "Resource ID of the Log Analytics Workspace."
}
