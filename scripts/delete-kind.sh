#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${KIND_CLUSTER_NAME:-devops-labs}"

if ! command -v kind >/dev/null 2>&1; then
  printf 'Error: kind is required but not installed.\n' >&2
  exit 1
fi

kind delete cluster --name "$CLUSTER_NAME"
printf 'Kind cluster %s deleted.\n' "$CLUSTER_NAME"
