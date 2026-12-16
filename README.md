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
