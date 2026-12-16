@echo off
title Portable Crypto Mine - first-run device search
py detect-device.py 2>nul || python detect-device.py 2>nul || echo Python not found - device: Windows, use miner\windows slot + start-mine.bat
if not exist miner\windows mkdir miner\windows
if not exist miner\macos mkdir miner\macos
if not exist miner\linux mkdir miner\linux
if not exist miner\android mkdir miner\android
if not exist config.json copy config.example.json config.json
echo Initialization complete. Next: official XMRig into your slot, payout address into config.json, run start-mine.bat
pause
