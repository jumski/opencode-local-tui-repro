#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

rm -rf "$root/logs" "$root/.tmp" "$root/consumer/.opencode"
mkdir -p "$root/logs" "$root/.tmp" "$root/consumer/.opencode"

cat > "$root/consumer/.opencode/.gitignore" <<'EOF'
*
!.gitignore
EOF

printf 'reset repo-local state under %s\n' "$root"
