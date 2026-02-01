# TOOLS.md - Local Notes

This file is the setup-specific cheat sheet (IDs, paths, conventions, helper scripts).
Skills explain *how* tools work; this explains how *this* environment is wired.

## Key paths

- OpenClaw state/config: `~/.openclaw/` (config: `~/.openclaw/openclaw.json`)
- Workspace (this folder): `/Users/dakixr/clawd/`
- Dev projects: `/Users/dakixr/dev/`

## Python rule (important)

- Do **not** run `python`/`python3` directly.
- Always use `uv`:
  - Run a script: `uv run python scripts/foo.py`
  - One-liner: `uv run python -c "..."`
  - Tool-style script: `uvx <tool> ...` (when applicable)

## OpenClaw CLI (common)

- Delegation playbook: `DELEGATION.md`

- Status: `openclaw status --all`
- Health: `openclaw health`
- Cron: `openclaw cron list`

## Heartbeat helpers (scripts/)

- `scripts/hb_pack.sh` — gathers heartbeat context (safe; does not send messages).
- `scripts/scaffold.sh` — creates new scripts with sane defaults (bash or uv+python).

## Permission rules (operational)

Safe to do automatically:
- Read local files, gather status, check calendar/email, generate drafts/recommendations.

Ask Daniel first:
- Sending any message (Telegram/WhatsApp) that is not explicitly part of an agreed automation
- Sending emails to anyone
- Creating/modifying calendar events or reminders
- Purchases, payments, account changes, logins
- Destructive commands (delete/reset), system installs

