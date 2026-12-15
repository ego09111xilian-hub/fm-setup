#!/bin/bash
set -x
# cloudflared 走 quic 容易被机场代理干扰，强制 http2
export NO_PROXY="*"
export HTTPS_PROXY=""
export HTTP_PROXY=""
export ALL_PROXY=""
curl -fsSL -o /tmp/cloudflared.tgz https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-arm64.tgz
tar xzf /tmp/cloudflared.tgz -C /tmp && chmod +x /tmp/cloudflared
/tmp/cloudflared --version
nohup /tmp/cloudflared tunnel --url http://127.0.0.1:6080 --no-autoupdate --protocol http2 > /tmp/cf.log 2>&1 &
CFPID=$!
echo "cloudflared pid=$CFPID"
URL=""
for i in $(seq 1 40); do
  sleep 3
  URL=$(grep -aoE 'https://[a-z0-9-]+\.trycloudflare\.com' /tmp/cf.log | head -1)
  if [ -n "$URL" ]; then
    # 验证真的可解析
    sleep 5
    HOST=$(echo "$URL" | sed 's|https://||')
    if curl -s -m 10 -o /dev/null -w "%{http_code}" "$URL/vnc.html" | grep -qE '200|302'; then
      echo "TUNNEL OK=$URL"
      echo "TUNNEL=$URL" > /tmp/tunnel.txt
      break
    else
      echo "url appeared but not reachable yet ($i)"
    fi
  fi
done
if [ -z "$(cat /tmp/tunnel.txt 2>/dev/null)" ]; then
  echo "TUNNEL FAILED" > /tmp/tunnel.txt
  echo "no working tunnel; last log:"
  tail -30 /tmp/cf.log
fi
cp /tmp/cf.log /tmp/cf-final.log 2>/dev/null
