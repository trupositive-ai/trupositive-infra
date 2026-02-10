# tangent-infra

Terraform infrastructure repository for the Tangent platform on Azure.

## Stacks

### databricks-dev

- **Resource Group**: `tangent-databricks` (West Europe)
- **Databricks Workspace**: Premium tier for dev/ML workloads
- **Budget**: €400/month

#### Usage

```bash
cd databricks-dev
terraform init
terraform plan
terraform apply
```

## Shared Modules

| Module                | Description                              |
|-----------------------|------------------------------------------|
| `modules/rg`         | Azure Resource Group                     |
| `modules/databricks_workspace` | Azure Databricks Workspace     |
| `modules/budgets`    | Consumption budget with notifications    |
