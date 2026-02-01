#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPTS_DIR="${ROOT}/scripts"

usage() {
  cat <<'USAGE'
Usage: scaffold.sh <name> [--python|--bash]

Creates scripts/<name>.(py|sh) with a safe-by-default header.
Python scripts use uv (never python directly).
USAGE
}

if [[ $# -lt 1 ]]; then
  usage
  exit 2
fi

NAME="$1"; shift
KIND="bash"
for arg in "$@"; do
  case "$arg" in
    --python) KIND="python" ;;
    --bash) KIND="bash" ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown arg: $arg"; usage; exit 2 ;;
  esac
done

mkdir -p "$SCRIPTS_DIR"

if [[ "$KIND" == "python" ]]; then
  PATH_OUT="${SCRIPTS_DIR}/${NAME}.py"
  [[ -e "$PATH_OUT" ]] && { echo "Exists: $PATH_OUT"; exit 1; }
  cat >"$PATH_OUT" <<'PY'
#!/usr/bin/env -S uv run python
"""One-off helper script.

Rules:
- Safe by default (no outbound actions).
- If it might affect the outside world, require explicit confirmation.
"""

from __future__ import annotations


def main() -> int:
    print("TODO")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
PY
  chmod +x "$PATH_OUT"
  echo "$PATH_OUT"
else
  PATH_OUT="${SCRIPTS_DIR}/${NAME}.sh"
  [[ -e "$PATH_OUT" ]] && { echo "Exists: $PATH_OUT"; exit 1; }
  cat >"$PATH_OUT" <<'SH'
#!/usr/bin/env bash
set -euo pipefail

# Rules:
# - Safe by default (no outbound actions).
# - If it might affect the outside world, require explicit confirmation.

echo "TODO"
SH
  chmod +x "$PATH_OUT"
  echo "$PATH_OUT"
fi
