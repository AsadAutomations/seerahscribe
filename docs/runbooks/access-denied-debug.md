# Runbook: Resolving AccessDenied

1. Capture the failing **request ID**, **principal ARN**, and **resource ARN**.
2. Run `tools/auth-debug/aws-iam-debug.sh <principal-arn> <action> <resource-arn>`.
3. Inspect SCPs, permission boundaries, identity policies, and resource policies.
4. If CI change: run `make policy-sim` with the relevant inputs to reproduce.
