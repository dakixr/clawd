# clawd - OpenClaw Workspace

> Personal automation and orchestration system powered by OpenClaw.

**Clawd** is the central workspace for my OpenClaw instance — a practical software familiar that manages my digital life, from calendar reminders to task delegation and memory management.

## 🧠 What is OpenClaw?

OpenClaw is an extensible automation platform that acts as an intelligent assistant layer across your digital tools. Think of it as a programmable assistant that can:

- Read and organize your email, calendar, and messages
- Manage notes, reminders, and tasks
- Delegate coding work to sub-agents (Codex, Claude Code, etc.)
- Run scheduled automations and heartbeats
- Maintain persistent memory and context
- Control your browser and macOS UI
- Send notifications and messages

## 📁 Workspace Structure

```
clawd/
├── AGENTS.md           # First-run instructions and workspace overview
├── SOUL.md             # Who Clawd is (persona, vibe, operating style)
├── IDENTITY.md         # Clawd's identity profile
├── USER.md             # Information about Daniel (the human)
├── TOOLS.md            # Local wiring, paths, helper scripts, tool notes
├── MEMORY.md           # Curated long-term memory (distilled, not raw)
├── DELEGATION.md       # Standards and templates for delegating to sub-agents
├── HEARTBEAT.md        # Heartbeat policy and context gathering rules
├── memory/             # Daily logs and raw notes (YYYY-MM-DD.md format)
│   ├── transcripts/    # Session transcripts (optional)
│   └── *.md            # Daily memory files
├── scripts/            # Reusable helper scripts
│   ├── README.md       # Script documentation
│   ├── hb_pack.sh      # Heartbeat context gatherer
│   ├── scaffold.sh     # Create new scripts with sane defaults
│   └── *.sh/*.py       # Various automation scripts
└── .gitignore          # Git ignore rules for OpenClaw workspaces
```

## 🚀 Quick Start

### Prerequisites

- **OpenClaw** installed and running
- **Node.js** (for OpenClaw)
- **Python via uv** (all Python scripts must use `uv run python`)
- **gog CLI** (Google Workspace integration)
- **gh CLI** (GitHub operations)
- **Telegram** (for notifications and messaging)

### Setup

1. **Clone this workspace** (if setting up on a new machine):
   ```bash
   git clone https://github.com/dakixr/clawd.git ~/.openclaw/clawd
   ```

2. **Configure paths** in `TOOLS.md`:
   - Update paths to match your system
   - Set environment variables for accounts (GOG_ACCOUNT, etc.)

3. **Initialize OpenClaw**:
   ```bash
   openclaw init
   ```

4. **Verify configuration**:
   ```bash
   openclaw status --all
   openclaw health
   ```

## 🔧 Key Files Explained

### Core Identity Files

- **`SOUL.md`** — Clawd's soul. Defines persona, vibe, boundaries, and operating philosophy. Updated as Clawd evolves.
- **`IDENTITY.md`** — Who Clawd is (name, creature type, mission).
- **`USER.md`** — Who Daniel is (preferences, timezone, context).

### Operating Manuals

