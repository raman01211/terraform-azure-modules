output "workspace_id" {
  description = "The resource ID of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.this.id
}

output "workspace_customer_id" {
  description = "The customer ID (workspace ID) of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.this.workspace_id
}

output "workspace_primary_shared_key" {
  description = "The primary shared key of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.this.primary_shared_key
  sensitive   = true
}

output "workspace_secondary_shared_key" {
  description = "The secondary shared key of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.this.secondary_shared_key
  sensitive   = true
}

output "action_group_ids" {
  description = "Map of action group names to their IDs"
  value       = { for k, v in azurerm_monitor_action_group.this : k => v.id }
}

output "alert_ids" {
  description = "Map of metric alert names to their IDs"
  value       = { for k, v in azurerm_monitor_metric_alert.this : k => v.id }
}

output "activity_log_alert_ids" {
  description = "Map of activity log alert names to their IDs"
  value       = { for k, v in azurerm_monitor_activity_log_alert.this : k => v.id }
}

output "scheduled_query_rule_ids" {
  description = "Map of scheduled query rule names to their IDs"
  value       = { for k, v in azurerm_monitor_scheduled_query_rules_alert.this : k => v.id }
}
