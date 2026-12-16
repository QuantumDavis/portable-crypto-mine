#!/usr/bin/env python3
"""Fetch official XMRig release for this device into miner/<slot>/.
Visible, owner-initiated. Source: github.com/xmrig/xmrig releases only."""
import json, platform, os, sys, urllib.request, zipfile, tarfile, io, hashlib
is_termux = "com.termux" in os.environ.get("PREFIX","")
system = platform.system()
slot = "android" if is_termux else {"Windows":"windows","Darwin":"macos","Linux":"linux"}.get(system)
if not slot: print(f"Unsupported OS: {system}"); sys.exit(1)
binary = f"miner/{slot}/xmrig.exe" if slot=="windows" else f"miner/{slot}/xmrig"
if os.path.exists(binary): print(f"Miner already present: {binary}"); sys.exit(0)
print(f"Device: {system} {platform.machine()} -> slot miner/{slot}/")
req = urllib.request.Request("https://api.github.com/repos/xmrig/xmrig/releases/latest", headers={"User-Agent":"portable-crypto-mine"})
rel = json.load(urllib.request.urlopen(req))
tag = rel["tag_name"]; assets = rel["assets"]
want = {"windows":("windows","x64",".zip"),"macos":("macos",None,".tar.gz"),"linux":("linux","x64",".tar.gz"),"android":("android","arm64",".tar.gz")}[slot]
pick = None
for a in assets:
    n = a["name"].lower()
    if want[0] in n and n.endswith(want[2]) and (want[1] is None or want[1] in n) and "msvc" not in n:
        pick = a; break
if not pick: print(f"No matching asset in {tag}: {[a['name'] for a in assets]}"); sys.exit(1)
print(f"Downloading official XMRig {tag}: {pick['name']}")
data = urllib.request.urlopen(urllib.request.Request(pick["browser_download_url"], headers={"User-Agent":"portable-crypto-mine"})).read()
print(f"SHA256: {hashlib.sha256(data).hexdigest()}  (compare with release SHA256SUMS)")
os.makedirs(f"miner/{slot}", exist_ok=True)
names = []
if pick["name"].endswith(".zip"):
    z = zipfile.ZipFile(io.BytesIO(data)); names = z.namelist()
    for n in names:
        if os.path.basename(n) in ("xmrig.exe","WinRing0x64.sys"):
            open(f"miner/{slot}/{os.path.basename(n)}","wb").write(z.read(n))
else:
    t = tarfile.open(fileobj=io.BytesIO(data)); names = t.getnames()
    for m in t.getmembers():
        if os.path.basename(m.name) == "xmrig" and m.isfile():
            open(binary,"wb").write(t.extractfile(m).read()); os.chmod(binary,0o755)
if os.path.exists(binary): print(f"Installed: {binary}")
else: print(f"Binary not found in archive: {names}"); sys.exit(1)
