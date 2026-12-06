#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# flags live in serve.toml; chunk/mtp/short come from the calibration file in ~/.cache/rusting_strata/
exec ./rustingstrata serve --preset serve.toml "$@"
