terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
  }
}

resource "azurerm_kubernetes_cluster" "this" {
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version
  sku_tier            = var.sku_tier
  node_resource_group = "${var.cluster_name}-nodes"

  oidc_issuer_enabled       = var.oidc_issuer_enabled
  workload_identity_enabled = var.workload_identity_enabled
  open_service_mesh_enabled = false

  azure_policy_enabled = var.azure_policy_enabled

  microsoft_defender {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }

  key_management_service {
    key_vault_key_id   = var.cmk_key_vault_key_id
    key_vault_network_access = "Public"
  }

  dynamic "default_node_pool" {
    for_each = var.node_pools[*]
    content {
      name                  = "system"
      vm_size               = var.node_pools[0].vm_size
      os_disk_size_gb       = lookup(var.node_pools[0], "os_disk_size_gb", 128)
      os_disk_type          = lookup(var.node_pools[0], "os_disk_type", "Managed")
      type                  = "VirtualMachineScaleSets"
      orchestrator_version  = var.kubernetes_version
      vnet_subnet_id        = var.node_pools[0].vnet_subnet_id
      enable_auto_scaling   = lookup(var.node_pools[0], "enable_auto_scaling", true)
      node_count            = lookup(var.node_pools[0], "node_count", null)
      min_count             = lookup(var.node_pools[0], "min_count", 1)
      max_count             = lookup(var.node_pools[0], "max_count", 5)
      max_pods              = lookup(var.node_pools[0], "max_pods", 50)
      zones                 = lookup(var.node_pools[0], "zones", ["1", "2", "3"])
      only_critical_addons_enabled = true
      upgrade_settings {
        max_surge = "25%"
      }
    }
  }

  dynamic "identity" {
    for_each = var.identity_type == "SystemAssigned" ? [1] : []
    content {
      type = "SystemAssigned"
    }
  }

  dynamic "identity" {
    for_each = var.identity_type == "UserAssigned" ? [1] : []
    content {
      type         = "UserAssigned"
      identity_ids = [var.user_assigned_identity_id]
    }
  }

  dynamic "network_profile" {
    for_each = [1]
    content {
      network_plugin      = var.network_plugin
      network_policy      = var.network_policy
      network_plugin_mode = var.network_plugin == "azure" ? "Overlay" : null
      pod_cidr            = var.network_plugin == "kubenet" ? var.pod_cidr : null
      service_cidr        = var.service_cidr
      dns_service_ip      = var.dns_service_ip
      docker_bridge_cidr  = var.docker_bridge_cidr
      outbound_type       = var.outbound_type
      load_balancer_sku   = "standard"
    }
  }

  dynamic "ingress_application_gateway" {
    for_each = var.ingress_application_gateway_enabled ? [1] : []
    content {
      gateway_id   = var.ingress_application_gateway_id
      subnet_cidr  = var.ingress_application_gateway_subnet_cidr
    }
  }

  dynamic "maintenance_window" {
    for_each = var.maintenance_window != null ? [var.maintenance_window] : []
    content {
      allowed {
        day   = maintenance_window.value.allowed.day
        hours = maintenance_window.value.allowed.hours
      }
      not_allowed {
        end   = maintenance_window.value.not_allowed.end
        start = maintenance_window.value.not_allowed.start
      }
    }
  }

  role_based_access_control {
    enabled = true
    dynamic "azure_active_directory" {
      for_each = var.rbac_aad_managed ? [1] : []
      content {
        managed                = true
        admin_group_object_ids = var.rbac_aad_admin_group_object_ids
        azure_rbac_enabled     = var.rbac_aad_azure_rbac_enabled
      }
    }
  }

  dynamic "monitor_metrics" {
    for_each = var.log_analytics_workspace_id != null ? [1] : []
    content {
      annotations_allowed = "*"
      labels_allowed      = "*"
    }
  }

  dynamic "oms_agent" {
    for_each = var.log_analytics_workspace_id != null ? [1] : []
    content {
      log_analytics_workspace_id = var.log_analytics_workspace_id
    }
  }

  tags = var.tags
}

resource "azurerm_kubernetes_cluster_node_pool" "user" {
  for_each = length(var.node_pools) > 1 ? {
    for i, pool in var.node_pools : pool.name != "system" ? pool.name : "user-${i}" => pool
  } : {}

  name                  = each.key
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size               = each.value.vm_size
  os_disk_size_gb       = lookup(each.value, "os_disk_size_gb", 128)
  os_disk_type          = lookup(each.value, "os_disk_type", "Managed")
  orchestrator_version  = lookup(each.value, "orchestrator_version", var.kubernetes_version)
  vnet_subnet_id        = each.value.vnet_subnet_id
  enable_auto_scaling   = lookup(each.value, "enable_auto_scaling", true)
  node_count            = lookup(each.value, "node_count", null)
  min_count             = lookup(each.value, "min_count", 1)
  max_count             = lookup(each.value, "max_count", 5)
  max_pods              = lookup(each.value, "max_pods", 50)
  zones                 = lookup(each.value, "zones", ["1", "2", "3"])
  node_labels           = lookup(each.value, "node_labels", null)
  node_taints           = lookup(each.value, "node_taints", null)
  priority              = lookup(each.value, "priority", "Regular")
  spot_max_price        = lookup(each.value, "spot_max_price", null)
  tags                  = var.tags

  upgrade_settings {
    max_surge = "25%"
  }

  lifecycle {
    ignore_changes = [
      node_count,
    ]
  }
}
