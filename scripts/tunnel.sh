#!/bin/bash
set -x
curl -fsSL -o /tmp/cloudflared.tgz https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-arm64.tgz
tar xzf /tmp/cloudflared.tgz -C /tmp && chmod +x /tmp/cloudflared
nohup /tmp/cloudflared tunnel --url http://127.0.0.1:6080 --no-autoupdate > /tmp/cf.log 2>&1 &
for i in $(seq 1 30); do
  sleep 2
  URL=$(grep -oE 'https://[a-z0-9-]+\.trycloudflare\.com' /tmp/cf.log | head -1)
  if [ -n "$URL" ]; then echo "TUNNEL=$URL" | tee /tmp/tunnel.txt; break; fi
done
tail -12 /tmp/cf.log
