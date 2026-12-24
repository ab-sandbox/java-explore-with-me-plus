#!/usr/bin/env bash
set -euo pipefail

jq -e '
  [.Results[]? | .Packages[]?] | length > 0
' reports/trivy-sca.json

jq '{
  packages: ([.Results[]? | .Packages[]?] | length),
  vulnerabilities: (
    [.Results[]? | .Vulnerabilities[]?] | length
  )
}' reports/trivy-sca.json
