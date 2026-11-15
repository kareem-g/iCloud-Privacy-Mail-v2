#!/usr/bin/env bash
# Forward this machine's local iCloud Mail app and Canada-Mullvad egress to
# one VPS over SSH, without changing the VPS routing table or exposing ports.
set -euo pipefail

vps_host="${1:-renluftappen-vps}"
mail_port=18788
proxy_port=19080

if [[ "$vps_host" == -* ]]; then
  echo 'VPS host must not start with a dash' >&2
  exit 2
fi
if [[ "$(mullvad status)" != *'Connected'* ]] ||
   [[ "$(mullvad status)" != *'Visible location:       Canada'* ]]; then
  echo 'Connect this PC to Mullvad Canada first.' >&2
  exit 1
fi
if [[ "$(curl --noproxy '*' -sS -o /dev/null -w '%{http_code}' --max-time 5 http://127.0.0.1:8788/)" != 200 ]]; then
  echo 'The local iCloud Privacy Mail app must be running on 127.0.0.1:8788.' >&2
  exit 1
fi

echo 'Forwarding local iCloud app and Canada Mullvad egress to the VPS.'
echo "Remote app: 127.0.0.1:${mail_port}; remote SOCKS proxy: 127.0.0.1:${proxy_port}"
echo 'Keep this process running during a signup. Ctrl+C closes both forwards.'
exec ssh -o ExitOnForwardFailure=yes -o ServerAliveInterval=15 \
  -o ServerAliveCountMax=3 -N \
  -R "127.0.0.1:${mail_port}:127.0.0.1:8788" \
  -R "127.0.0.1:${proxy_port}" \
  "$vps_host"
