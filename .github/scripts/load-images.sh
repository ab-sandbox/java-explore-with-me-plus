#!/usr/bin/env bash
set -euo pipefail

ARTIFACT_DIR="${1:-artifacts}"

echo "Verifying Docker image archive..."

(
    cd "$ARTIFACT_DIR"
    sha256sum -c images.tar.gz.sha256
)

echo "Loading Docker images..."

docker load -i "$ARTIFACT_DIR/images.tar.gz"

docker image inspect \
    ewm-main-service:latest \
    ewm-stats-server:latest \
    --format '{{.RepoTags}} ID={{.Id}}'
