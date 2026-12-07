#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$LAB_DIR"

docker compose up -d --build
printf 'Jenkins: http://127.0.0.1:8081\n'
