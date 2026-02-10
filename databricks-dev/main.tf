module "rg" {
  source   = "../modules/rg"
  name     = "tangent-databricks"
  location = "westeurope"

  tags = {
    Environment = "Dev"
    Application = "TruPositive"
    Purpose     = "Databricks"
    ManagedBy   = "Terraform"
  }
}

module "databricks" {
  source                      = "../modules/databricks_workspace"
  name                        = "tangent-databricks-dev"
  resource_group_name         = module.rg.name
  location                    = module.rg.location
  managed_resource_group_name = "rg-databricks-managed-dev"
  sku                         = "premium"
  tags                        = module.rg.tags
}

module "budget" {
  source = "../modules/budgets"

  budgets = [{
    name                = "budget-tangent-databricks"
    amount              = 400
    resource_group_id   = module.rg.id
    notification_emails = []
  }]
}
