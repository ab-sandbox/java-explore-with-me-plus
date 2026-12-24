#!/usr/bin/env bash
set -euo pipefail

jq -e 'type == "array"' reports/gitleaks.json

jq '{
  findings: length,
  rules: ([.[].RuleID] | unique)
}' reports/gitleaks.json
