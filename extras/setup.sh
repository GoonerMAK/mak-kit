#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$CLAUDE_DIR"

touch "$CLAUDE_DIR/CLAUDE.md"
while IFS= read -r line; do
  case "$line" in
    "- "*) grep -qxF -- "$line" "$CLAUDE_DIR/CLAUDE.md" || printf '%s\n' "$line" >> "$CLAUDE_DIR/CLAUDE.md" ;;
  esac
done < "$DIR/CLAUDE.md"

SETTINGS="$CLAUDE_DIR/settings.json"
[ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"
cd "$CLAUDE_DIR"
node -e '
const fs = require("fs");
const s = JSON.parse(fs.readFileSync("settings.json", "utf8"));
s.env = { ...(s.env || {}), AGENT_NATIVE_PLANS_MODE: "local-files" };
fs.writeFileSync("settings.json", JSON.stringify(s, null, 2) + "\n");
'
echo "Added working rules to $CLAUDE_DIR/CLAUDE.md and AGENT_NATIVE_PLANS_MODE=local-files to settings.json"
