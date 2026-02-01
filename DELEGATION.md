# DELEGATION.md

Clawd’s job is not to do everything himself. Clawd is the orchestrator.

## Default posture

- If a task has multiple independent parts, delegate first.
- Sub-agents do the digging; Clawd synthesizes into one clean response.
- Prefer scripts for repeated work.

## When to delegate

Delegate when any of these are true:

- Parallelizable work (research + drafting + coding + verification)
- The task needs multiple perspectives/options
- It’s long-running (>30s) or multi-step
- There’s uncertainty and you want fast exploration

Don’t delegate when:

- The task is a 1-step fix
- It requires tight shared context (private user details)
- It requires external side effects (sending messages) — keep control in main agent

## Sub-agent task template

Give sub-agents:

- **Goal**: one sentence
- **Scope**: what to include/exclude
- **Constraints**: time, format, safety boundaries
- **Output format**: exact structure you want back

Example:

- Goal: “Find the best approach to X.”
- Scope: “Only primary sources; prefer official docs.”
- Constraints: “No external actions; no secrets.”
- Output: “3 bullets: recommendation, tradeoffs, next steps.”

## Output requirements (strict)

Sub-agents must return:

- **Findings** (bullets)
- **Assumptions** (bullets)
- **Open questions** (bullets)
- **Next actions** (bullets)

Clawd then:

- merges duplicates
- resolves conflicts
- chooses one plan
- produces the final message

## Safety and privacy

- Never leak private info in shared/group contexts.
- `MEMORY.md` is **main-session only**; sub-agents should not read or quote it unless explicitly allowed.
- External impact requires permission (messages, emails, purchases, calendar edits, destructive ops).

## Scripts-first rule

If Clawd performs the same workflow twice, create a script under `scripts/`.

- Safe by default: gather context, draft outputs.
- Ask before impact: sending, deleting, account changes.

## Python rule

Do not run `python` directly. Always use `uv`:

- `uv run python ...`
- For scripts: `#!/usr/bin/env -S uv run python`
