# The ZEOconnect deploy mechanism, as it is, and what a safe CD template needs (v2)

sow: zeoconnect-ops SOW-10 (section 12), for ZEO-RT-SOW-707 and zeo-rt's runtime deploy SOW. Created 2026-10-17 · Status: FINDING.
Supersedes `cd-packet.md` (684a1111…), which stays filed. Council review of v1: `zc-zcops-cd-packet-684a-v1` (central claim accurate; four overstatements; unsafe as a template). v2 corrects the overstatements and states the required changes. Source: rodriveracom/zeoconnect at d328a608. No address, key or secret in this file.

## 0. What is true today

ZEOconnect does **not** deploy itself on merge. There is no `.github/` workflow and no CI deploy key at d328a608 or at upstream main 31499d35; no zeoconnect launchd job is loaded; the local half of a pull-based consumer exists under `~/.local/share/zeoconnect-consumer/{feed,installed,state,mirror.git,logs}`. Every production change so far was a hand-run, council-reviewed script the operator typed.

## 1. What the design does (the shape worth keeping)

Pull model: a builder puts a four-file release (wheel, `requirements.txt` with `--hash` pins, `SHA256SUMS`, `release.json`) in a feed; a consumer deploys at most one newer release under one host lock, reads it back through the public origin, and rolls back on failure. Host side: a fixed-verb actuator with regex-confined arguments (directory and file names confined under `/srv/zeoconnect/releases`, no shell), a release directory with an atomic `current` symlink switch, one lock, intent/receipt/hold reconciliation, unit hardening (a separate unit user, `ProtectSystem=strict`).

## 2. Corrections to v1 (the council's four overstatements)

1. A hold is **not** cleared "by a person with evidence": any process of the runner's user can clear one, because `clear` accepts any non-empty string.
2. "Never a shell" is formally true but **the install step runs release code as root** (venv build, `pip install`, an import check).
3. The shipped launchd plist targets the **public** address, not the tailnet.
4. The generation fence is a **withdrawal counter**, not authentication: it is a public number in the plist, the host file (0644) and the consumer state.

## 3. Why it is NOT a safe template as built (council P1/P2)

- **Every runner input belongs to the shared user (UID 501, every seat on matormini):** the SSH key and `known_hosts` file, the feed, state (generation, receipts, sequence floor, holds), the mirror, the installed venv, the launchd plists. Any seat can drop a feed entry, rewrite state, or use the key.
- **The fixed verbs do not bound the effect:** the key logs in as root; `prepare`, `receive`, `install`, `switch` with the generation give root code execution and can put arbitrary code live.
- **"Hash-pinned" is not end to end:** the builder and the consumer (same user) write and read `SHA256SUMS` and `release.json`; the statement digest is derived from the file read; the actuator checks only the `SHA256SUMS` that came in the same upload. Real value: the dependency `--hash` pins from the reviewed lock (the build backend is unpinned).
- **The header readback proves the switch and restart landed, not the bytes served:** the header comes from the consumer-written `release.json`.
- **Rollback binds only the honest consumer:** versions come from caller-written `release.json`; the recorded predecessor can be removed; there is no host-side sequence floor.
- **Hold clearance unlocks migrations** (`--applied-migrations-sha256` is a free string); the host keeps no append-only log.
- **SSH and network are incomplete:** `authorized_keys` has `command=` and no-forwarding but no `restrict`, no `from=`; the tailnet policy grants tcp:22 only to the admin group (no runner tag).

## 4. EXISTING EXPOSURE (urgent, for the Architect)

The consumer's identity is the same key that `scripts/hetzner_verify.py` uses to run arbitrary root commands on the production ZEOconnect VPS, and the ssh-gate was **never installed**. So today any process of the shared user can very likely get a root shell on production (inferred from code; the server's `authorized_keys` has not been read). It is the key of `zc-zeoconnect-admin-key-exposure-urgent`. Owner action only: restrict or replace that key on the host (forced command and `from=`), and move its private half out of the shared user's reach.

## 5. Required for the messenger and runtime CD packets (council R1 to R8)

- **R1 The server is the trust anchor:** the actuator runs `ssh-keygen -Y verify` against a root-owned `allowed_signers` (fixed namespace `<svc>-release`) over a signed statement binding service, repository, commit, version, sequence and every artifact's sha256; checks the artifacts against it before install; writes `release.json` FROM the verified statement; keeps a root-owned sequence floor (refuse sequence <= floor, except the recorded predecessor on rollback).
- **R2 The release key is held only by CI** (the gold-main workflow or Pomar), never readable by the shared user; a builder on matormini signs as its own service user, separate from the deployer.
- **R3 A per-service deploy user, not root:** `authorized_keys` with `restrict,command="/usr/local/libexec/<svc>/ssh-gate",from="<runner tailnet address>"`; the deploy user owns `/srv/<svc>/releases`; the unit runs as a different user that cannot write them; venv build and import check as the deploy user, never root; `sudo` for exactly one `systemctl restart <svc>.service` line.
- **R4 Fence and rollback:** `remove` refuses the recorded predecessor; no environment overrides in the installed actuator; document that a fence bump during a failing deploy leaves the failed release live under a hold.
- **R5 Records:** a host-side append-only (or hash-chained) root-owned deploy log of verify, switch and rollback; hold clearance and applied-migrations digests need an Architect-SIGNED record, not a free string.
- **R6 Network:** tag the runner node with only tcp:22 to the tagged deploy hosts; public SSH closed; the destination is the tailnet name.
- **R7 Readback:** keep the release header and add the verified statement's sha256 to it; state the chain (host-verified signature, digests checked before the switch, release directory unwritable by the unit). The header alone is not byte proof.
- **R8 Stateful cutover:** export and import with count-and-hash, no double delivery (not covered by any zeoconnect mechanism).
- **The runner is NOT the shared user:** a dedicated macOS service user (per service or one deployer) running a LaunchDaemon in `/Library/LaunchDaemons` (root:wheel 0644) with `UserName`; key, state, feed, mirror and tool owned by that user (0700/0600) in a home the shared user cannot traverse; the node tagged for tcp:22 only. A separate `tag:ci` node is not required if R1 and R2 hold: with server-side verification a compromised runner can withhold a release but cannot deploy one. Without R1 and R2, no runner placement is safe.

## 6. Copy and do not copy

Copy: the release-directory layout, the atomic switch, one host lock, the fixed-verb shape with confined arguments, intent/receipt/hold reconciliation, the public-origin readback with no-cache checks, the unit hardening, the fence as a withdrawal mechanism. Do not copy: the runner placement, the hash-pin trust model, root login, root install, hold-clear-by-string.

## 7. Proven versus not

Proven in the repo's tests: release parsing, the state machine, hold and rollback intents, the actuator verbs and the gate. Not proven anywhere in production: any merge deploying itself; the host half was never installed. Interim builder expires 2026-10-27T00:00Z; host python 3.14 is required.
