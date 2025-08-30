# names — central naming + tags

Usage:

```hcl
module "names" {
  source    = "../../modules/core/names"
  project   = "seerah-scribe"
  env       = "dev"
  component = "bootstrap"

  extra_tags = {
    Owner          = "platform"
    CostCenter     = "CC-1234"
    DataClassification = "internal"
  }
}

# Example:
# resource "aws_s3_bucket" "this" {
#   bucket = module.names.s3_bucket_name
#   tags   = module.names.tags
# }
```
