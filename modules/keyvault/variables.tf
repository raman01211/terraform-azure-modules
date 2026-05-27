variable "vault_name" {
  description = "Name of the Key Vault"
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "sku_name" {
  description = "SKU name for the Key Vault (standard, premium)"
  type        = string
  default     = "standard"
}

variable "tenant_id" {
  description = "Tenant ID for the Key Vault"
  type        = string
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention days (7-90)"
  type        = number
  default     = 7
}

variable "purge_protection_enabled" {
  description = "Enable purge protection"
  type        = bool
  default     = true
}

variable "rbac_authorization_enabled" {
  description = "Enable RBAC authorization (instead of access policies)"
  type        = bool
  default     = true
}

variable "private_endpoint_enabled" {
  description = "Enable private endpoint for the Key Vault"
  type        = bool
  default     = false
}

variable "subnet_id" {
  description = "Subnet ID for the private endpoint (required when private_endpoint_enabled is true)"
  type        = string
  default     = null
}

variable "private_dns_zone_id" {
  description = "Private DNS Zone ID for the private endpoint"
  type        = string
  default     = null
}

variable "network_acls" {
  description = "Network ACLs for the Key Vault"
  type = object({
    bypass                     = string
    default_action             = string
    ip_rules                   = optional(list(string))
    virtual_network_subnet_ids = optional(list(string))
  })
  default = null
}

variable "secrets" {
  description = "Map of secrets to create (name = value)"
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "access_policies" {
  description = "List of access policy objects (used when rbac_authorization_enabled is false)"
  type = list(object({
    object_id               = string
    key_permissions         = optional(list(string), [])
    secret_permissions      = optional(list(string), [])
    certificate_permissions = optional(list(string), [])
    storage_permissions     = optional(list(string), [])
  }))
  default = []
}

variable "keys" {
  description = "Map of keys to create"
  type = map(object({
    key_type = string
    key_size = optional(number)
    key_opts = list(string)
    rotation_policy = optional(object({
      time_after_creation = string
      expire_after         = string
      notify_before_expiry = optional(string)
    }))
  }))
  default = {}
}

variable "certificates" {
  description = "Map of certificates to import"
  type = map(object({
    certificate_path     = string
    certificate_password = optional(string)
  }))
  default = {}
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for diagnostic settings"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the Key Vault"
  type        = map(string)
  default     = {}
}
