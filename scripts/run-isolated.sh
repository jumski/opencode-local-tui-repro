#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
bin="${OPENCODE_BIN:-opencode}"
consumer="$root/consumer"
cfg="$root/consumer/.opencode"
tmp="$root/.tmp/xdg"
log_dir="$root/logs"
log="$log_dir/isolated-$(date +%Y%m%d-%H%M%S).log"

rm -rf "$tmp"
mkdir -p "$tmp/.config" "$tmp/.local/share" "$tmp/.cache" "$tmp/.local/state" "$log_dir"

printf 'writing log to %s\n' "$log"

(
  cd "$consumer"
  env \
    XDG_CONFIG_HOME="$tmp/.config" \
    XDG_DATA_HOME="$tmp/.local/share" \
    XDG_CACHE_HOME="$tmp/.cache" \
    XDG_STATE_HOME="$tmp/.local/state" \
    OPENCODE_CONFIG_DIR="$cfg" \
    timeout 15 "$bin" --print-logs "$@" 2>&1 | tee "$log"
)
