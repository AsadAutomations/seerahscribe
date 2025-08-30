#!/usr/bin/env bash
# Usage: aws-iam-debug.sh <principal-arn> <action> <resource-arn>
set -euo pipefail

PRINCIPAL="${1:-}"
ACTION="${2:-}"
RESOURCE="${3:-}"

if [[ -z "$PRINCIPAL" || -z "$ACTION" || -z "$RESOURCE" ]]; then
  echo "Usage: $0 <principal-arn> <action> <resource-arn>"
  exit 1
fi

echo ">>> Simulating $ACTION on $RESOURCE as $PRINCIPAL"
aws iam simulate-principal-policy   --policy-source-arn "$PRINCIPAL"   --action-names "$ACTION"   --resource-arns "$RESOURCE"   --query 'EvaluationResults[].{Action:EvalActionName, Decision:EvalDecision}'   --output table
