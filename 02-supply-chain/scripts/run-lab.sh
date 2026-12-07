#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RESULTS_DIR="$LAB_DIR/results"
IMAGE="supply-chain-lab:1.0.0"

mkdir -p "$RESULTS_DIR"
docker build -t "$IMAGE" "$LAB_DIR"

docker run --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy:latest image --severity HIGH,CRITICAL --format table "$IMAGE" \
  | tee "$RESULTS_DIR/trivy.txt"

docker run --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  anchore/syft:latest "$IMAGE" -o cyclonedx-json \
  | tee "$RESULTS_DIR/sbom.cdx.json"

printf 'Built %s and generated scan and SBOM reports.\n' "$IMAGE"
