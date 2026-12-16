@echo off
title Portable Crypto Mine - owner-authorized only
echo Device: Windows - slot miner\windows - launcher start-mine.bat
echo Mining runs visibly in this window. Close window or Ctrl+C to stop.
echo Only run on machines you own or have permission for.
if not exist miner\windows\xmrig.exe (echo Miner missing - fetching official XMRig... & powershell -ExecutionPolicy Bypass -File fetch-miner.ps1)
if not exist config.json (copy config.example.json config.json & echo config.json created - fill your payout address, then run again. & pause & exit /b 1)
miner\windows\xmrig.exe --config=config.json
pause
