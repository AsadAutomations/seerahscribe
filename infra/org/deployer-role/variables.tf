variable "region" {
  description = "AWS region for the org management account (IAM/Organizations are global; any region is fine)."
  type        = string
  default     = "eu-west-1"
}

variable "owner" {
  description = "Owner tag value"
  type        = string
  default     = "platform"
}

variable "github_org" {
  description = "GitHub organization/user that owns the repo"
  type        = string
}

variable "github_repo" {
  description = "Repository name (without org)"
  type        = string
}

variable "github_ref" {
  description = "Git ref to allow (e.g., refs/heads/main or refs/tags/v*)"
  type        = string
  default     = "refs/heads/main"
}
