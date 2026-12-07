#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$LAB_DIR"

docker rm -f jenkins-cicd-smoke >/dev/null 2>&1 || true
docker compose down -v --remove-orphans
docker image rm -f jenkins-cicd-lab:1.0.0 >/dev/null 2>&1 || true
