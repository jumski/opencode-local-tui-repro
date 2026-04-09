#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cfg="$root/consumer/.opencode"
plugin="$root/plugin"

mkdir -p "$cfg" "$root/logs"

cat > "$cfg/opencode.json" <<EOF
{
  "plugin": [
    "$plugin"
  ]
}
EOF

cat > "$cfg/tui.json" <<EOF
{
  "plugin": [
    "$plugin"
  ]
}
EOF

rm -f "$cfg/opencode.jsonc" "$cfg/tui.jsonc"

printf 'wrote local server+tui config pointing at %s\n' "$plugin"
