#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${BASE_URL:-http://localhost:8080}"
REPORT_DIR="${REPORT_DIR:-reports}"
NEWMAN_VERSION="6.2.3"

mkdir -p "$REPORT_DIR"

npx --yes "newman@${NEWMAN_VERSION}" \
    run postman/feature.json \
    --env-var "baseUrl=${BASE_URL}" \
    --reporters cli,json,junit \
    --reporter-json-export "$REPORT_DIR/newman.json" \
    --reporter-junit-export "$REPORT_DIR/newman.xml"

jq -e '
    .run.stats.requests.total > 0
    and .run.stats.assertions.total > 0
    and (.run.failures | length) == 0
' "$REPORT_DIR/newman.json"

jq '{
    requests: .run.stats.requests,
    assertions: .run.stats.assertions,
    failures: (.run.failures | length)
}' "$REPORT_DIR/newman.json"
