SHELL := /bin/bash
TF ?= terraform
TFLINT ?= tflint
ENV_DIR ?= infra/envs/dev

.PHONY: bootstrap up smoke synth-iam policy-sim lint fmt validate

bootstrap:
	@echo ">>> terraform init in $(ENV_DIR)"
	@$(TF) -chdir=$(ENV_DIR) init -input=false

up: fmt validate

fmt:
	@$(TF) fmt -recursive

validate:
	@$(TF) -chdir=$(ENV_DIR) validate

smoke:
	@echo ">>> Versions"
	@$(TF) version
	@$(TFLINT) --version || true
	@echo ">>> Repo looks sane ✅"

synth-iam:
	@echo ">>> (placeholder) Synthesize IAM policies — wire in Phase 7"

policy-sim:
	@powershell.exe -NoProfile -ExecutionPolicy Bypass -File ci/policy-sim/run.ps1

lint:
	@$(TFLINT) --config $(CURDIR)/.tflint.hcl --chdir=$(ENV_DIR) -f compact
