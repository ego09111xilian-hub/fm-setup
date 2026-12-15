#!/bin/bash
set -x
python3 -m pip install --quiet --break-system-packages websockify 2>/dev/null || python3 -m pip install --quiet websockify
mkdir -p /tmp/novnc && curl -fsSL -o /tmp/novnc.tgz https://github.com/novnc/noVNC/archive/refs/heads/master.tar.gz
tar xzf /tmp/novnc.tgz -C /tmp/novnc --strip-components=1
nohup websockify --web /tmp/novnc 6080 127.0.0.1:5900 > /tmp/websockify.log 2>&1 &
sleep 4
curl -s -o /dev/null -w "novnc http %{http_code}\n" http://127.0.0.1:6080/vnc.html || true
tail -5 /tmp/websockify.log
