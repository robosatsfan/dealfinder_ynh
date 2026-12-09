# DealFinder for YunoHost

YunoHost package (packaging v2) for
[DealFinder](https://github.com/robosatsfan/dealfinder) — a self-hosted deal
hunter for Kleinanzeigen, eBay, mydealz and shop product pages, with AI scoring
and Telegram alerts.

## Install

```bash
sudo yunohost app install https://github.com/robosatsfan/dealfinder_ynh
```

Requirements: YunoHost >= 12.1.17, Debian bookworm, amd64 or arm64 (Raspberry
Pi 4 with the 64-bit OS). Python dependencies are built in a venv during
install; this takes a few minutes on a Pi.

The app is installed with the **admins** permission by default (change it in
the webadmin). Telegram, AI and eBay credentials are entered after install in
the app's Settings page.

## Upgrade

```bash
sudo yunohost app upgrade dealfinder -u https://github.com/robosatsfan/dealfinder_ynh
```

The upgrade reinstalls the venv from the tagged upstream release and runs
Alembic migrations before restarting the service.

## Backup / restore

```bash
sudo yunohost backup create --apps dealfinder
sudo yunohost backup restore <archive> --apps dealfinder
```

The data directory (SQLite + settings) is included; the backup script stops the
service briefly to take a consistent SQLite snapshot.

## Notes

- No headless browser; scraping is limited to server-rendered pages (see the app
  README). Geizhals/idealo are behind Cloudflare and are not scraped.
- The systemd unit is hardened (`ProtectSystem=strict`, `MemoryMax=300M`) and
  only the data directory and log file are writable.
- Logs: `/var/log/dealfinder/dealfinder.log`, `journalctl -u dealfinder`.

## License

MIT (see `LICENSE`); the packaged application is MIT too.
