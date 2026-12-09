DealFinder watches German marketplaces for you and only pings you when
something is actually worth it.

- **Sources:** Kleinanzeigen.de (HTML), eBay.de (official Browse API),
  mydealz.de (RSS) and individual shop product URLs.
- **Deal logic:** per search, either a plain price limit, an AI judgement, or
  both.
- **Scam detection:** weighted heuristics (price anomalies, new accounts,
  payment/contact patterns, duplicate descriptions, seller blocks) plus an
  optional AI risk score.
- **Telegram:** alerts with inline buttons to ignore, mark as scam (blocks the
  seller), pause a search or mute for 1/8/24 hours; quiet hours with optional
  digest; `/status`, `/mute`, `/pause`.
- **Web UI:** no build step (Jinja2 + HTMX + Pico.css), behind YunoHost SSO,
  admin-only by default.

Everything that costs money or talks to the outside world (Telegram token, AI
endpoint, eBay keys) is configured in the web UI and stored in SQLite inside the
app's data directory — never in the package.
