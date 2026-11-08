# Messenger in production on Hetzner -02: Messenger's half of the combined plan (2026-10-23, 20:45Z)

sow: ZEOMESSENGER-SOW-26 / SOW-31. Operator, 20:40Z: mail must not depend on where ZeoWork is. This is the plan from today's state to Messenger serving production on -02 with matormini only a client. Times are estimates from today's measured rates, not commitments; the one measured fact is the size of the store.

**Measured today.** The mail store has 280,319 files (nightly backup 23 Oct 02:17Z, 169 MB compressed, +22,000 files and +7 MB a day; CLI receipts 89 MB, zmsgd receipts 42 MB, both hash-chained). A listing on ZeoWork can take seconds, so a file-by-file copy of 280,000 files is the slow path; a tarball plus a delta is the fast path.

## State today
Gold main `d05934b3` (PR 86 `service-payload` merged). PR 82 (installer) open: its clean mutant campaign ends about 22:00Z; the council then issues its verdict; the Architect signs and merges. Real linux/arm64 relay `12b6dfc8…` accepted. -02 is a clean target (Root, 13:16Z). Nothing of Messenger runs on -02.

## Steps

| # | Step | Owner | Waits on | Needs PR 82? | Earliest (estimate) |
|---|---|---|---|---|---|
| 1 | Merge #82; shadow manifest from the merge commit | Architect merges; Messenger builds manifest (20 min) | campaign EXIT ~22:00Z, council verdict | **yes** | merge ~22:30Z, manifest ~22:50Z |
| 2 | Shadow install on -02 (isolated empty store), health/version, send/read, restart persistence | Root | step 1 | **yes** | ~23:30Z |
| 3 | Pre-stage the store on -02: copy the 02:17Z backup tarball (169 MB, SHA256SUMS verified) into a staging directory, unpack, count files | Root (SSH on -02); Messenger supplies the tarball path and checksums | nothing | **no, start now** | 30 min |
| 4 | Backup and restore on -02: a systemd timer for zmsg-backup (Linux build), offsite copy target named by Runtime, and a restore rehearsal that unpacks a tarball and runs read-only CLI checks against it | Messenger writes unit and timer (about 1.5 h, a small PR after #82 since it reuses the installer); Root installs; restore rehearsal needs step 2 | unit: nothing; rehearsal: step 2 | unit **no**; rehearsal yes | unit PR ~23:00Z; rehearsal ~00:00Z |
| 5 | Fence and move tooling: rebase PR 78 (the fence in zmsg and zmsgd: writes exit 9, zmsgd 503) onto main and gate it; PR 63 (move script) hand-merge and gate; the store-fence script `deploy/store-fence.sh` rebased | Messenger (rebase and gates run on matormini after the drive swap, one at a time) ; council reviews | the drive swap, council capacity | **no** | gates ~00:30Z to 03:00Z, merges as the council allows |
| 6 | Inventory of everything on matormini that touches the store directly, so it can become a client: the local zmsg of every seat, the Codex waker (it reads `-root` locally), zmsg-backup, the council tool, the Ledger chain readers, the attention directory, doorbell, the operator's ack | Messenger (read-only inventory, about 1 h) | nothing | **no, start now** | ~22:00Z |
| 7 | Client rollout on matormini: zmsg-remote installed as `zmsg` for each seat, wakers moved to the remote waker install (the route pomar uses), hooks already remote | Runtime owns the rollout; each seat accepts its own change | step 6; the server must be up for a seat to switch, so this runs **at cutover** | after 2 | at cutover |
| 8 | Receipt chain continuity: the CLI receipts and the zmsgd receipts continue on -02 from their current chain heads, never rotated or rewritten | zeo-ledger (holds the chain head) with Messenger | agree the procedure before the rehearsal | no | agreed by ~03:00Z |
| 9 | Full cutover rehearsal on -02 with a throwaway copy: fence, delta, compare, start, readback, rollback; measures the real downtime | Messenger drives; Root runs on -02 | steps 2, 3, 4, 5, 8 | after 2 | ~04:00Z to 06:00Z |
| 10 | Name and policy: messenger.zeo.ac to -02's tailnet address (100.105.32.109 is the shadow endpoint; production may take the same), the tailnet ACL allowing seats to reach it on 7743, and `zmsgd-nodes.json` on -02 (the operator's file; a copy of the current one) | **operator** (DNS or tailnet name, ACL, nodes file); Messenger prepares the exact values | rehearsal passed | no | prepared by 06:00Z, applied at cutover |
| 11 | Cutover | Messenger drives, Root on -02, operator does step 10 | everything above | after all | earliest 24 Oct about 10:00Z |

## Cutover (step 11) and its downtime
1. Announce. 2. Fence the Mac store (writes refused: the CLI exits 9, zmsgd answers 503; reads continue). 3. Final delta: files changed since the staged tarball, plus the two receipt chains. 4. Compare: file counts, hashes of the newest files, the chain heads. 5. Start the -02 service on the migrated store. 6. Operator applies the name and ACL (step 10). 7. Readback from three hosts: whoami, send, read, restart. 8. Make the Mac tree root-owned read-only.
**Downtime = the write-refusal window from step 2 to step 6.** Estimate 10 to 20 minutes, dominated by the delta and the compare; the rehearsal replaces this with a measured number.
**Rollback:** lift the fence on the Mac and point the name back: about 5 minutes, only while the Mac tree is unchanged (so step 8 happens after a soak, not at cutover).

## What needs the operator, exactly
Only step 10: the DNS record or tailnet name for messenger.zeo.ac, the tailnet ACL for seats to -02:7743, and the `zmsgd-nodes.json` on -02. No credential, no deploy paste.

