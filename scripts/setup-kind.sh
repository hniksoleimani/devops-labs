#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${KIND_CLUSTER_NAME:-devops-labs}"

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'Error: %s is required but not installed.\n' "$1" >&2
    exit 1
  fi
}

require_command docker
require_command kind
require_command kubectl

if ! docker info >/dev/null 2>&1; then
  printf 'Error: Docker is installed but not running.\n' >&2
  exit 1
fi

if kind get clusters | grep -Fxq "$CLUSTER_NAME"; then
  printf 'Kind cluster %s already exists.\n' "$CLUSTER_NAME"
else
  kind create cluster --name "$CLUSTER_NAME"
fi

kubectl cluster-info --context "kind-$CLUSTER_NAME"
printf 'Kind cluster %s is ready.\n' "$CLUSTER_NAME"
