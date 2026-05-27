variable "server_name" {
  description = "Name of the PostgreSQL Flexible Server"
  type        = string
}

variable "location" {
  description = "Azure region for the server"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "sku_name" {
  description = "SKU name for the server (e.g. GP_Standard_D2s_v3)"
  type        = string
  default     = "GP_Standard_D2s_v3"
}

variable "storage_mb" {
  description = "Max storage allowed for the server in MB"
  type        = number
  default     = 32768
}

variable "version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "16"
}

variable "administrator_login" {
  description = "Administrator login name"
  type        = string
}

variable "administrator_password" {
  description = "Administrator password"
  type        = string
  sensitive   = true
}

variable "backup_retention_days" {
  description = "Backup retention days (7-35)"
  type        = number
  default     = 7
}

variable "geo_redundant_backup_enabled" {
  description = "Enable geo-redundant backups"
  type        = bool
  default     = false
}

variable "auto_grow_enabled" {
  description = "Enable auto-growth of storage"
  type        = bool
  default     = true
}

variable "public_network_access_enabled" {
  description = "Enable public network access (disable for private access)"
  type        = bool
  default     = false
}

variable "high_availability" {
  description = "High availability mode (ZoneRedundant, SameZone, null to disable)"
  type        = string
  default     = null
}

variable "maintenance_window" {
  description = "Maintenance window configuration"
  type = object({
    day_of_week  = optional(number, 0)
    start_hour   = optional(number, 2)
    start_minute = optional(number, 0)
  })
  default = null
}

variable "zone" {
  description = "Availability zone for the server"
  type        = string
  default     = null
}

variable "private_access" {
  description = "Enable private access with private endpoint"
  type        = bool
  default     = true
}

variable "virtual_network_id" {
  description = "Virtual Network ID for private DNS zone linkage"
  type        = string
  default     = null
}

variable "delegated_subnet_id" {
  description = "Subnet ID for the private endpoint (required when private_access is true)"
  type        = string
  default     = null
}

variable "databases" {
  description = "Map of databases to create"
  type = map(object({
    name      = string
    collation = optional(string, "en_US.utf8")
    charset   = optional(string, "utf8")
  }))
  default = {}
}

variable "firewall_rules" {
  description = "Map of firewall rules for public access"
  type = map(object({
    start_ip_address = string
    end_ip_address   = string
  }))
  default = {}
}

variable "cmk_key_vault_key_id" {
  description = "Key Vault key ID for customer-managed encryption (null for PMK)"
  type        = string
  default     = null
}

variable "cmk_user_assigned_identity_id" {
  description = "User-assigned identity ID for CMK access"
  type        = string
  default     = null
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for diagnostic settings"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the PostgreSQL server"
  type        = map(string)
  default     = {}
}
