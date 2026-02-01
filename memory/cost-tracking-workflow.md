# Monthly Cost Tracking Workflow (ProgramitaD3)

**Purpose:** Track and update monthly expenses in Google Sheet "Costes"

## Sheet Details
- **Spreadsheet ID:** `1f7BYmRyD4TZ3XNBlGmmfuI13Isobh8gHGZSc-i7QqEw`
- **Sheet:** "Hoja 1"
- **Account:** `dakixr@gmail.com`
- **Last entry before monthly update:** Check sheet to see last date

## Services to Track

### 1. **AWS** (Amazon Web Services)
- **Email:** `no-reply@tax-and-invoicing.us-east-1.amazonaws.com`
- **Search:** `gog gmail messages search "from:no-reply@tax-and-invoicing.us-east-1.amazonaws.com newer_than:90d" --max 10 --include-body --json --account dakixr@gmail.com`
- **Extract:** `Total in EUR: €XXX,XX*`
- **Billing date:** ~2nd of each month
- **Pattern:** €92-145/month

### 2. **Mailtrap** (Railsware Products Studio LLC)
- **Email:** `invoice+statements@mailtrap.io`
- **Search:** `gog gmail messages search "from:invoice+statements@mailtrap.io newer_than:90d" --max 5 --include-body --json --account dakixr@gmail.com`
- **Extract:** `$20.00 USD` → convert to EUR (~18,40 €)
- **Billing date:** ~8th of each month

### 3. **Google Workspace**
- **Email:** Forwarded from `socios@ionisium.es`
- **Search:** `gog gmail messages search "from:socios@ionisium.es Google Workspace factura newer_than:90d" --max 5 --account dakixr@gmail.com`
- **Amount:** €5,75-5,76/month (consistent)
- **Billing date:** 1st of each month

### 4. **Cursor**
- **Payment:** €20/month (as of Feb 2026)
- **Billing date:** ~9th of each month
- **Note:** No email receipts - manual entry based on user confirmation

### 5. **Claude Pro** (Anthropic)
- **Email:** `invoice+statements@mail.anthropic.com`
- **Search:** `gog gmail messages search "from:invoice+statements@mail.anthropic.com newer_than:90d" --max 5 --include-body --json --account dr7878@gmail.com`
- **Extract:** €21,06 (€18.00 + €3.06 VAT Luxembourg 17%)
- **Billing date:** ~17-18th of each month

## Process

1. **Read last sheet entry** to determine where to continue
   ```bash
   gog sheets get 1f7BYmRyD4TZ3XNBlGmmfuI13Isobh8gHGZSc-i7QqEw "Hoja 1!A1:C999" --json --account dakixr@gmail.com | jq -r '.values | length'
   gog sheets get 1f7BYmRyD4TZ3XNBlGmmfuI13Isobh8gHGZSc-i7QqEw "Hoja 1!A1:C999" --json --account dakixr@gmail.com | jq -r '.values[-5:] | .[] | @tsv'
   ```

2. **Search emails** for each service (using `--include-body` for amounts)

3. **Extract amounts** from email bodies:
   - AWS: `grep -o "Total in EUR: €[0-9,]*"`
   - Mailtrap: Extract $20.00, convert to €18,40
   - Claude: Extract €21,06

4. **Append entries** to sheet:
   ```bash
   gog sheets append 1f7BYmRyD4TZ3XNBlGmmfuI13Isobh8gHGZSc-i7QqEw "Hoja 1!A:C" \
     --values-json '[["DD-mmm-YYYY","XX,XX €","Service"],...]' \
     --insert INSERT_ROWS --account dakixr@gmail.com
   ```

5. **Verify** by reading last entries

## Monthly Reminder
- **Calendar event:** "Add cost ProgramitaD3"
- **Frequency:** Once per month
- **Best timing:** After 20th of each month (when most invoices have arrived)

## Notes
- AWS amounts vary significantly (€92-145)
- Claude invoices go to `dr7878@gmail.com`, all others to `dakixr@gmail.com`
- Mailtrap is USD, needs EUR conversion (~0.92 rate)
- Cursor has no email receipts - user confirms €20/month
