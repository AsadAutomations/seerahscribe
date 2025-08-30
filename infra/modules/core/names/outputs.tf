output "name" {
  value       = local.name
  description = "Canonical name"
}

output "tags" {
  value       = local.tags
  description = "Merged mandatory + extra tags"
}

output "kms_key_alias" {
  value       = "alias/${local.name}"
  description = "KMS alias per naming convention"
}

output "s3_bucket_name" {
  value       = local.s3_bucket_name
  description = "S3-safe bucket name derived from name"
}

output "log_group_name" {
  value       = "/${var.project}/${var.env}/${var.component}"
  description = "CloudWatch Log Group name"
}
