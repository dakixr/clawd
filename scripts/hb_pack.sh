#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TZ_NAME="Europe/Luxembourg"

usage() {
  cat <<'USAGE'
Usage: hb_pack.sh [--write]

Gathers heartbeat context (safe; does NOT send messages).

Options:
  --write   Write a Markdown report to memory/heartbeat/YYYY-MM-DD/HHMM.md
USAGE
}

WRITE=0
for arg in "$@"; do
  case "$arg" in
    --write) WRITE=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown arg: $arg"; usage; exit 2 ;;
  esac
done

# Compute calendar window (15–45 min from now) using uv (no direct python).
eval "$(uv run python - <<'PY'
from datetime import datetime, timedelta
from zoneinfo import ZoneInfo

tz = ZoneInfo("Europe/Luxembourg")
now = datetime.now(tz)
frm = now + timedelta(minutes=15)
to = now + timedelta(minutes=45)
print(f"NOW_LOCAL={now.isoformat()}")
print(f"FROM_ISO={frm.isoformat()}")
print(f"TO_ISO={to.isoformat()}")
PY
)"

report() {
  cat <<REPORT
# Heartbeat Context

- Now: ${NOW_LOCAL}
- Calendar window: ${FROM_ISO} → ${TO_ISO}

## Last checks
REPORT

  if [[ -f "${ROOT}/memory/heartbeat-state.json" ]]; then
    cat "${ROOT}/memory/heartbeat-state.json"
  else
    echo "(missing) ${ROOT}/memory/heartbeat-state.json"
  fi

  echo
  echo "## OpenClaw status"
  if command -v openclaw >/dev/null 2>&1; then
    echo
    echo '```'
    (openclaw status --all 2>&1 || true)
    echo '```'
  else
    echo "openclaw: not found on PATH"
  fi

  echo
  echo "## Calendar (gog)"
  if command -v gog >/dev/null 2>&1; then
    echo
    echo '```'
    gog calendar events dr7878@gmail.com --account dr7878@gmail.com --from "${FROM_ISO}" --to "${TO_ISO}" --json 2>&1 || true
    echo '```'
  else
    echo "gog: not found (skip calendar fetch)"
  fi

  echo
  echo "## Notes"
  cat <<'NOTES'
- This script does not send messages.
- If you want to notify Daniel, draft the message first and ask permission when needed.
NOTES
}

OUT="$(report)"

if [[ "$WRITE" -eq 1 ]]; then
  DAY_DIR="${ROOT}/memory/heartbeat/$(TZ=${TZ_NAME} date +%F)"
  mkdir -p "$DAY_DIR"
  FILE="${DAY_DIR}/$(TZ=${TZ_NAME} date +%H%M).md"
  printf "%s\n" "$OUT" > "$FILE"
  echo "$FILE"
else
  printf "%s\n" "$OUT"
fi
