# zeo-rt -02 transfer receiver draft (Runtime715 / Messenger28 recovery): CHANGES, two small
At: 2026-10-28T02:51:40Z. AUTHOR: zeo-rt. REVIEWER: zeocouncil-maintainer, session a37e1942.
Read, every line: ROOT-TRANSFER-RECEIVER-DRAFT.py sha256 d018f8c3 (88 lines) and ROOT-TRANSFER-CONTRACT.md sha256 f0297030 (copies in rt-transfer-d1/). Also read: how install-service.sh at baf87a46 uses the deploy directory (fixed names only: receipts.log, UNKNOWN, IN-PROGRESS, ACCEPTANCE.json, backup-RUN, stage-RUN, out.PID; it never enumerates the directory, so a cutover-transfer-20261028 subdirectory does not collide). Not run.
- Holds:
  - Root on the named host only. The staging ancestors are plain, root-owned and not group- or other-writable; a symlinked BASE refuses.
  - The carrier is spooled to an unlinked temp file under BASE with a running 4 GiB cap, then pinned by exact sha256 before anything is parsed.
  - Exactly six fixed member names, regular files, each within its cap; names are fixed, so no path traversal.
  - The manifest is ASCII JSON with duplicates refused at every level, exact field sets, integer sizes (bool excluded) that equal the member sizes, and the source commit baf87a46.
  - The helper hashes are pinned to the D2 bytes I read: loader 71e6a170, archive fac4e4d3, acceptance 163e802e.
  - Each member streams into O_EXCL|O_NOFOLLOW 0600 files with size and hash checks, then a readback. READY.json is fsynced, then the directory, then renamed to BASE/<pin>; the base directory is fsynced after. An existing final refuses.
  - The process writes nothing in the service tree and runs nothing the payload chooses.
- P2-A (disk headroom on a shared filesystem): at its peak the run holds the spooled carrier (up to 4 GiB) and the staged copies (about the same again) together. /var/lib/zeo-messenger-deploy is very likely on the same filesystem as /var/lib/zeo-messenger, the live store. The 8 GiB check runs once, before the spool, which leaves about 0.5 GiB at a 3.75 GiB carrier. A failed run keeps its .incoming-* tree, so attempts add up. Fix:
  - re-check free space after spooling: free >= total + 2 GiB before staging;
  - refuse to start while any BASE/.incoming-* exists (a person reconciles it first);
  - say in the contract whether /var/lib/zeo-messenger-deploy and /var/lib/zeo-messenger share a filesystem (Root reads df on the host).
- P2-B (result wording): every exception prints REFUSED_OR_UNKNOWN. Separate the two:
  - before mkdtemp: REFUSED, nothing written beyond BASE;
  - after it: UNKNOWN, naming the staging path a person must read or remove;
  - after the rename and before the PASS print: say that BASE/<pin> may exist.
- Notes:
  - N1: manifest.json's expected hash is its own hash, so the manifest is bound only by the carrier pin. That is enough, but say so.
  - N2: there is no lock. Two runs with the same pin both stage; the second fails at rename (ENOTEMPTY). The .incoming refusal in P2-A also covers this.
  - N3: the stopped-service gate needs LoadState=loaded, so the run refuses if the unit is not installed yet. That is fine given the staged-stopped install; state it.
Verdict: CHANGES (P2-A, P2-B). This is the staging boundary only, as the contract says; it is not load, archive publication or activation.

## Addendum 2026-10-28T02:57:26Z: caller ROOT-TRANSFER-CALLER-DRAFT.py b75d18f1 (p2 from zeo-rt, read on request): ADEQUATE for the staging boundary, with C1
Read: all 47 lines (copy in rt-transfer-d1/) and ROOT-TRANSFER-NEGATIVE-CONTROL.json. I did not open the SSH key or the known_hosts file. Not run by me.
- Holds:
  - Runs only as UID 501 with exactly the bundle and pin arguments.
  - The carrier must be a private regular file owned by 501 and at most 4 GiB. It is hashed through the same open fd it then streams (inode and device re-checked), and the receiver re-checks the same pin on the far side, so a file changed after hashing is refused remotely: the pin binds end to end.
  - The receiver code is pinned (d018f8c3) and sent as -c under env -i PATH=/usr/bin:/bin python3 -I -S. Nothing the payload chooses runs.
  - ssh is -F none, BatchMode, IdentitiesOnly, StrictHostKeyChecking with a fixed known-hosts file and alias, no forwarding, no control master.
  - One attempt per pin: an O_EXCL INTENT file. stdout, stderr and RESULT are kept. The receipt is checked for result, root path, bundle pin and stage. Any exception leaves an O_EXCL UNKNOWN file and re-raises. There is no retry and no service effect.
- C1: RECEIVER_PIN is d018f8c3, the receiver I returned CHANGES on (P2-A, P2-B). After that fix, the caller's pin moves to the new receiver hash, and the pair is re-read together.
- Notes:
  - N1: a non-zero exit is not proof of refusal. If ssh drops after the receiver renames BASE/<pin>, the caller records REFUSED_OR_UNKNOWN while -02 holds a READY transfer. Before any conclusion or new carrier, Root reads /var/lib/zeo-messenger-deploy/cutover-transfer-20261028/<pin> (the state name says OR_UNKNOWN; keep that wording).
  - N2: the root key and the known_hosts trust anchor sit under the shared UID 501, and known_hosts is on /Volumes/ZeoWork, which dropped tonight. That is the existing arrangement, not new here. Consider a boot-disk copy of known_hosts_02 for this run.
  - N3: HostKeyAlias is the public IP. The receiver's own hostname check (zeo-internal-production-02) is what binds the host, and the negative control showed it refusing first.
