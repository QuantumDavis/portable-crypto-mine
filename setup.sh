#!/bin/sh
# First-run initialization: device search + folders + config. Visible, owner-authorized only.
python3 detect-device.py 2>/dev/null || echo "Python3 not found - use miner/$(uname -s | tr '[:upper:]' '[:lower:]') slot"
mkdir -p miner/windows miner/macos miner/linux miner/android
[ -f config.json ] || cp config.example.json config.json
echo "Initialization complete. Next: official XMRig into your slot, payout address into config.json, run ./start-mine.sh"
