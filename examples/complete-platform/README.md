# Complete Platform Example

This example demonstrates how to use all the Terraform Azure Modules together to create a production-ready Azure platform.

## Architecture

The example provisions:
- **Virtual Network** with AKS, workload, and private endpoint subnets
- **Log Analytics Workspace** with container insights and metric alerts
- **Key Vault** with private endpoint and network ACLs
- **PostgreSQL Flexible Server** with zone-redundant HA, private access, and CMK
- **AKS Cluster** with system + workload node pools, AAD, OIDC, workload identity

## Usage

```bash
# Copy and edit the tfvars file
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values

# Initialize and deploy
terraform init
terraform plan
terraform apply -auto-approve

# Destroy when done
terraform destroy -auto-approve
```

## Prerequisites

- Azure subscription
- Existing resource group (specified in `resource_group_name`)
- Azure CLI authenticated (`az login`)

## Notes

- All modules use private networking where possible
- Key Vault network ACLs are set to deny public access (Azure Services bypass)
- AKS integrates with AAD for RBAC
- PostgreSQL uses zone-redundant high availability
- Log Analytics captures diagnostics from all services
