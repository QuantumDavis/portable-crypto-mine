#!/bin/sh
# macOS / Linux launcher — visible, Ctrl+C to stop. Owner-authorized machines only.
python3 detect-device.py 2>/dev/null || true
OS=$(uname -s); case "$OS" in Darwin) D=macos;; Linux) D=linux;; *) echo "Unsupported: $OS"; exit 1;; esac
[ -x "miner/$D/xmrig" ] || { echo "Place official XMRig binary at miner/$D/xmrig"; exit 1; }
[ -f config.json ] || { echo "Copy config.example.json to config.json, fill payout address"; exit 1; }
exec "miner/$D/xmrig" --config=config.json
