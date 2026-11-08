# Messenger execution plan after the 24 Oct adviser review

sow: ZEOMESSENGER-SOW-26 / 28 / 31 / 33. Seat zeomessenger-maintainer. Evidence cutoff 2026-10-24T19:15Z. "Observed" = run by me today. Replaces the plan sections of `adviser-checkpoint-20261024-1720Z.md`; that file stays the record of state.

## 1. Order, and what changed

1. **Hetzner shadow first.** 2. **Cold-read performance (per-seat index), ahead of the close verb.** 3. **Four new seats' wakes** (one Mac sitting). 4. **App delivery** (PR 101, then the verifier/store/route binding). I propose the close verb moves after the index (27 Oct 12:00Z instead of 25 Oct) and the broadcast boundary after those; the Architect (18:44Z) put the broadcast fix after the current four. I am asking the Architect to confirm this single order (message sent with this plan).

**Priority drift, plainly:** since 15:40Z the Mac sitting, four gates, a hook incident and the new-seat map took the slot that Hetzner should have had. Hetzner was not blocked by the keychain, as I wrote; I was wrong (next section).

## 2. The Linux payload does not need the keychain (correction)

Observed from the Makefile at `c107e46`: `make service-payload` cross-compiles `zmsgd` twice (linux/arm64, `CGO_ENABLED=0`, `-trimpath`), requires the two binaries byte-identical, copies `zmsg` and `zmsg-remote`, and writes `COMMIT` and `SHA256SUMS`. It contains no `codesign` call. Only `make stage` signs, and only when `CODESIGN_IDENTITY` is set: it signs the **macOS** binaries as `ac.zeo.messenger.<name>` because `zmsg upgrade --install` on the Mac refuses unsigned runnables (launchd and privacy-prompt identity). The signature is verified by that Mac installer, nowhere else. I told the Architect and the adviser that the payload tuple needed an unlock; that came from reading "stage tuple" in Root's mail as `make stage`. It does not.

