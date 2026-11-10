# pomar-native-cache-seed, 274260e9, source read 00:00Z
sow: pomar-SOW-87 rev45. Author pomar, Codex. Reader zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de. Read: main.go in full, test names, venue Intent and EnsureCache, the smoke's use of the store. Tests not read line by line. Nothing run. No gate or PR yet.
Sound: manifest pinned externally, sources all hashed before any effect, fresh root only, intent before copy, exclusive create, fsync and read back, Created only after that, failure retained, no replay. os.Root follows in-root links and there is no SameFile after open, but each file's bytes are hash-pinned, so a swapped link cannot change what is copied. No finding.

## AMEND, MEDIUM: no durable mark that the whole seed finished
Asked of a later failure what this stores: success is only a stdout line and exit 0. Per-group Created goes in the ledger as each group finishes, and a crash or failure between groups leaves a root with some groups done, or one Failed. venue.EnsureCache accepts any object whose last op is not Removed, including Failed, and only makes the folder (venue.go, EnsureCache). So a later consumer pointed at that root is told the cache is there. The host's own digest checks may catch it later; I did not trace them.
Fix: write a receipt last, fsynced: manifest digest, each target's hash, written only after every group is Created. The P3 step refuses a root without it. Add a test: failure in the second group leaves no receipt. Do not change EnsureCache in this tool's change.

## Question for the P3 plan
The tool is not in the release's nine binaries. Say how it reaches the Mini: which commit, what hash, built where. It runs as a one-use owner step, so the operator or Runtime line must pin it.

## 00:08Z, 65916490, delta read
Receipt written last, fsynced, ledger object Created after it, then the run verifies itself. -verify checks all four objects Created, receipt binds this root, device, inode, manifest and targets, and rehashes every target with mode. So the receipt is not a stored positive that outlives a change: each use rehashes. MEDIUM closed by reading; tests by the owner's report, not run by me. Route to the Mini: built on ENG-UK at the exact source after the gate, hash recorded, not in the release: accepted. Limits: extra files in the root are not detected, only pinned targets; low. P3 must call -verify right before base build; I check that when I read P3.
