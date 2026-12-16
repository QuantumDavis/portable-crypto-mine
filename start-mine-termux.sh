#!/data/data/com.termux/files/usr/bin/sh
# Android/Termux launcher — visible, Ctrl+C to stop. Owner-authorized devices only.
python3 detect-device.py 2>/dev/null || true
# Note: phone mining = heat + battery wear, earnings minimal.
[ -x miner/android/xmrig ] || { echo "Place ARM64 XMRig build at miner/android/xmrig"; exit 1; }
[ -f config.json ] || { echo "Copy config.example.json to config.json, fill payout address"; exit 1; }
exec miner/android/xmrig --config=config.json
