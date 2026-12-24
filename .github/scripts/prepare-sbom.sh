#!/usr/bin/env bash
set -euo pipefail

mkdir -p reports

cp target/bom.json reports/bom.json

jq -e '
  [.components[]? |
    select((.purl // "") | startswith("pkg:maven/"))
  ] | length > 0
' reports/bom.json

jq '{
  format: .bomFormat,
  version: .specVersion,
  components: (.components | length)
}' reports/bom.json
