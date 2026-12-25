#!/usr/bin/env bash
set -euo pipefail

REGISTRY="ghcr.io"

OWNER="${GITHUB_REPOSITORY_OWNER,,}"
VERSION="${GITHUB_REF_NAME}"
COMMIT_SHA="${GITHUB_SHA}"

if [[ ! "$VERSION" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid release version: $VERSION" >&2
    exit 1
fi

REPORT_DIR="${REPORT_DIR:-reports}"

mkdir -p "$REPORT_DIR"

publish_image() {
    local image="$1"
    local remote="${REGISTRY}/${OWNER}/${image}"

    local release_ref="${remote}:${VERSION}"
    local commit_ref="${remote}:sha-${COMMIT_SHA}"

    echo "Publishing ${image}..."

    docker tag "${image}:latest" "$release_ref"
    docker tag "${image}:latest" "$commit_ref"

    docker push --platform linux/amd64 "$release_ref"
    docker push --platform linux/amd64 "$commit_ref"

    local digest_ref

    digest_ref=$(docker image inspect "$release_ref" \
        --format '{{range .RepoDigests}}{{println .}}{{end}}' \
        | grep -F "${remote}@sha256:" \
        | head -n 1)

    test -n "$digest_ref"

    echo "${image}=${digest_ref}" \
        >> "$REPORT_DIR/images.env"

    echo "Published: $digest_ref"
}

: > "$REPORT_DIR/images.env"

publish_image ewm-main-service
publish_image ewm-stats-server

echo "Published release: $VERSION"

cat "$REPORT_DIR/images.env"
