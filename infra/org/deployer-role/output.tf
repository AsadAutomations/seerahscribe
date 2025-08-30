output "ci_role_arn" {
  value       = aws_iam_role.ci_deployer.arn
  description = "ARN of the org-level CI Terraform deployer role"
}
