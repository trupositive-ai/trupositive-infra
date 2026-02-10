variable "worker_image" {}
variable "web_image" {}

module "rg" {
  source   = "../modules/rg"
  name     = "tangent-saas"
  location = "northeurope"

  tags = {
    Environment = "Prod"
    Application = "Tangent"
    Purpose     = "ContainerApps"
    ManagedBy   = "Terraform"
  }
}

module "containers" {
  source              = "../modules/container_apps_stack"
  resource_group_name = module.rg.name
  location            = module.rg.location
  tags                = module.rg.tags

  env_name           = "tangent-saas-ca-env"
  log_analytics_name = "tangent-saas-law"

  worker_name  = "tangent-saas-worker-2"
  web_name     = "tangent-saas-web-service-2"
  worker_image = var.worker_image
  web_image    = var.web_image

  worker_min_replicas = 1
  worker_max_replicas = 10
  web_min_replicas    = 1
  web_max_replicas    = 5
}

module "budget" {
  source = "../modules/budgets"

  budgets = [{
    name                = "budget-tangent-saas"
    amount              = 250
    resource_group_id   = module.rg.id
    notification_emails = []
  }]
}
