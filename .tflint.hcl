plugin "aws" {
  enabled = true
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
  version = "0.32.0" 
}

# Fail any AWS resource missing these tags.
rule "aws_resource_missing_tags" {
  enabled = true
  tags = ["Project", "Env", "Component", "ManagedBy", "Owner", "CostCenter", "DataClassification"]
}

# Encourage setting required_version
rule "terraform_required_version" {
  enabled = true
}
