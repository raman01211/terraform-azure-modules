output "cluster_id" {
  description = "The ID of the AKS cluster"
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "The name of the AKS cluster"
  value       = azurerm_kubernetes_cluster.this.name
}

output "cluster_fqdn" {
  description = "The FQDN of the AKS cluster"
  value       = azurerm_kubernetes_cluster.this.fqdn
}

output "kubelet_identity" {
  description = "The kubelet managed identity"
  value = {
    client_id     = azurerm_kubernetes_cluster.this.kubelet_identity[0].client_id
    object_id     = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
    user_assigned = azurerm_kubernetes_cluster.this.kubelet_identity[0].user_assigned_identity_id
  }
}

output "oidc_issuer_url" {
  description = "The OIDC issuer URL for the cluster"
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}

output "node_resource_group" {
  description = "The auto-generated resource group containing node resources"
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}

output "kubeconfig" {
  description = "The kubeconfig for the cluster"
  value       = azurerm_kubernetes_cluster.this.kube_config_raw
  sensitive   = true
}

output "identity" {
  description = "The managed identity of the cluster"
  value = {
    principal_id = azurerm_kubernetes_cluster.this.identity[0].principal_id
    tenant_id    = azurerm_kubernetes_cluster.this.identity[0].tenant_id
  }
}

output "user_node_pool_ids" {
  description = "Map of user node pool names to their IDs"
  value       = { for k, v in azurerm_kubernetes_cluster_node_pool.user : k => v.id }
}
