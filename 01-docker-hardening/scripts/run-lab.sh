#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RESULTS_DIR="$LAB_DIR/results"
INSECURE="docker-hardening:insecure"
HARDENED="docker-hardening:hardened"

mkdir -p "$RESULTS_DIR"

docker build -f "$LAB_DIR/Dockerfile.insecure" -t "$INSECURE" "$LAB_DIR"
docker build -f "$LAB_DIR/Dockerfile.hardened" -t "$HARDENED" "$LAB_DIR"

{
  printf 'Insecure image size: '
  docker image inspect "$INSECURE" --format '{{.Size}} bytes'
  printf 'Hardened image size: '
  docker image inspect "$HARDENED" --format '{{.Size}} bytes'
  printf 'Insecure configured user: '
  docker image inspect "$INSECURE" --format '{{if .Config.User}}{{.Config.User}}{{else}}root{{end}}'
  printf 'Hardened configured user: '
  docker image inspect "$HARDENED" --format '{{.Config.User}}'
} | tee "$RESULTS_DIR/comparison.txt"

if command -v trivy >/dev/null 2>&1; then
  trivy image --severity HIGH,CRITICAL --format table "$INSECURE" | tee "$RESULTS_DIR/trivy-insecure.txt"
  trivy image --severity HIGH,CRITICAL --format table "$HARDENED" | tee "$RESULTS_DIR/trivy-hardened.txt"
elif docker info >/dev/null 2>&1; then
  docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --severity HIGH,CRITICAL --format table "$INSECURE" | tee "$RESULTS_DIR/trivy-insecure.txt"
  docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --severity HIGH,CRITICAL --format table "$HARDENED" | tee "$RESULTS_DIR/trivy-hardened.txt"
else
  printf 'Docker is unavailable; install Docker and Trivy to generate vulnerability reports.\n' | tee "$RESULTS_DIR/trivy-status.txt"
fi

printf 'Built %s and %s.\n' "$INSECURE" "$HARDENED"
