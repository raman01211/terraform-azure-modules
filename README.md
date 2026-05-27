# Terraform Azure Modules

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.5-844FBA?logo=terraform)](https://www.terraform.io)
[![Azure](https://img.shields.io/badge/Azure-%3E%3D3.0-0078D4?logo=microsoft-azure)](https://azure.microsoft.com)
[![HCL](https://img.shields.io/badge/language-HCL-blueviolet)](https://github.com/hashicorp/hcl)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Production-grade reusable Terraform modules for provisioning Azure infrastructure. Each module follows Azure Well-Architected Framework best practices, supports private networking, integrates with Azure Policy and Microsoft Defender.

## Architecture

```
                    ┌─────────────────────┐
                    │   Complete Platform  │
                    │    Example (Root)    │
                    └──────────┬──────────┘
         ┌─────────────────────┼─────────────────────┐
         │         │           │           │         │
    ┌────▼───┐ ┌──▼────┐ ┌───▼────┐ ┌───▼────┐ ┌───▼────┐
    │  AKS   │ │Network│ │Postgres│ │Monitor │ │Key Vault│
    │ Module │ │Module │ │ Module │ │ Module │ │ Module  │
    └────────┘ └───────┘ └────────┘ └────────┘ └────────┘
```

## Features

- **AKS** — Secure clusters with RBAC, AAD, OIDC, workload identity, Azure Policy, Defender, maintenance windows, multiple node pools
- **Networking** — Hub-and-spoke ready VNets with NSGs, service endpoints, private DNS zones, VNet peering
- **PostgreSQL** — Flexible Server with HA, CMK encryption, private endpoints, geo-redundant backups
- **Monitoring** — Log Analytics, metrics & activity log alerts, action groups, scheduled queries
- **Key Vault** — RBAC/access-policy mode, soft-delete, purge protection, private endpoint, secrets/keys/certificates

## Quick Start

```bash
# Clone and init
git clone https://github.com/raman01211/terraform-azure-modules.git
cd terraform-azure-modules

# Validate all modules
make validate

# Deploy with example
cd examples/complete-platform
terraform init
terraform plan
terraform apply
```

## Module List

| Module | Path | Description |
|--------|------|-------------|
| AKS | `modules/aks` | Production AKS cluster with managed identity, AAD, and monitoring |
| Networking | `modules/networking` | VNet, subnets, NSGs, peering, private DNS |
| PostgreSQL | `modules/postgresql` | Flexible Server with HA, private access, CMK |
| Monitoring | `modules/monitoring` | Log Analytics, alerts, action groups |
| Key Vault | `modules/keyvault` | Vault, secrets, keys, access policies |

## Prerequisites

| Tool | Version |
|------|---------|
| Terraform | >= 1.5 |
| Azure CLI | Latest |
| terraform-docs | Latest (for docs generation) |
| jq | Latest (for validation scripts) |

## Commands

| Command | Description |
|---------|-------------|
| `make init` | Initialize all modules |
| `make validate` | Validate all module configurations |
| `make plan` | Run terraform plan on complete example |
| `make apply` | Deploy the complete example |
| `make destroy` | Tear down the complete example |
| `make lint` | Check formatting with `terraform fmt` |
| `make docs` | Generate documentation via terraform-docs |
| `make test` | Run all validation checks |
| `make clean` | Remove .terraform directories and lock files |
