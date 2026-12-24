#!/usr/bin/env bash
set -euo pipefail

mkdir -p reports

semgrep scan \
  --config p/java \
  --config p/owasp-top-ten \
  --json \
  --output reports/semgrep.json \
  --sarif-output reports/semgrep.sarif \
  --error \
  .
