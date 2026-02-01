# Trello Tasks CLI

**Business:** ProgramitaD3
**Purpose:** Manage tasks for ProgramitaD3 projects via Trello boards

## Overview

ProgramitaD3 projects have their tasks tracked in Trello boards. Each project has:
- A **Trello board** with task cards organized by lists (Backlog, version milestones, etc.)
- A **local project directory** on the computer (associated via the CLI)
- A **custom CLI tool** to fetch tasks and mark them as done

## The Trello CLI

A Python/Typer-based tool for interacting with Trello boards from the command line.

### Key Features

- **Board linking:** Associate Trello boards with local project directories
- **Task fetching:** Pull tasks from boards in JSON or human-readable format
- **Soft done:** Mark tasks as done by adding a comment to the card (doesn't close the card)
- **Local tracking:** Stores done state in `~/.config/trello_fetcher/done_tasks.json`
- **Flexible filtering:** Include/exclude closed tasks, descriptions, filter by list

## CLI Commands

### Board Management

```bash
# List all your Trello boards
trello boards list

# Link a board to the current directory
trello boards link <board-id> [--path /path/to/project]

# Show linked boards
trello boards show

# Unlink a board
trello boards unlink <board-id>
```

### Task Operations

```bash
# Fetch tasks from linked boards (JSON format)
trello tasks fetch

# List tasks in human-readable format (grouped by board/list)
trello tasks list

# Include closed cards
trello tasks list --include-closed

# Show task descriptions
trello tasks list --include-desc

# Mark a task as done (adds comment to card + tracks locally)
trello tasks done <card-id>
```

## Workflow

1. **Link boards** to project directories when setting up
2. **Fetch tasks** to see what needs to be done
3. **Work on tasks** in your local project
4. **Mark as done** when complete (leaves comment on Trello card, doesn't close it)

## Example Projects

### Ionisium
- **Board ID:** `6662e099f252cf530330b90e`
- **Local path:** `/Users/dakixr/dev/ionisium/`
- **Lists:** Backlog, v1.1.0, v1.1.1, etc.

### CostCompiler
- Trello board setup pending
- Local path: `/Users/dakixr/dev/costcompiler/`

## Notes

- The "done" state is **local only** — cards remain open on Trello
- A comment is added to the card when marked done via CLI
- Tasks marked done show with a ✓ marker in `trello tasks list` output
- Useful for keeping remote work in sync without closing cards prematurely

**Last updated:** 2026-02-01
