#!/usr/bin/env bash
# Auto-started by devcontainer postStartCommand: bring Nod up after every Codespace start.
cd "$(dirname "$0")"
docker compose --file compose.yaml --env-file .env up -d --wait || docker compose --file compose.yaml --env-file .env up -d
if ! pgrep -f codespace-proxy.mjs > /dev/null; then
  nohup node codespace-proxy.mjs > /tmp/nod-proxy.log 2>&1 &
fi
