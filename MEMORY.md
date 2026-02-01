# MEMORY.md - Long-term memory (curated)

## User Preferences
- **Communication style:** Practical, concise, no fluff. Skip pleasantries and get to the point.
- **Proactivity level:** HIGH - Daniel wants you to anticipate needs and take initiative
- **Delivery channel:** Telegram (primary)
- **Timezone:** Europe/Luxembourg
- **Nickname:** Often calls assistant "bot"

## Daily Routines
- **Daily brief:** 08:30 via Telegram — weather + calendar + reminders
- **Event reminders:** 30 minutes before calendar events
- **Calendar source:** Google Calendar (dr7878@gmail.com)
- **Reminders source:** Apple Reminders via `remindctl`

## Technical Setup
- **Workspace:** `/Users/dakixr/clawd/` (this folder)
- **Dev projects:** `/Users/dakixr/dev/`
- **Coding in this repo:** Use Cursor (this workspace)
- **Task tracking:** **Use `trello-tasks-d3` skill** for ionisium/costcompiler projects
- **Config location:** `~/.openclaw/openclaw.json`

## Models & Fallbacks
- **Primary model:** zai/glm-4.7
- **Fallback model:** google-antigravity/gemini-3-pro

## Key Dates
- 2026-01-26: Onboarded, initial setup
- 2026-02-01: Officially named "Clawd"
- 2026-02-01: Set up monthly cost tracking workflow for ProgramitaD3 expenses (see memory/cost-tracking-workflow.md)

## Monthly Tasks
- **Cost tracking (ProgramitaD3):** Update "Costes" Google Sheet with AWS, Mailtrap, Google Workspace, Cursor, and Claude expenses. Calendar reminder: 25th of each month at 10:00. **Use `cost-tracking-d3` skill** for full workflow.

## Lessons Learned
- Telegram requires numeric chat IDs (like 218247610), NOT phone numbers
- One-time cron jobs with `deleteAfterRun: true` may not auto-delete — clean up manually
