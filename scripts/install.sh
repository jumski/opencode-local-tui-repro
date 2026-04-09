#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cfg="$root/consumer/.opencode"
plugin="$root/plugin"

mkdir -p "$cfg" "$root/logs"

cat > "$cfg/tui.json" <<EOF
{
  "plugin": [
    "$plugin"
  ]
}
EOF

rm -f "$cfg/opencode.json" "$cfg/opencode.jsonc" "$cfg/tui.jsonc"

printf 'wrote local tui config pointing at %s\n' "$plugin"