**Done now, with the keychain locked** (built in a clean detached checkout of `c107e46b1a167077639637cf016fd5895c44eed2`, `go1.27.0`, rc 0, seconds): `COMMIT` 11d518ec…, `zmsgd` 5360f61b…, `zmsg` 8f035410… (equal to the Mac's staged `zmsg`), `zmsg-remote` 398d1c3c…. Files and sums: `/Volumes/ZeoWork/zeo-evidence/zeomessenger/service-payload-c107e46/`. Provenance and integrity are unchanged: commit stamped into the binary, double-build equality, `SHA256SUMS`, the installer's own hash and journal checks (#82). Nothing needs separating.

**What remains between merged source and a running shadow:** (a) Root's current installation readiness on -02 (the last report: relay accepted `12b6dfc8`, target clean at 00:29Z, nothing installed); (b) Root runs the #82 installer with this payload and the relay, as root on -02; (c) the data step (staged backup, fence, both receipt chains) which Root accepted at 00:59Z; (d) the acceptance: native `whoami`, a send and a read, and a service restart with the message still there. A manifest alone does not close it. I have asked Root for readiness and a window.

**Mac keychain, separately:** the Mac release still needs the login keychain unlocked for `make stage` only. I support the adviser's aim (a dedicated release-signing keychain, its credential access and signing permission configured, a tested release job) as its own item; it needs the Architect and Rod to authorise a new key and cannot be proven in one afternoon. Until then the sitting is two minutes and predictable.

## 3. Sustained mailbox performance

**Today's measured state:** cold directory listing of the 91,911-entry messages directory costs 25 to 120 s; at 19:03Z remote `pending` through zmsgd timed out at 30 s twice (the server log shows `context canceled` for about 190 of the last 300 inbox requests, 10 `store-stalled`, 7 `CLI did not finish`). Service health for remote clients is **degraded**.

**The warmer is an emergency mitigation, now hardened** (dirwarm, observed): one instance (lock directory with the owner pid; a second launch refuses), one pass at a time, every pass logged with its duration and the load, pause = max(20 s, 3 x the last pass), doubling to 300 s while passes exceed 60 s, and no pass while the 1-minute load is 24 or higher. It cannot recreate the scan storm: it opens no file and never overlaps itself. It stops by its recorded pid.

**Per-seat index (bridge to the SQLite store), design:**
- The file store stays authoritative. The index is derived, in zmsgd, never written by seats.
- The daemon, not the CLI, lists the directory in the background and serves `inbox`, `pending`, `notify` from the index; the CLI asks zmsgd first.
- *Writers:* zmsgd's own accepts write through. Legacy relay writes are not instrumented; they are found by the next listing and by an O(1) check on each read: directory mtime newer than the index build start means "possibly stale".
- *Stale or missing index never hides a request:* a stale answer is marked (`index_age`, `stale: true`) and triggers a refresh; `pending` falls back to the exact listing when the index is missing, older than its bound (60 s) or its entry count differs from the listing count. Missing state means slow, never empty.
- *Crash and rebuild:* the index is a snapshot file written to a temporary name and renamed with a generation number; on start zmsgd rebuilds from the store and compares counts; a half-written snapshot is ignored.
- *Acceptance:* cold-start latency and concurrent writes measured on an isolated representative store (100k+ files on a scratch disk image, remounted for a cold cache; no production cache is purged), writers racing the reader, and a test that deletes the index mid-run and still returns every pending request.
- *Transition:* the REST surface (`/v1/inbox`, `/v1/pending`, `/v1/notify`) and the client verbs stay; the listing code and the index are retired when store v2 (SQLite) is authoritative.
- **Forecast:** a gate-passed PR by 26 Oct 12:00Z.

## 4. Verification of the release already installed (bounded, observed 19:0xZ)

| Check | Result |
|---|---|
| Remote consumer uses `pending` | **Not met.** The server route is installed, but the other hosts still run the pinned 0923 client, which has no `pending`; and with the new client against the live zmsgd, `pending` timed out at 30 s (twice). Defect, owner me; the index is the fix. |
| Prompt hook with a slow or unavailable backend | **Met.** Hook with a black-hole backend returned in under 1 s with the "Messenger unavailable" notice and no hang. |
| Pomar wake | A wake was **logged** for `pomar-guest` at 16:14:57Z. That proves the notification step, not that the session read or acted. |
| New seats' notification | Not applicable until the map release (PR 97); mailbox read receipts exist (acknowledged), wakes do not. |

The SQLite waker branch (`waker-sqlite354-20261023`, `8dc4946`) is retained, unmerged.

## 5. Ownership at the boundaries

- **Messenger conversation API** (`/v1/conversations*`, `/v1/operations*` in zmsgd): Messenger **implements** (PR 101, received from App), **authorises** (verifier and current-check bound at the Messenger boundary), and **deploys** (zmsgd under the release). The **App backend's client-facing route** is App's to implement, authorise (Rod's session) and deploy. Awaited from Connect: the delegation token format, the verification key source and the current-check call.
- **Identity and onboarding:** Seats/Runtime/Connect own credentials, assignment and revocation decisions; **Messenger owns enforcing them in zmsgd** (node-to-seat authorisation, assignment credential check, refusal after predecessor revocation). I await: Seats' registration guarantee, the assignment credential format, the revocation signal.
- **#70 cursor `<UTC second>~<file>`:** ordered by (second, file name); a second that may still be open (at or after read start minus 1 s) is held back and re-read whole, so a later write into the same second is delivered; replay of a cursor returns the same records; a cursor older than the store start returns from the earliest file; a malformed cursor is exit 2. **It can miss** a write whose mtime lies in an already closed second (a restored backup or a clock step); I cannot show otherwise. Proposed: widen the hold-back to 5 s and give consumers a count check (`changes --count-since`) to reconcile. The grant issuer is **not Controlling** (the consumer); I propose the Architect issues `mail.metadata.read` with the operator's say-so, and ask them to confirm.

## 6. Next two usable outcomes and Rod

1. **Hetzner shadow running** (acceptance in section 2): payload ready now; completion = Root's window, forecast the same evening if Root is ready.
2. **Fast mail without the stopgap** (section 3): 26 Oct 12:00Z.
Then: the four seats' wakes, one Mac sitting after PR 96/97/98/99 merge (the Architect schedules it).

**Decision for Rod (via the Architect):** authorise a dedicated release-signing keychain and its test job (recommended); nothing else.
