# Run the AWS IAM Policy Simulator using the same JSON schema as run.sh:
#   PrincipalArn, ActionNames, ResourceArns, ContextEntries (optional)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$InputPath = Join-Path $ScriptDir "example-input.json"

if (-not (Test-Path $InputPath)) {
  Write-Error "Input file not found: $InputPath"
}

# Show which principal we are simulating
try {
  $principal = (Get-Content $InputPath -Raw | ConvertFrom-Json).PrincipalArn
  Write-Host ">>> Simulating principal policy with $principal"
} catch {
  Write-Host ">>> Simulating principal policy (could not parse PrincipalArn)"
}

# Call the same AWS CLI as the bash script did
$json = aws iam simulate-principal-policy --cli-input-json ("file://{0}" -f $InputPath)

if (-not $json) {
  Write-Error "No output from AWS CLI. Check your credentials/profile and ARNs."
}

# Pretty-print similar to: jq '.EvaluationResults[] | {EvalActionName, EvalDecision}'
$parsed = $json | ConvertFrom-Json
$rows = foreach ($r in $parsed.EvaluationResults) {
  [PSCustomObject]@{
    EvalActionName = $r.EvalActionName
    EvalDecision   = $r.EvalDecision
  }
}

if ($rows.Count -eq 0) {
  Write-Host "No EvaluationResults returned." -ForegroundColor Yellow
} else {
  $rows | Sort-Object EvalActionName | Format-Table -AutoSize
}

# Exit non-zero if any Deny (useful in CI)
if ($parsed.EvaluationResults | Where-Object { $_.EvalDecision -like "*Deny" }) {
  exit 2
}
