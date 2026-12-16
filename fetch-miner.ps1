# Fetch official XMRig for Windows into miner\windows\ - no Python needed. Visible, owner-initiated.
$ErrorActionPreference = "Stop"
if (Test-Path "miner\windows\xmrig.exe") { Write-Host "Miner already present."; exit 0 }
Write-Host "Device: Windows -> slot miner\windows\"
$rel = Invoke-RestMethod "https://api.github.com/repos/xmrig/xmrig/releases/latest" -Headers @{"User-Agent"="portable-crypto-mine"}
$asset = $rel.assets | Where-Object { $_.name -match "windows-x64\.zip$" -and $_.name -notmatch "msvc" } | Select-Object -First 1
if (-not $asset) { Write-Host "No windows-x64 asset in $($rel.tag_name)"; exit 1 }
Write-Host "Downloading official XMRig $($rel.tag_name): $($asset.name)"
Invoke-WebRequest $asset.browser_download_url -OutFile "miner\windows\xmrig.zip"
Write-Host "SHA256: $((Get-FileHash 'miner\windows\xmrig.zip' -Algorithm SHA256).Hash)"
Expand-Archive "miner\windows\xmrig.zip" -DestinationPath "miner\windows\tmp" -Force
Get-ChildItem "miner\windows\tmp" -Recurse -Include xmrig.exe,WinRing0x64.sys | ForEach-Object { Copy-Item $_.FullName "miner\windows\" -Force }
Remove-Item "miner\windows\tmp" -Recurse -Force; Remove-Item "miner\windows\xmrig.zip" -Force
if (Test-Path "miner\windows\xmrig.exe") { Write-Host "Installed: miner\windows\xmrig.exe" } else { Write-Host "Binary not found in archive."; exit 1 }
