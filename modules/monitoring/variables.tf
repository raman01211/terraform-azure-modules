variable "workspace_name" {
  description = "Name of the Log Analytics Workspace"
  type        = string
}

variable "location" {
  description = "Azure region for the workspace"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "retention_in_days" {
  description = "Data retention in days"
  type        = number
  default     = 30
}

variable "sku" {
  description = "SKU for Log Analytics (PerGB2018, CapacityReservation)"
  type        = string
  default     = "PerGB2018"
}

variable "daily_quota_gb" {
  description = "Daily data ingestion quota in GB"
  type        = number
  default     = null
}

variable "reservation_capacity" {
  description = "Capacity reservation level in GB/day (for CapacityReservation SKU)"
  type        = number
  default     = null
}

variable "action_groups" {
  description = "Map of action groups for notifications"
  type = map(object({
    name      = string
    short_name = string
    email_receivers = optional(list(object({
      name          = string
      email_address = string
    })), [])
    sms_receivers = optional(list(object({
      name         = string
      country_code = string
      phone_number = string
    })), [])
    webhook_receivers = optional(list(object({
      name        = string
      service_uri = string
    })), [])
  }))
  default = {}
}

variable "alerts" {
  description = "Map of metric alert configurations"
  type = map(object({
    name             = string
    description      = string
    scopes           = list(string)
    severity         = number
    frequency        = string
    window_size      = string
    metric_namespace = string
    metric_name      = string
    aggregation      = string
    operator         = string
    threshold        = number
    dimensions = optional(list(object({
      name     = string
      operator = string
      values   = list(string)
    })), [])
    action_group_ids = optional(list(string), [])
  }))
  default = {}
}

variable "activity_log_alerts" {
  description = "Map of activity log alert configurations"
  type = map(object({
    name             = string
    description      = string
    scopes           = list(string)
    category         = string
    operation_name   = string
    status           = optional(string)
    caller           = optional(string)
    action_group_ids = optional(list(string), [])
  }))
  default = {}
}

variable "scheduled_query_rules" {
  description = "Map of scheduled query rule configurations"
  type = map(object({
    name             = string
    description      = string
    severity         = number
    frequency        = number
    time_window      = number
    query            = string
    trigger_operator = string
    threshold        = number
    enabled          = optional(bool, true)
    action_group_ids = optional(list(string), [])
  }))
  default = {}
}

variable "tags" {
  description = "Tags to apply to monitoring resources"
  type        = map(string)
  default     = {}
}
