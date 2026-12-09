## Configuration

Open the app as an admin. Everything is configured in **Settings**:

1. **Telegram** — create a bot with @BotFather, paste the token and your chat
   ID, enable alerts, save, then press *Send test message*.
2. **AI judge** (optional) — any OpenAI-compatible base URL, key and model.
   Set the daily call cap and, if you know your provider's prices, the USD per
   1M tokens so the daily budget can be enforced. *Test AI connection* checks
   that the endpoint returns JSON.
3. **eBay** (optional) — free App ID / Cert ID from developer.ebay.com. Used for
   the eBay source and as the most reliable reference new price.
4. **Reference price** — chain: eBay → Amazon → median of seen listings. Geizhals
   and idealo currently answer with a Cloudflare challenge and are not used.

## Data and backups

- SQLite database and logs: `__DATA_DIR__` (0750, app user only).
- YunoHost backups take a consistent SQLite snapshot (the service is stopped
  for a second) and include the data directory and the app venv.
- Restore works offline; migrations run automatically on start.

## Resource use

The service is capped at 300 MB RAM and runs one process (web UI + scheduler +
Telegram polling). No headless browser is installed or needed.

## Scraping etiquette

Kleinanzeigen searches run at most every 5 minutes, with jitter and per-host
rate limiting; 403/429 responses put the source on an exponential backoff.
Amazon is queried at most once per search per week. Keep intervals moderate and
use this for personal use only.
