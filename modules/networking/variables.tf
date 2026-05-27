variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "location" {
  description = "Azure region for the VNet"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "create_resource_group" {
  description = "Create the resource group if it does not exist"
  type        = bool
  default     = false
}

variable "address_space" {
  description = "Address space for the VNet (CIDR prefixes)"
  type        = list(string)
}

variable "dns_servers" {
  description = "Custom DNS servers for the VNet"
  type        = list(string)
  default     = null
}

variable "subnets" {
  description = "Map of subnets with configuration"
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
}

variable "private_dns_zones" {
  description = "Map of private DNS zones to create and link to the VNet"
  type = map(object({
    name                 = string
    registration_enabled = optional(bool, false)
  }))
  default = {}
}

variable "peerings" {
  description = "Map of VNet peerings to create"
  type = map(object({
    name                         = string
    remote_virtual_network_id    = string
    allow_virtual_network_access = optional(bool, true)
    allow_forwarded_traffic      = optional(bool, true)
    allow_gateway_transit        = optional(bool, false)
    use_remote_gateways          = optional(bool, false)
  }))
  default = {}
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for diagnostic settings"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to all networking resources"
  type        = map(string)
  default     = {}
}
