locals {
  project   = "seer"
  env       = "org"
  component = "ci-terraform-deployer"

  tags = {
    Project   = local.project
    Env       = local.env
    Component = local.component
    ManagedBy = "terraform"
    Owner     = var.owner
  }
}

# --- GitHub OIDC provider ---
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  # GitHub Actions OIDC root CA thumbprint (current); update if GitHub changes it.
  thumbprint_list = ["6938fd4d98bab03faadb97b34396831e3780aea1"]
  tags            = local.tags
}

# --- CI role trust policy ---
data "aws_iam_policy_document" "ci_trust" {
  statement {
    sid     = "GitHubOIDC"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = [
        "repo:${var.github_org}/${var.github_repo}:ref:${var.github_ref}"
      ]
    }
  }
}

resource "aws_iam_role" "ci_deployer" {
  name                 = "${local.project}-${local.env}-${local.component}"
  assume_role_policy   = data.aws_iam_policy_document.ci_trust.json
  description          = "Seerah Scribe CI Terraform deployer (org mgmt)"
  # max_session_duration = 3600   # optional
  tags                 = local.tags
}

# --- Minimal perms now; will tighten/expand later ---
data "aws_iam_policy_document" "ci_inline" {
  statement {
    sid     = "OrgRead"
    effect  = "Allow"
    actions = [
      "organizations:Describe*",
      "organizations:List*"
    ]
    resources = ["*"]
  }

  statement {
    sid     = "STSAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "ci_inline" {
  name   = "${local.project}-${local.env}-${local.component}-bootstrap"
  role   = aws_iam_role.ci_deployer.id
  policy = data.aws_iam_policy_document.ci_inline.json
}
