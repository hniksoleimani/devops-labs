#!/usr/bin/env bash
set -euo pipefail

docker image rm -f supply-chain-lab:1.0.0 >/dev/null 2>&1 || true
