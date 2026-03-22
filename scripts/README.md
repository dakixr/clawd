# scripts/ — Helper Scripts

Small, reusable helpers for repeated work.

## Principles

1. **Safe by default** — Gather context, don't perform external actions
2. **Ask before impact** — Sending messages/emails, account changes, purchases, destructive ops
3. **Use `uv` for Python** — Never call `python` directly
4. **Document thoroughly** — Each script should explain what it does and how to use it
5. **If you use it twice, script it** — Build reusable helpers

## Scripts

### Core Helpers

#### `hb_pack.sh` — Heartbeat Context Pack
Gathers comprehensive context for heartbeats including:
- System status (OpenClaw, disk, memory)
- Calendar events (upcoming window)
- Last-check state (persistent tracking)
- Weather (current location)
- Reminders (pending items)
- Quick email scan (recent important messages)
- Disk usage and health

**Usage:**
```bash
./scripts/hb_pack.sh
```

**Output:** JSON context pack that can be fed to heartbeat processing.

---

#### `scaffold.sh` — Script Scaffolder
Creates new helper scripts with proper headers and structure.

**Usage:**
```bash
# Bash script
./scripts/scaffold.sh my-new-script.sh

# Python script
./scripts/scaffold.sh my-new-script.py
```

**Includes:**
- Proper shebangs (`#!/usr/bin/env bash` or `#!/usr/bin/env python3`)
- Description header
- Usage instructions
- Standard error handling
- Set -e (bash) or proper exception handling (Python)

---

### Automation Scripts

#### `process_calendar_reminders.py` — Calendar Event Reminders
Processes calendar events and sends reminders for upcoming events (15-45 minute window).

**Usage:**
```bash
uv run python scripts/process_calendar_reminders.py
```

**Features:**
- Fetches events from Google Calendar (account: `dr7878@gmail.com`)
- Filters events in 15-45 minute window
- Skips all-day events
- Deduplicates using state file
- Sends Telegram reminders to chat ID 218247610

**Requirements:**
- `gog` CLI configured
- State file: `/Users/dakixr/.openclaw/state/event-reminders.json`

---

#### `stop_race_motivation.sh` — Motivational Race Assistant
(Description TBD — add details about what this script does)

**Usage:**
```bash
./scripts/stop_race_motivation.sh [options]
```

---

## Adding New Scripts

### 1. Use the Scaffolder

```bash
./scripts/scaffold.sh my-script.sh
# or
./scripts/scaffold.sh my-script.py
```

### 2. Implement Your Script

**Bash scripts:**
- Use `#!/usr/bin/env bash` shebang
- Add `set -euo pipefail` for strict error handling
- Document usage and examples in comments

**Python scripts:**
- Use `#!/usr/bin/env python3` shebang
- Always run via `uv run python`
- Include error handling and logging
- Document dependencies in comments

### 3. Test It

```bash
# Test locally
./scripts/my-script.sh --dry-run
# or
uv run python scripts/my-script.py --test

# Make executable
chmod +x scripts/my-script.sh
```

### 4. Document It

Add an entry to this README with:
- Script name and brief description
- Usage example
- Key features/requirements
- Any dependencies

## Script Guidelines

### DO ✅

- Keep scripts small and focused
- Use `set -euo pipefail` in bash scripts
- Handle errors gracefully
- Provide clear usage messages
- Support `--dry-run` or `--test` modes where appropriate
- Document assumptions and dependencies
- Use absolute paths or assume execution from workspace root

### DON'T ❌

- Call `python` directly (use `uv run python`)
- Make destructive changes without confirmation
- Hardcode secrets or sensitive data (use environment variables)
- Assume specific system states without checks
- Mix concerns (one script should do one thing well)

## Dependencies

### Required Tools

- **uv** — Python package manager and script runner
- **gog** — Google Workspace CLI (for calendar, email, etc.)
- **gh** — GitHub CLI (for repository operations)
- **jq** — JSON processor (for data manipulation)

### Installing Dependencies

```bash
# uv (Python)
curl -LsSf https://astral.sh/uv/install.sh | sh

# gog (Google Workspace)
npm install -g @dakixr/gog

# gh (GitHub)
brew install gh

# jq (JSON)
brew install jq
```

## Environment Variables

Scripts may require these environment variables:

```bash
# Google Workspace account
export GOG_ACCOUNT=dakixr@gmail.com

# Telegram (for notifications)
export TELEGRAM_BOT_TOKEN=your_token
export TELEGRAM_CHAT_ID=your_chat_id

# OpenClaw state
export OPENCLAW_STATE_DIR=/Users/dakixr/.openclaw/state
```

Set these in your shell profile (`~/.zshrc`, `~/.bashrc`) or script-specific `.env` files.

## Troubleshooting

### "Python not found" errors
Make sure you're running Python scripts via `uv`:
```bash
uv run python scripts/my-script.py
```

### Permission denied
Make scripts executable:
```bash
chmod +x scripts/my-script.sh
```

### gog/gh commands not found
Ensure tools are installed and in your PATH:
```bash
which gog
which gh
```

---

**Remember:** If you do something twice, script it. These helpers make Clawd more efficient and reliable.

