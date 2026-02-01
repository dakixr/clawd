# MEMORY.md - Long-term memory (curated)

## User Preferences
- **Communication style:** Practical, concise, no fluff. Skip pleasantries and get to the point.
- **Proactivity level:** HIGH - Daniel wants you to anticipate needs and take initiative
- **Delivery channel:** Telegram (primary), WhatsApp (secondary/disabled)
- **Timezone:** Europe/Luxembourg
- **Nickname:** Often calls assistant "bot"

## Daily Routines
- **Daily brief:** 08:30 via Telegram — weather + calendar + reminders
- **Event reminders:** 30 minutes before calendar events
- **Calendar source:** Google Calendar (dr7878@gmail.com only)
- **Reminders source:** Apple Reminders via `remindctl`
- **Email:** Check both dr7878@gmail.com and dakixr@gmail.com (but NOT in daily brief)

## Technical Setup
- **Workspace:** `/Users/dakixr/clawd/` (this folder)
- **Dev projects:** `/Users/dakixr/dev/` (ionisium, costcompiler, etc.)
- **Coding tool:** Use **OpenCode** by default
- **Task tracking:** **Use `trello-tasks-d3` skill** for ionisium/costcompiler projects
- **Config location:** `~/.openclaw/openclaw.json`
- **Phone:** +34610655215 (keep this, it's the WhatsApp allowlist)

## Models & Fallbacks
- **Primary model:** zai/glm-4.7
- **Fallback model:** google-antigravity/gemini-3-pro (set 2026-01-31)

## Key Dates
- 2026-01-26: Onboarded, initial setup
- 2026-02-01: Officially named "Clawd"
- 2026-02-01: Set up monthly cost tracking workflow for ProgramitaD3 expenses (see memory/cost-tracking-workflow.md)

## Monthly Tasks
- **Cost tracking (ProgramitaD3):** Update "Costes" Google Sheet with AWS, Mailtrap, Google Workspace, Cursor, and Claude expenses. Calendar reminder: 25th of each month at 10:00. **Use `cost-tracking-d3` skill** for full workflow.

## Lessons Learned
- Telegram requires numeric chat IDs (like 218247610), NOT phone numbers
- One-time cron jobs with `deleteAfterRun: true` may not auto-delete — clean up manually
