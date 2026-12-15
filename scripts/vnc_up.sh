#!/bin/bash
set -x
ARD=/System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart
sudo $ARD -activate -configure -access -on -restart -agent -privs -all || true
sudo $ARD -configure -clientopts -setvnclegacy -vnclegacy yes -setvncpw -vncpw freelink26 || true
sudo $ARD -configure -allowAccessFor -specifiedUsers || true
sudo $ARD -configure -users runner -access -on -privs -all || true
sudo launchctl load -w /System/Library/LaunchDaemons/com.apple.ARDAgent.plist 2>/dev/null || true
sleep 3
sudo lsof -nP -iTCP:5900 -sTCP:LISTEN | head -5 || echo "5900 not listening"
