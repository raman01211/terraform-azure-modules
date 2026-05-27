# AKS Module

Creates a production-grade Azure Kubernetes Service cluster with managed identity, RBAC, AAD integration, private networking, and monitoring.

## Usage

```hcl
module "aks" {
  source = "../../modules/aks"

  cluster_name       = "prod-aks"
  location           = "eastus"
  resource_group_name = azurerm_resource_group.this.name
  dns_prefix         = "prod-aks"
  kubernetes_version = "1.29"
  sku_tier           = "Standard"

  node_pools = [
    {
      name           = "system"
      vm_size        = "Standard_D4s_v3"
      vnet_subnet_id = module.networking.subnet_ids["aks"]
      min_count      = 3
      max_count      = 5
    },
    {
      name           = "workload"
      vm_size        = "Standard_D8s_v3"
      vnet_subnet_id = module.networking.subnet_ids["workload"]
      min_count      = 3
      max_count      = 10
    }
  ]

  log_analytics_workspace_id = module.monitoring.workspace_id

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5 |
| azurerm | >= 3.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cluster_name | Name of the AKS cluster | `string` | n/a | yes |
| location | Azure region | `string` | n/a | yes |
| resource_group_name | Resource group name | `string` | n/a | yes |
| dns_prefix | DNS prefix | `string` | n/a | yes |
| kubernetes_version | K8s version | `string` | `"1.29"` | no |
| sku_tier | SKU tier | `string` | `"Standard"` | no |
| node_pools | Node pool list | `list(object)` | n/a | yes |
| network_plugin | Network plugin | `string` | `"azure"` | no |
| log_analytics_workspace_id | LAW ID for monitoring | `string` | `null` | no |
| tags | Resource tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| cluster_id | Cluster resource ID |
| cluster_name | Cluster name |
| cluster_fqdn | Cluster FQDN |
| kubelet_identity | Kubelet managed identity |
| oidc_issuer_url | OIDC issuer URL |
| node_resource_group | Node resource group name |
| kubeconfig | Kubeconfig (sensitive) |
