terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
  }

  backend "local" {}
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = false
      recover_soft_deleted_key_vaults = true
    }
  }
}

data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "networking" {
  source = "../../modules/networking"

  vnet_name           = var.vnet_name
  location            = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  address_space       = var.vnet_address_space

  subnets = var.subnets

  private_dns_zones = {
    postgres = {
      name = "${var.postgres_server_name}.private.postgres.database.azure.com"
    }
    keyvault = {
      name = "privatelink.vaultcore.azure.net"
    }
  }

  log_analytics_workspace_id = module.monitoring.workspace_id

  tags = var.tags
}

module "monitoring" {
  source = "../../modules/monitoring"

  workspace_name      = var.monitor_workspace_name
  location            = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  retention_in_days   = 30
  sku                 = "PerGB2018"

  alerts = {
    cpu_high = {
      name             = "${var.environment}-cpu-high"
      description      = "CPU usage exceeds 80%"
      scopes           = []
      severity         = 2
      frequency        = "PT5M"
      window_size      = "PT15M"
      metric_namespace = "Microsoft.Compute/virtualMachineScaleSets"
      metric_name      = "Percentage CPU"
      aggregation      = "Average"
      operator         = "GreaterThan"
      threshold        = 80
    }
    memory_high = {
      name             = "${var.environment}-memory-high"
      description      = "Memory usage exceeds 85%"
      scopes           = []
      severity         = 2
      frequency        = "PT5M"
      window_size      = "PT15M"
      metric_namespace = "Microsoft.Compute/virtualMachineScaleSets"
      metric_name      = "Available Memory Bytes"
      aggregation      = "Average"
      operator         = "LessThan"
      threshold        = 1073741824
    }
  }

  action_groups = {
    ops = {
      name      = "${var.environment}-ops-alerts"
      short_name = "ops-alert"
      email_receivers = [
        {
          name          = "ops-team"
          email_address = var.ops_email
        }
      ]
    }
  }

  tags = var.tags
}

module "keyvault" {
  source = "../../modules/keyvault"

  vault_name      = var.keyvault_name
  location            = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  soft_delete_retention_days = 7
  purge_protection_enabled   = true
  rbac_authorization_enabled = true

  private_endpoint_enabled = true
  subnet_id                = module.networking.subnet_ids["private-endpoints"]
  private_dns_zone_id      = module.networking.private_dns_zone_ids["keyvault"]

  network_acls = {
    bypass         = "AzureServices"
    default_action = "Deny"
  }

  log_analytics_workspace_id = module.monitoring.workspace_id

  tags = var.tags
}

module "postgresql" {
  source = "../../modules/postgresql"

  server_name         = var.postgres_server_name
  location            = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  sku_name            = "GP_Standard_D2s_v3"
  storage_mb          = 32768
  version             = 16

  administrator_login    = var.postgres_admin_login
  administrator_password = var.postgres_admin_password

  backup_retention_days        = 7
  geo_redundant_backup_enabled = true

  high_availability = "ZoneRedundant"

  private_access       = true
  delegated_subnet_id  = module.networking.subnet_ids["private-endpoints"]
  virtual_network_id   = module.networking.vnet_id

  databases = {
    app = {
      name = "${var.environment}_app"
    }
    analytics = {
      name = "${var.environment}_analytics"
    }
  }

  log_analytics_workspace_id = module.monitoring.workspace_id

  tags = var.tags
}

module "aks" {
  source = "../../modules/aks"

  cluster_name       = var.aks_cluster_name
  location           = data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  dns_prefix         = var.aks_cluster_name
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
      node_labels = {
        "workload" = "general"
      }
    }
  ]

  network_plugin = "azure"
  network_policy = "azure"

  rbac_aad_managed               = true
  rbac_aad_admin_group_object_ids = [data.azurerm_client_config.current.object_id]
  oidc_issuer_enabled            = true
  workload_identity_enabled      = true
  azure_policy_enabled           = true

  log_analytics_workspace_id = module.monitoring.workspace_id

  tags = var.tags
}
