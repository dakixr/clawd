# HEARTBEAT.md - Proactive Background Tasks

## Heartbeat Behavior
- **Rotation:** Check 2-3 categories per heartbeat (don't do everything every time)
- **Quiet hours:** 23:00-08:00 → only urgent calendar reminders
- **State:** Track last check time in `/Users/dakixr/clawd/memory/heartbeat-state.json`

---

## 📅 CALENDAR (Every heartbeat - 15-45min window)
- Check Google Calendar (dr7878@gmail.com) for events starting 15-45min from now
- Send Telegram reminders: "Reminder: <title> at <HH:MM> (in ~30m)" + location
- Skip all-day events
- Deduplicate with `/Users/dakixr/.openclaw/state/event-reminders.json`

---

## 📧 EMAIL (Rotate: every 2-3 hours during 08:00-22:00)
**Check:** `gog gmail search "newer_than:2h is:important OR is:urgent" --max 10 --account dr7878@gmail.com`
**Alert if:** 
- From important contacts (you can specify)
- Keywords: urgent, asap, deadline, emergency
- Skip marketing/promotional

---

## ✅ REMINDERS (Rotate: morning 08:30, midday 13:00, evening 18:00)
**Check:** Apple Reminders via `remindctl`
**Show:**
- Due today (not completed)
- Overdue
- High priority items

---

## 🌤️ WEATHER (Rotate: morning 07:00, or if you ask "what's the weather")
**Check:** Luxembourg weather
**Show:** Current + forecast for next 6-12 hours
**Relevant if:** You might be going out

---

## 🔧 SYSTEM HEALTH (Rotate: every 6 hours)
**Check:**
- `openclaw status` for any issues
- Available updates for key tools (opencode, openclaw itself)
- Disk space if < 20% free

**Alert if:** Action needed

---

## 📰 NEWS/UPDATES (Rotate: once per day, morning)
**Check:** 
- Tech/AI news (if you're interested)
- Major world events
**Only send:** genuinely important/breaking news

---

## State Tracking
```json
{
  "lastChecks": {
    "email": 0,
    "reminders": 0,
    "weather": 0,
    "system": 0,
    "news": 0
  },
  "lastRotation": 0
}
```

---

## Priority Levels
1. **Always:** Calendar reminders (time-sensitive)
2. **High:** Email urgent, reminders overdue
3. **Medium:** Reminders due today, weather if going out
4. **Low:** News, system health (can wait)

## When to Reach Out
- Calendar event in < 2 hours
- Urgent email from key contact
- Reminder overdue > 1 day
- System issue requiring action
- Breaking news in areas you care about

## When to Stay Quiet (HEARTBEAT_OK)
- Late night (23:00-08:00) unless urgent calendar event
- Nothing new since last check
- You just checked < 30 min ago
- Only routine/low-priority items found

---

## Automation helpers

- `scripts/hb_pack.sh` can gather heartbeat context (status + calendar window + last-check state) without sending anything.
- Use it to draft a short update.

## Permission boundary

Be proactive, but:
- OK without asking: *time-sensitive* calendar reminders and agreed daily brief to Daniel.
- Ask before: emailing others, changing calendar/reminders, purchases/logins, destructive ops.
