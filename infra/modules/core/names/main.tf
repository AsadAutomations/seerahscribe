locals {
  name_parts = compact([var.project, var.env, var.component, var.detail])
  name       = join("-", local.name_parts)

  # Safe S3 bucket name
  s3_bucket_name = substr(replace(lower(local.name), "_", "-"), 0, 63)

  base_tags = {
    Project            = var.project
    Env                = var.env
    Component          = var.component
    ManagedBy          = "terraform"
    DataClassification = "internal"
  }

  repo_tag = var.repository == null ? {} : { Repository = var.repository }
  tags     = merge(local.base_tags, local.repo_tag, var.extra_tags)
}
