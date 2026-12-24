#!/usr/bin/env bash
set -euo pipefail

mkdir -p reports

docker run --rm \
  --user "$(id -u):$(id -g)" \
  -v "$PWD:/repo:ro" \
  -v "$PWD/reports:/reports" \
  ghcr.io/gitleaks/gitleaks:v8.30.1@sha256:c00b6bd0aeb3071cbcb79009cb16a60dd9e0a7c60e2be9ab65d25e6bc8abbb7f \
  git /repo \
  --platform=github \
  --log-opts="--all" \
  --redact=100 \
  --report-format=json \
  --report-path=/reports/gitleaks.json \
  --exit-code=1 \
  --no-banner
