#!/usr/bin/env bash
set -euo pipefail

IMAGE="${1:-supply-chain-lab:1.0.0}"
SEVERITY="${2:-CRITICAL}"

printf 'Checking %s for %s vulnerabilities...\n' "$IMAGE" "$SEVERITY"

docker run --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy:latest image \
  --severity "$SEVERITY" \
  --exit-code 1 \
  --ignore-unfixed \
  "$IMAGE"
