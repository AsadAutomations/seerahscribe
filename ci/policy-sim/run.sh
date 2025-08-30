#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v aws >/dev/null 2>&1; then
  echo "aws-cli not installed; skipping simulator run."
  exit 0
fi

INPUT="example-input.json"
echo ">>> Simulating principal policy with $(jq -r '.PrincipalArn' < "$INPUT")"
aws iam simulate-principal-policy --cli-input-json file://$INPUT | jq '.EvaluationResults[] | {EvalActionName, EvalDecision}'
