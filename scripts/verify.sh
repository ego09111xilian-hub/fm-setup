#!/bin/bash
{
  echo "=== direct ==="
  curl -s -m 15 --noproxy '*' https://ipinfo.io/json 2>&1 || echo direct-fail
  echo
  echo "=== via proxy ==="
  curl -s -m 30 -x http://127.0.0.1:7890 https://ipinfo.io/json 2>&1 || echo proxy-fail
  echo
  echo "=== mihomo errors ==="
  grep -E "dial|error|failed|refuse|timeout" /tmp/mihomo.log | tail -25 2>/dev/null || echo none
  echo
  echo "=== last log ==="
  tail -12 /tmp/mihomo.log 2>/dev/null
} | tee /tmp/egress.txt
