#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
bin="${OPENCODE_BIN:-opencode}"
consumer="$root/consumer"
log_dir="$root/logs"
log="$log_dir/plain-$(date +%Y%m%d-%H%M%S).log"

mkdir -p "$log_dir"

printf 'writing log to %s\n' "$log"

(
  cd "$consumer"
  env -u OPENCODE_CONFIG_DIR -u XDG_CONFIG_HOME -u XDG_DATA_HOME -u XDG_CACHE_HOME -u XDG_STATE_HOME \
    timeout 15 "$bin" --print-logs "$@" 2>&1 | tee "$log"
)
