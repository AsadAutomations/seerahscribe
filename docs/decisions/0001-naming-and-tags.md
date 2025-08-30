# ADR 0001: Naming and Tags
- **Status:** Accepted
- **Date:** 2025-08-29

## Decision
Adopt strict, collision-safe naming and mandatory tagging across all resources.

### Naming
Pattern: **`{project}-{env}-{component}[-{detail}]`** (lower-kebab).  
Examples:
- `seerah-scribe-dev-chunker`
- `seerah-scribe-prod-sfn-map`
- `seerah-scribe-dev-logs-access`

**Special cases**
- **KMS alias:** `alias/{project}-{env}-{component}`
- **S3 buckets:** `{project}-{env}-{component}` (may append short random suffix if needed for global uniqueness).
- **IAM roles/policies:** same pattern; path `/seerah-scribe/{env}/`.
- **CloudWatch log groups:** `/seerah-scribe/{env}/{component}`.

Allowed `env` values: `dev`, `staging`, `prod`.  
`component` maps to actor or AWS service boundary (e.g., `chunker`, `whisper`, `postproc`, `sfn`, `ecs-cluster`, `vpc`).

### Mandatory Tags
Every taggable resource must include:
- `Project = seerah-scribe`
- `Env = dev|staging|prod`
- `Component = <actor-or-service>`
- `ManagedBy = terraform`
- `Owner = <team-or-oncall>`
- `CostCenter = <code>`
- `DataClassification = public|internal|confidential|restricted`

Optional but recommended:
- `Repository = https://github.com/<org>/seerah-scribe`
- `Purpose`, `ExpiresAfter` (ISO date for ephemeral infra).

## Consequences
- Easier cost allocation and access reviews.
- Deterministic KMS aliasing and S3 naming.
- Linters will fail plans that omit required tags.

## References
- See `infra/modules/core/names` for a shared helper.
- `.tflint.hcl` enforces `aws_resource_missing_tags`.
