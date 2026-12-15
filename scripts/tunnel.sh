#!/bin/bash
set -x
HOST="${TUNNEL_HOST:-fm-vnc.0931116.xyz}"
export NO_PROXY="*"; export HTTPS_PROXY=""; export HTTP_PROXY=""; export ALL_PROXY=""
curl -fsSL -o /tmp/cloudflared.tgz https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-arm64.tgz
tar xzf /tmp/cloudflared.tgz -C /tmp && chmod +x /tmp/cloudflared
/tmp/cloudflared --version
nohup /tmp/cloudflared tunnel --no-autoupdate run --token "$CF_TUNNEL_TOKEN" > /tmp/cf.log 2>&1 &
for i in $(seq 1 40); do
  sleep 3
  CODE=$(curl -s -m 8 -o /dev/null -w "%{http_code}" "https://$HOST/vnc.html")
  echo "try $i -> $CODE"
  case "$CODE" in 200|302) echo "TUNNEL=https://$HOST" > /tmp/tunnel.txt; echo "TUNNEL OK"; break;; esac
done
[ -s /tmp/tunnel.txt ] || { echo "TUNNEL FAILED" > /tmp/tunnel.txt; tail -30 /tmp/cf.log; }
cp /tmp/cf.log /tmp/cf-final.log 2>/dev/null
