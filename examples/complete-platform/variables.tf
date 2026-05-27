variable "resource_group_name" {
  description = "Existing resource group name"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "platform-vnet"
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Subnet configurations"
  type = map(object({
    name             = string
    address_prefixes = list(string)
    nsg_rules = optional(list(object({
      name                          = string
      priority                      = number
      direction                     = string
      access                        = string
      protocol                      = string
      source_port_range             = optional(string, "*")
      destination_port_range        = string
      source_address_prefixes       = optional(list(string), ["*"])
      destination_address_prefixes  = optional(list(string), ["*"])
    })), [])
    service_endpoints = optional(list(string))
    delegation = optional(object({
      name         = string
      service_name = string
      actions      = list(string)
    }))
  }))
  default = {
    aks = {
      name             = "aks-subnet"
      address_prefixes = ["10.0.1.0/24"]
    }
    workload = {
      name             = "workload-subnet"
      address_prefixes = ["10.0.2.0/24"]
    }
    private-endpoints = {
      name             = "pe-subnet"
      address_prefixes = ["10.0.3.0/24"]
    }
  }
}

variable "monitor_workspace_name" {
  description = "Name of the Log Analytics Workspace"
  type        = string
  default     = "platform-logs"
}

variable "keyvault_name" {
  description = "Name of the Key Vault"
  type        = string
}

variable "aks_cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "platform-aks"
}

variable "postgres_server_name" {
  description = "Name of the PostgreSQL Flexible Server"
  type        = string
}

variable "postgres_admin_login" {
  description = "PostgreSQL admin login"
  type        = string
  sensitive   = true
}

variable "postgres_admin_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
}

variable "ops_email" {
  description = "Ops team email for alerts"
  type        = string
  default     = "ops@example.com"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
