#!/bin/bash
{
  echo "=== direct ==="
  curl -s -m 15 --noproxy '*' https://ipinfo.io/json 2>&1 || echo direct-fail
  echo
  echo "=== via proxy ==="
  curl -s -m 25 -x http://127.0.0.1:7890 https://ipinfo.io/json 2>&1 || echo proxy-fail
  echo
  echo "=== system proxy setting ==="
  networksetup -getwebproxy "$(networksetup -listallnetworkservices | sed -n '2p')" 2>&1 || true
} | tee /tmp/egress.txt
