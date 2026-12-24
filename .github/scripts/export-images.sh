#!/usr/bin/env bash
set -euo pipefail

mkdir -p artifacts

docker save \
  ewm-main-service:latest \
  ewm-stats-server:latest \
  | gzip -1 > artifacts/images.tar.gz

cd artifacts
sha256sum images.tar.gz > images.tar.gz.sha256

ls -lh