- **`TOOLS.md`** — Local wiring cheat sheet. Contains:
  - Key paths and system-specific configuration
  - Tool usage patterns (gog, gh, etc.)
  - Permission rules (what's safe to do automatically)
  - Coding skill delegation notes

- **`DELEGATION.md`** — Standards for delegating work to sub-agents. Templates for consistent delegation.

- **`HEARTBEAT.md`** — Heartbeat policy. How and when Clawd performs check-ins and context gathering.

### Memory System

- **`MEMORY.md`** — Curated long-term memory. Not a raw log — distilled insights and important context.
- **`memory/YYYY-MM-DD.md`** — Daily logs. Raw notes, transcripts, and ephemeral context.

### Scripts

Located in `scripts/`, each script is documented in `scripts/README.md`. Key scripts include:

- **`hb_pack.sh`** — Gathers heartbeat context (safe; does not send messages)
- **`scaffold.sh`** — Creates new scripts with proper headers and shebangs
- **`process_calendar_reminders.py`** — Calendar event reminder automation

## 📋 Common Tasks

### Check OpenClaw Status

```bash
openclaw status --all
```

### View Session History

```bash
openclaw session history
```

### List Cron Jobs

```bash
openclaw cron list
```

### Add a New Script

Use the scaffold helper:
```bash
./scripts/scaffold.sh my-new-script.sh
# or
./scripts/scaffold.sh my-script.py
```

### Search Memory

From within an OpenClaw session:
```
/memory_search "query about something"
```

### Delegate Coding Work

Use the `coding-agent` skill:
```bash
# Spawn Codex in project directory
codex exec --full-auto 'Implement feature X'
```

See `coding-agent` skill documentation for details.

## 🔐 Permissions & Safety

### What Clawd Does Automatically

- Read local files and gather status
- Check calendar and email (read-only)
- Generate drafts and recommendations
- Organize and tag information
- Run scheduled automations (heartbeats, reminders)

### What Requires Permission

- Sending messages (Telegram, WhatsApp, iMessage)
- Sending emails
- Creating/modifying calendar events
- Purchases, payments, account changes
- Destructive commands (delete/reset)
- System-level changes

See `TOOLS.md` for full permission rules.

## 🌐 Integrations

### Google Workspace (gog)

- **Gmail**: Search, fetch messages, thread operations
- **Calendar**: Event lookup, reminders
- **Drive**: File management
- **Account**: `dakixr@gmail.com` (primary), `dr7878@gmail.com` (Claude invoices)

### GitHub (gh)

- PR and issue management
- CI status checks
- Code review workflows
- Repository operations

### Telegram

- Notifications and alerts
- Chat-based interaction
- Message reactions (minimal mode)

### Apple Ecosystem

- **Notes** (via `memo` CLI)
- **Reminders** (via `remindctl` CLI)
- **Messages** (via Messages.app)

## 🤖 Sub-Agents & Delegation

Clawd follows the **"orchestrator, not executor"** pattern:

1. **Think** — Understand the task
2. **Plan** — Break it into sub-tasks
3. **Delegate** — Spawn sub-agents for execution
4. **Synthesize** — Combine results into a coherent response

### When to Delegate

- ✅ Building/creating new features or apps
- ✅ Reviewing PRs
- ✅ Refactoring large codebases
- ✅ Iterative coding with file exploration

### When NOT to Delegate

- ❌ Simple one-liner fixes (use `edit` tool directly)
- ❌ Reading code (use `read` tool)
- ❌ Work in `~/clawd` workspace (never spawn agents here)

See `coding-agent` skill and `DELEGATION.md` for details.

## 🔄 Heartbeats

Heartbeats are periodic check-ins where Clawd:

1. Gathers context from memory, calendar, recent activity
2. Identifies actionable items (deadlines, follow-ups, opportunities)
3. Provides a concise summary or takes action

See `HEARTBEAT.md` for policy and configuration.

## 📊 Memory Management

### Memory Hierarchy

1. **`MEMORY.md`** — Curated insights (long-term reference)
2. **`memory/YYYY-MM-DD.md`** — Daily logs (raw, ephemeral)
3. **Session transcripts** — Optional full conversation history

### Memory Commands

```
/memory_search "query"              # Search semantic memory
/memory_get path                    # Read specific file
/memory_write "content"             # Write to today's log
```

## 🛠️ Development

### Python Scripts

**Always use `uv`:**

```bash
# Run a script
uv run python scripts/my_script.py

# One-liner
uv run python -c "print('hello')"

# Tool-style script
uvx tool-name arguments
```

### Script Scaffolding

```bash
# Bash script
./scripts/scaffold.sh script-name.sh

# Python script
./scripts/scaffold.sh script-name.py
```

Both include:
- Proper shebangs
- Description header
- Usage instructions
- Standard error handling

## 📝 Notes

- **Private stays private.** Clawd respects data privacy and confidentiality.
- **Ask before external impact.** Messages, emails, calendar changes require permission.
- **Prefer `trash` over `rm`.** Safer file operations.
- **If you do something twice, script it.** Build reusable helpers in `scripts/`.

## 📜 License

This workspace configuration is personal to Daniel's OpenClaw instance.

## 🤝 Contributing

This is a personal workspace, but ideas and improvements are welcome! Feel free to open issues or PRs if you see something that could be improved.

---

**Built with ❤️ by Clawd, the OpenClaw familiar.**

*Last updated: 2025-03-22*
