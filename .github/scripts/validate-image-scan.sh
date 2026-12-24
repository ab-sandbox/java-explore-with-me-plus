#!/usr/bin/env bash
set -euo pipefail

REPORT="${1:-reports/trivy-image.json}"

jq -e '
    [.Results[]? | .Packages[]?] | length > 0
' "$REPORT"

jq '{
    artifact: .ArtifactName,
    os: .Metadata.OS,
    targets: [
        .Results[]? | {
            target: .Target,
            class: .Class,
            type: .Type,
            packages: ((.Packages // []) | length),
            vulnerabilities: ((.Vulnerabilities // []) | length)
        }
    ],
    vulnerabilities_by_severity: (
        [.Results[]? | .Vulnerabilities[]?]
        | group_by(.Severity)
        | map({
            severity: .[0].Severity,
            count: length
        })
    )
}' "$REPORT"
