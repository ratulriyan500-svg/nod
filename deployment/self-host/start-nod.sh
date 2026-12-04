#!/usr/bin/env bash
# Auto-started by devcontainer postStartCommand: bring Nod up after every Codespace start.
cd "$(dirname "$0")"
# Start the proxy FIRST, fully detached in its own session. The image build
# and `docker compose up --wait` below can take 10+ minutes, and a background
# process started only at the end of this script did not survive the
# postStart run (no proxy, no /tmp/nod-proxy.log after the rebuild), so the
# proxy must already be running - detached via setsid - before that long step.
# It answers 502 until the server on 4310 is ready.
if ! pgrep -f codespace-proxy.mjs > /dev/null; then
  setsid nohup node codespace-proxy.mjs > /tmp/nod-proxy.log 2>&1 < /dev/null &
fi
docker compose --file compose.yaml --env-file .env up -d --wait || docker compose --file compose.yaml --env-file .env up -d
# Make sure the proxy is still up once the stack is running.
if ! pgrep -f codespace-proxy.mjs > /dev/null; then
  setsid nohup node codespace-proxy.mjs > /tmp/nod-proxy.log 2>&1 < /dev/null &
fi
