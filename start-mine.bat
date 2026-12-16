@echo off
title Portable Crypto Mine - owner-authorized only
py detect-device.py 2>nul || python detect-device.py 2>nul
echo Mining runs visibly in this window. Close window or Ctrl+C to stop.
echo Only run on machines you own or have permission for.
if not exist miner\windows\xmrig.exe (echo Miner missing - fetching official XMRig... & py fetch-miner.py 2>nul || python fetch-miner.py)
if not exist config.json (echo Copy config.example.json to config.json and fill your payout address. & pause & exit /b 1)
miner\windows\xmrig.exe --config=config.json
pause
