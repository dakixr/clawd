# scripts/

Small, reusable helpers for repeated work.

Principles:
- **Safe by default:** gather context, don’t perform external actions.
- **Ask before impact:** sending messages/emails, account changes, purchases, destructive ops.
- **Use uv for Python:** never call python directly.

Scripts:
- `hb_pack.sh`: heartbeat context pack (status + calendar window + last-check state)
- `scaffold.sh`: scaffold a new helper script

