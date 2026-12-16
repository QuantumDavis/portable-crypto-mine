# Portable Crypto Mine (flash-drive build, all formats)
Owner-authorized use only: run ONLY on machines you own or have explicit permission to mine on. Visible console, no silent/autorun mode.
Formats: Windows, macOS, Linux, Android (Termux). One folder on flash drive; launcher picks the right path per OS.
CPU mining (Monero-class, RandomX). Typical laptop/phone CPU earns cents/day before electricity — working pipeline, not income replacement.
## Layout
- config.example.json -> copy to config.json, fill YOUR payout address
- start-mine.bat (Windows) / start-mine.sh (macOS+Linux) / start-mine-termux.sh (Android)
- miner/windows|macos|linux|android/ — official XMRig release per OS (github.com/xmrig/xmrig), checksum-verified, not bundled (AV flags miners)
- BANKING-LINK-OPTIONS.md — payout-to-bank routes
## Income path
miner -> pool auto-payout at threshold -> wallet/exchange (your KYC) -> bank. No direct crypto-to-bank deposit exists.

## Device search (runs at download/first-run)
`python3 detect-device.py` (Windows: `py detect-device.py`) — detects OS/arch/CPU/cores, names the exact installer slot (miner/windows|macos|linux|android), the launcher to use, and whether binary + config are present.
Initialization: unzip, then run setup.bat (Windows) or ./setup.sh (macOS/Linux/Android-Termux) FIRST — device search runs, folders + config.json created, correct installer/launcher named. Every launcher re-runs the device search at start. A .zip cannot execute code during download itself; first-run setup is the earliest legitimate initialization point.
UI: open index.html after unzip (works offline, no server) — device search, config generator, banking-link route, run instructions, pool-API income check. Browsers cannot launch the miner; launcher scripts do that visibly.
