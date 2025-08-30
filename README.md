# Seerah Scribe — Phase 0 Skeleton

This repository is the **Phase 0** scaffold for Seerah Scribe: transcription + summarization system.

## What’s here

- **docs/** with ADRs:
  - `decisions/0001-naming-and-tags.md`
  - `decisions/0002-iam-strategy.md`
- **infra/** Terraform skeleton with a centralized naming/tags module.
- **ci/** minimal CI workflow + policy simulator stub.
- **tools/** starter scripts for IAM auth/debug.
- **app/** placeholders for containers.
- **Makefile** with standard dev targets.

## Quickstart

```bash
# 1) Install: terraform >= 1.6, tflint >= 0.53, aws-cli, make
# 2) Bootstrap the dev env (downloads providers, sets up .terraform)
make bootstrap

# 3) Run validation + linters
make up
make lint

# 4) Try the IAM policy simulator stub
make policy-sim
```

## Make targets

- `bootstrap` — terraform init for the dev env.
- `up` — terraform fmt/validate.
- `smoke` — sanity checks.
- `synth-iam` — placeholder for IAM synthesis (to be wired in Phase 7).
- `policy-sim` — runs CI policy simulator example.
- `lint` — tflint with strict tag checks.

---

**Next phases:** start with Phase 1 guardrails (SCPs, precreated KMS/buckets/logs).
