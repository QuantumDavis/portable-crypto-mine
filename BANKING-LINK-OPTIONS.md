# Banking-link options (pick one, owner completes KYC/sign-in)
1. Pool auto-convert to BTC -> BTC address at a US exchange with bank link (e.g. Coinbase/Kraken/Cash App) -> sell -> withdraw to bank. Fewest steps.
2. XMR wallet you control -> exchange that lists XMR for your region -> sell -> bank. More control, more steps; XMR availability varies.
3. Pool payout to wallet, hold crypto, manual sell. No bank link until you choose.
Generated config fields: payout_address, exchange_name, auto_sell (exchange-side setting), bank_last4 (label only, never full account/routing in repo).

## APIs used (legitimate income retrieval path)
- Pool API (read-only, no key): MoneroOcean / SupportXMR public stats API by wallet address — balance, hashrate, payouts. This verifies income; pool auto-pays to your address at threshold.
- XMRig HTTP API (localhost only): live hashrate/health from your own miner.
- Exchange API (your account, your keys, entered by you only): deposit detection, auto-sell, bank withdrawal where the exchange supports it. Keys never in repo/chat; withdrawal-enabled keys are high-risk — prefer exchange-side auto-sell + manual withdrawal.
- No API exists that pulls crypto income directly into a bank account; bank leg is exchange -> ACH/wire after sale + KYC.
