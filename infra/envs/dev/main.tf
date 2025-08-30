module "names" {
  source = "../../modules/core/names"

  project   = var.project
  env       = var.env
  component = var.component
  detail    = var.detail

  repository = var.repository

  # Extra tags merged with the module's mandatory tags
  extra_tags = {
    Owner      = var.owner
    CostCenter = var.cost_center
  }
}

# Convenience locals for this env (use these in resources)
locals {
  name           = module.names.name
  tags           = module.names.tags
  s3_bucket_name = module.names.s3_bucket_name
}
