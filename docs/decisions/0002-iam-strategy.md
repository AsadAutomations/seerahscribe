# ADR 0002: IAM Strategy
- **Status:** Accepted
- **Date:** 2025-08-29

## Decision
Principle of least privilege with clear actor roles and CI-enforced analysis.

### Roles by actor
- `seerah-scribe-{env}-ecs-exec` — human `ecs exec` into tasks (break-glass, audited).
- `seerah-scribe-{env}-chunker-task`
- `seerah-scribe-{env}-whisper-task`
- `seerah-scribe-{env}-postproc-task`
- `seerah-scribe-{env}-sfn` — Step Functions orchestrator.
- `seerah-scribe-{env}-ci-deployer` — Terraform apply from CI.

### Policies
- Compose permissions from least-priv modules; attach to the role for that single actor.
- Deny wildcards; scope by resource ARN and condition keys (e.g., `aws:ResourceTag/Project`).
- Encrypt everything with **SSE-KMS** — keys named via the naming module.

### Guardrails (Org-level, Phase 1+)
- **SCPs:** IaC-only mutations, mandatory tags, deny shadow resources.
- **Access Analyzer** in CI to surface unused/overbroad permissions.
- **IAM Policy Simulator** run in CI with golden test cases.

### Operational tooling
- **Auth-debug** runbook & scripts to resolve `AccessDenied` quickly.
- Provenance: embed `job_id`, `chunk_id` in CloudWatch logs via structured logging.

## Consequences
- Predictable, reviewable IAM blast radius.
- Fast feedback loops on permission drift.

## References
- `ci/policy-sim/` for simulator stub.
- Phase 7 will wire Analyzer + simulator into PR checks.
