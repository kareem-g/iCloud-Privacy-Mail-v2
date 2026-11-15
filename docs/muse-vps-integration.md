# Muse signup from the VPS with the local iCloud app

Run `scripts/muse-vps-tunnel.sh [ssh-host]` on the PC **while the local
iCloud Privacy Mail app and Canada Mullvad are running**. The script opens
two SSH *reverse* forwards bound to the VPS loopback interface only:

- `127.0.0.1:18788` on the VPS forwards to this PC's app at
  `127.0.0.1:8788`. The app's normal admin login still applies.
- `127.0.0.1:19080` on the VPS is a reverse dynamic SOCKS proxy: connections
  from the Muse signup client exit through this PC's Mullvad connection.

Keep the tunnel terminal open until signup completes. The script does not
change the VPS route table, restart services, store passwords, or copy the
Apple app's database. Confirm both forwarded ports and the **proxy's** exit
country on the VPS before requesting a Muse code:

```bash
curl -sS -o /dev/null -w '%{http_code}\n' http://127.0.0.1:18788/
curl --socks5-hostname 127.0.0.1:19080 -4 -fsS https://ipinfo.io/json
```

The first should be `200`, and the second should report `"country": "CA"`.
The signup command on the VPS uses
`--icloud-app-url http://127.0.0.1:18788 --proxy socks5h://127.0.0.1:19080`.
Do **not** turn on `wg-quick` or `--mullvad` on the VPS: that changes other
services' traffic and can interrupt SSH. Do not send Apple codes, passwords,
cookies, API keys, or mailbox data to GitHub or a shared log.
