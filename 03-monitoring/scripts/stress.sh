#!/usr/bin/env bash
set -euo pipefail

COUNT="${1:-8}"
CONTAINERS=()

cleanup() {
  for container in "${CONTAINERS[@]}"; do
    docker rm -f "$container" >/dev/null 2>&1 || true
  done
}
trap cleanup EXIT

for i in $(seq 1 "$COUNT"); do
  container="monitoring-cpu-$i"
  docker rm -f "$container" >/dev/null 2>&1 || true
  docker run -d --name "$container" alpine:3.22 sh -c 'while true; do :; done' >/dev/null
  CONTAINERS+=("$container")
done

printf 'CPU stress started with %s containers.\n' "$COUNT"
printf 'Watch Grafana and Prometheus for at least 90 seconds.\n'
sleep "${2:-90}"
