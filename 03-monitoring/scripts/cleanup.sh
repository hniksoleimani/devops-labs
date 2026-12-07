#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$LAB_DIR"

docker compose down -v --remove-orphans
for container in $(docker ps -aq --filter name=monitoring-cpu-); do
  docker rm -f "$container" >/dev/null 2>&1 || true
done
