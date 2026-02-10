# tangent-infra

Terraform infrastructure repository for the Tangent platform on Azure.

## Stacks

### databricks-dev

- **Resource Group**: `tangent-databricks` (West Europe)
- **Databricks Workspace**: Premium tier for dev/ML workloads
- **Budget**: €400/month

```bash
cd databricks-dev
terraform init
terraform plan
terraform apply
```

### saas-prod

- **Resource Group**: `tangent-saas` (North Europe)
- **Container Apps Environment** with Log Analytics
- **Worker**: `tangent-saas-worker-2` (1–10 replicas, autoscaling)
- **Web Service**: `tangent-saas-web-service-2` (1–5 replicas, autoscaling)
- **Budget**: €250/month

```bash
cd saas-prod
cp terraform.tfvars.example terraform.tfvars   # fill in image tags
terraform init
terraform plan
terraform apply
```

### terraform-test

- **Resource Group**: `rg-terraform-test` (West Europe)
- **Container Apps Environment** with Log Analytics
- **Worker**: `tangent-worker` (0–2 replicas, scales to zero)
- **Web Service**: `tangent-web-service` (0–2 replicas, scales to zero)
- **No budget** — ephemeral sandbox environment

```bash
cd terraform-test
cp terraform.tfvars.example terraform.tfvars   # fill in image tags
terraform init
terraform plan
terraform apply
```

## Shared Modules

| Module                         | Description                              |
|--------------------------------|------------------------------------------|
| `modules/rg`                   | Azure Resource Group                     |
| `modules/databricks_workspace` | Azure Databricks Workspace               |
| `modules/container_apps_stack` | Container Apps Environment + apps        |
| `modules/budgets`              | Consumption budget with notifications    |
