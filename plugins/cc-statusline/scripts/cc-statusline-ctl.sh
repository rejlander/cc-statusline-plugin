#!/usr/bin/env bash
# cc-statusline plugin controller.
# Toggles the statusLine block in ~/.claude/settings.json and ensures the
# `ccstatusline` binary + a sane default ccstatusline config are installed.
#
# Subcommands: on | off | status
#
# Env:
#   CLAUDE_PLUGIN_ROOT  — set by Claude Code when invoked through a plugin;
#                         falls back to the script's own parent dir for manual use.

set -euo pipefail

PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
SETTINGS_FILE="$HOME/.claude/settings.json"
CCSL_CONFIG_DIR="$HOME/.config/ccstatusline"
CCSL_CONFIG_FILE="$CCSL_CONFIG_DIR/settings.json"
DEFAULT_CONFIG="$PLUGIN_ROOT/assets/default-config.json"
PY="${PYTHON:-python3}"

die() { echo "cc-statusline: $*" >&2; exit 1; }

ensure_ccstatusline_installed() {
  if command -v ccstatusline >/dev/null 2>&1; then
    return 0
  fi
  echo "→ ccstatusline not found, installing globally via npm..."
  command -v npm >/dev/null 2>&1 || die "npm not found. Install Node.js first (https://nodejs.org)."
  npm i -g ccstatusline >/dev/null 2>&1 || die "npm i -g ccstatusline failed."
  echo "  installed: $(ccstatusline --version 2>/dev/null || command -v ccstatusline)"
}

ensure_default_config() {
  mkdir -p "$CCSL_CONFIG_DIR"
  if [ ! -f "$CCSL_CONFIG_FILE" ]; then
    cp "$DEFAULT_CONFIG" "$CCSL_CONFIG_FILE"
    echo "→ wrote default ccstatusline config: $CCSL_CONFIG_FILE"
  else
    echo "→ keeping existing ccstatusline config (not overwritten)"
  fi
}

settings_patch() {
  local action="$1"
  [ -f "$SETTINGS_FILE" ] || echo "{}" > "$SETTINGS_FILE"
  "$PY" - "$SETTINGS_FILE" "$action" <<'PYEOF'
import json, sys, os, tempfile
path, action = sys.argv[1], sys.argv[2]
with open(path) as f:
    data = json.load(f)

if action == "on":
    data["statusLine"] = {"type": "command", "command": "ccstatusline", "padding": 0}
elif action == "off":
    data.pop("statusLine", None)
else:
    sys.exit("unknown action: " + action)

fd, tmp = tempfile.mkstemp(dir=os.path.dirname(path) or ".", prefix=".settings.", suffix=".tmp")
with os.fdopen(fd, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
os.replace(tmp, path)
PYEOF
}

current_state() {
  if [ ! -f "$SETTINGS_FILE" ]; then
    echo "off"; return
  fi
  "$PY" -c "
import json,sys
try:
    d=json.load(open('$SETTINGS_FILE'))
    sl=d.get('statusLine') or {}
    cmd=(sl.get('command') or '').strip()
    print('on' if 'ccstatusline' in cmd else ('other' if cmd else 'off'))
except Exception:
    print('off')
"
}

case "${1:-}" in
  on)
    ensure_ccstatusline_installed
    ensure_default_config
    settings_patch on
    echo "✓ statusLine enabled in $SETTINGS_FILE"
    echo "  Open a new Claude Code window to see the change."
    ;;
  off)
    settings_patch off
    echo "✓ statusLine removed from $SETTINGS_FILE"
    echo "  Open a new Claude Code window to see the change."
    ;;
  status)
    state="$(current_state)"
    echo "statusLine state: $state"
    [ "$state" = "other" ] && echo "  (a non-ccstatusline command is configured — 'on' would replace it)"
    if [ -f "$CCSL_CONFIG_FILE" ]; then
      echo "ccstatusline config: $CCSL_CONFIG_FILE"
    else
      echo "ccstatusline config: (not yet written; 'on' will create it)"
    fi
    if command -v ccstatusline >/dev/null 2>&1; then
      echo "ccstatusline binary: $(command -v ccstatusline)"
    else
      echo "ccstatusline binary: (not installed; 'on' will install via npm)"
    fi
    ;;
  *)
    die "usage: $(basename "$0") {on|off|status}"
    ;;
esac
