variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "location" {
  description = "Azure region for the AKS cluster"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the cluster"
  type        = string
  default     = "1.29"
}

variable "sku_tier" {
  description = "SKU tier for the AKS cluster (Free, Standard, Premium)"
  type        = string
  default     = "Standard"
}

variable "identity_type" {
  description = "Type of managed identity (SystemAssigned or UserAssigned)"
  type        = string
  default     = "SystemAssigned"
}

variable "user_assigned_identity_id" {
  description = "ID of the user-assigned identity (required when identity_type is UserAssigned)"
  type        = string
  default     = null
}

variable "node_pools" {
  description = "List of node pool objects. First entry is the system pool, subsequent entries are user pools."
  type = list(object({
    name                 = string
    vm_size              = string
    os_disk_size_gb      = optional(number, 128)
    os_disk_type         = optional(string, "Managed")
    vnet_subnet_id       = string
    enable_auto_scaling  = optional(bool, true)
    node_count           = optional(number)
    min_count            = optional(number, 1)
    max_count            = optional(number, 5)
    max_pods             = optional(number, 50)
    zones                = optional(list(string), ["1", "2", "3"])
    node_labels          = optional(map(string))
    node_taints          = optional(list(string))
    priority             = optional(string, "Regular")
    spot_max_price       = optional(number)
    orchestrator_version = optional(string)
  }))
}

variable "network_plugin" {
  description = "Network plugin for AKS (azure, kubenet)"
  type        = string
  default     = "azure"
}

variable "network_policy" {
  description = "Network policy for AKS (azure, calico)"
  type        = string
  default     = "azure"
}

variable "pod_cidr" {
  description = "CIDR for pods (required when network_plugin is kubenet)"
  type        = string
  default     = null
}

variable "service_cidr" {
  description = "CIDR for services"
  type        = string
  default     = "10.0.0.0/16"
}

variable "dns_service_ip" {
  description = "IP address for the DNS service"
  type        = string
  default     = "10.0.0.10"
}

variable "docker_bridge_cidr" {
  description = "CIDR for Docker bridge"
  type        = string
  default     = "172.17.0.1/16"
}

variable "outbound_type" {
  description = "Outbound type (loadBalancer, userDefinedRouting, managedNATGateway)"
  type        = string
  default     = "loadBalancer"
}

variable "rbac_aad_managed" {
  description = "Enable managed AAD integration for RBAC"
  type        = bool
  default     = true
}

variable "rbac_aad_admin_group_object_ids" {
  description = "List of AAD group object IDs for cluster admin access"
  type        = list(string)
  default     = []
}

variable "rbac_aad_azure_rbac_enabled" {
  description = "Enable Azure RBAC for Kubernetes authorization"
  type        = bool
  default     = true
}

variable "oidc_issuer_enabled" {
  description = "Enable OIDC issuer for the cluster"
  type        = bool
  default     = true
}

variable "workload_identity_enabled" {
  description = "Enable workload identity for the cluster"
  type        = bool
  default     = true
}

variable "azure_policy_enabled" {
  description = "Enable Azure Policy add-on for AKS"
  type        = bool
  default     = true
}

variable "ingress_application_gateway_enabled" {
  description = "Enable ingress application gateway add-on"
  type        = bool
  default     = false
}

variable "ingress_application_gateway_id" {
  description = "ID of the Application Gateway to use with the add-on"
  type        = string
  default     = null
}

variable "ingress_application_gateway_subnet_cidr" {
  description = "Subnet CIDR for the Application Gateway"
  type        = string
  default     = null
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for monitoring and Defender"
  type        = string
  default     = null
}

variable "cmk_key_vault_key_id" {
  description = "Key Vault key ID for customer-managed key encryption (defender, etc.)"
  type        = string
  default     = null
}

variable "maintenance_window" {
  description = "Maintenance window configuration for the cluster"
  type = object({
    allowed = object({
      day   = string
      hours = set(number)
    })
    not_allowed = object({
      end   = string
      start = string
    })
  })
  default = null
}

variable "tags" {
  description = "Tags to apply to the AKS cluster"
  type        = map(string)
  default     = {}
}