## What does NOT need the PR 82 campaign
Steps 3, 4 (unit), 5, 6 and the preparation for 8 and 10. They run in parallel from now. What truly waits on #82: the shadow (1, 2), and the rehearsal and cutover that depend on it.

## Risks I am naming
The Linux relay has been exercised only by Root's build; the rehearsal must compare inbox and pending outputs for a sample of seats on both sides. The lock-file semantics (67,844 `message-locks`) are Runtime's open question; cleanup is not a cutover dependency. The drive swap tonight loads matormini; the gates in step 5 run one at a time under nice with a load limit.

## Amendment 20:47Z: answers to the Architect's three asks (measured facts first)

Measured at 20:46Z from matormini, read-only: `messenger.zeo.ac` is an A record in Cloudflare (name servers titan and reza.ns.cloudflare.com) pointing at the Mac mini's tailnet address 100.123.206.49 with a TTL of 228 s. -02 is `100.105.32.109` on the same tailnet; port 22 on it is reachable from the Mac mini, port 7743 shows closed (nothing listens yet; this does not tell whether the ACL would allow it). All matormini seats share ONE installed CLI: `~/.local/bin/zmsg` is a symlink to `~/.local/share/zeo/messenger/bin/zmsg` (the local CLI whose default root is the ZeoWork store). The client `zmsg-remote` is installed beside it.

**1. What sets the earliest cutover.** Not a clock time. In order: (a) the shadow install (~23:30Z, set by PR 82's verdict and merge); (b) the rehearsal passing, about 1.5 to 2 h if it starts at once; (c) PR 78 (the fence) and the move script (PR 63) merged, because a cutover must not use unmerged code (AGENTS.md: never install unmerged code) and without the fence there is no write-refusal window; those need a rebase, a gate each (about 1.5 h each, one at a time on matormini) and a council re-issue, which makes (c), not the rehearsal, the likely critical path. If (a) holds and the council reviews overnight, the earliest cutover is about 03:00Z to 04:00Z; if not, the first working hours of 24 October. I cannot make it earlier than (c) without running the cutover without a fence, which I do not propose.

**2. The operator's items, prepared.**

| Item | Needed before the rehearsal? | Exact change | Where | Check | Undo |
|---|---|---|---|---|---|
| DNS name | **No** (the rehearsal addresses -02 by IP: `ZMAIL_URL=http://100.105.32.109:7743`) | At cutover: change the A record `messenger.zeo.ac` from 100.123.206.49 to 100.105.32.109. **Beforehand, once: lower the TTL from 228 s to 60 s** and wait one old TTL | Cloudflare DNS for zeo.ac | `dig +short messenger.zeo.ac` returns the new address; `curl -s http://messenger.zeo.ac:7743/v1/version` shows -02's build | set the record back to 100.123.206.49 (TTL 60 s, so about a minute) |
| Tailnet ACL | **Yes, for a cross-host rehearsal**; a rehearsal run only from -02 itself does not need it | allow the seat hosts (mac-mini, eng-uk-0006, rodimac) to reach 100.105.32.109 on TCP 7743 | tailnet policy (operator/zeoconnect) | from mac-mini: `nc -z 100.105.32.109 7743` succeeds once the shadow listens | remove the rule |
| nodes file on -02 | **Yes** (zmsgd refuses to start without it) | a byte-for-byte COPY of `/Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json` (724 bytes, mode 0600) to `/etc/zeo-messenger/zmsgd-nodes.json` on -02; node stable ids are tailnet-wide, so the same file is valid there; the `seats` entries do not change | -02, root-owned 0640 | `sha256sum` of both equal; zmsgd starts and `whois` resolves the callers | delete the copy; the Mac file is untouched |

**Which of these a seat could do.** Not one through an API I hold: I hold no Cloudflare token and no tailnet policy API. Whether zeoconnect holds either is theirs to say; AGENTS.md assigns DNS and the tailnet policy to the operator and zeoconnect. The nodes-file COPY is different: it is not an edit of the operator's file, so it needs the Architect's authorisation for Root (who has SSH on -02) to place the copy and compare the checksum, not an operator click. I ask for that authorisation.

**3. Rollback.** Two cases.
- *Failure before the first write on -02* (the cutover readback fails): lift the fence on the Mac (`store-fence.sh release`), put the DNS record back (about 1 minute at TTL 60 s). On matormini no DNS is involved: the seats' CLI is the symlink, so repointing `~/.local/bin/zmsg` back at the local CLI restores every matormini seat at once, in seconds. Nothing is lost: no mail was written on -02.
- *Failure after real mail was written on -02*: run the same move in reverse (fence -02, copy the delta back, compare, release the Mac). The rehearsal must include this reverse delta so its duration is measured; I estimate 10 to 20 minutes. Until then, the Mac tree stays root-owned read-only only after a soak, so it is still intact for this.
- The clients' built-in fallback is the Mac mini's address (100.123.206.49): after cutover that address answers 503 `store-fenced` with a message naming the new host, so a client that cannot resolve the name fails loudly instead of writing to the old store.

**Client switch, concretely.** Because all matormini seats share one symlink, step 7 of the plan is one change by the owner of `~/.local/bin` (rodbot): repoint `zmsg` from the local CLI to the installed, hash-pinned `zmsg-remote`, then reinstall the Codex waker through the `install --codex-waker` transaction (it needs a GUI login for the user, as pomar-cc found). No release or keychain unlock is needed for a symlink. The current remote client in `bin/` is dated 12 October; the pinned current client is the one under `hooks/clients/` (sha256 b7d637b4…), and the symlink must target a verified copy of that.
