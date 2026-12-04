#!/usr/bin/env bash
set -euo pipefail

LLAMA_BIN=$HOME/personal/llama.cpp/build/bin/llama-server
# LLAMA_BIN=/usr/bin/llama-server

exec "$LLAMA_BIN" \
  --metrics \
  --models-preset models.ini \
  --host 0.0.0.0 \
  --port 8080
