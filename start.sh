#!/usr/bin/env bash
# One command: check both Sparks, build the engine image and send it to the worker, check the weights, start one rank
# on each Spark, wait for the API and smoke-test it.
# Usage: ./start.sh [restart]
# Configuration: scripts/config.sh defaults < .env < scripts/local.sh < exported environment.
# DRY_RUN=1 ./start.sh prints the full plan, including the link it finds, and changes nothing.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export SMOKE_FATAL=1
exec bash ./scripts/start-common.sh "$@"
