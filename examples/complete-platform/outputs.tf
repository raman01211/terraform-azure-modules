output "vnet_id" {
  description = "Virtual Network ID"
  value       = module.networking.vnet_id
}

output "subnet_ids" {
  description = "Map of subnet names to IDs"
  value       = module.networking.subnet_ids
}

output "aks_cluster_id" {
  description = "AKS Cluster ID"
  value       = module.aks.cluster_id
}

output "aks_kubeconfig" {
  description = "AKS kubeconfig"
  value       = module.aks.kubeconfig
  sensitive   = true
}

output "aks_oidc_issuer_url" {
  description = "AKS OIDC Issuer URL"
  value       = module.aks.oidc_issuer_url
}

output "postgres_server_id" {
  description = "PostgreSQL Server ID"
  value       = module.postgresql.server_id
}

output "postgres_fqdn" {
  description = "PostgreSQL FQDN"
  value       = module.postgresql.fqdn
}

output "keyvault_uri" {
  description = "Key Vault URI"
  value       = module.keyvault.vault_uri
}

output "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID"
  value       = module.monitoring.workspace_id
}

output "log_analytics_customer_id" {
  description = "Log Analytics Customer ID"
  value       = module.monitoring.workspace_customer_id
}
