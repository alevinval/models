#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# chunk/mtp/short come from the calibration file in ~/.cache/rusting_strata/
exec ./rustingstrata serve \
  --model Qwen4-35B-A3B-UD-Q4_K_S-00001-of-00002.gguf \
  --ple Qwen4-35B-A3B-engram-Q8_0.gguf \
  --alias qwen-4-35b-a3b \
  --gpu --backend cuda \
  --ctx 120000 \
  --kv q8 \
  --temp 1.0 --top-k 20 --top-p 0.95 \
  --pin \
  --prefill-cpu \
  --addr 0.0.0.0:8080
