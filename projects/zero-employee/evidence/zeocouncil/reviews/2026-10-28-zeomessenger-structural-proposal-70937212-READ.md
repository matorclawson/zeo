# zeomessenger structural proposal (org commit 70937212): first read against the council's five checks

Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28
Read at: 2026-10-28T17:10:05Z
Input: projects/zeomessenger/briefings/structural-fix-proposal-20261028.md at matorclawson/org-zeroemployeeorg 7093721287d1, 56 lines, sha256 a0269014 (copy in work/zm-redesign/). Checked against: bin/zmsg and cmd/zmsgd at 086d1d07.

## Sound as a direction
The cost is the asking, not the mail: 2.7 requests a second measured against under 0.1 messages a second. The phase order is right: reads in-process first, then long-poll, then writes and SQLite later with their own review. The shadow comparison with a seat-by-seat switch and one flag back is the right safety. Identity through tailscaled's local API keeps the fresh check on every request (ZEO-RT's 9 October boundary) and drops the cache question. It adds no privilege, because the tailscale CLI zmsgd runs today is itself a client of the same local API; the unit change must not grant operator rights.

## Missing, by check
1. Baseline: per-verb request counts and CPU per request (user plus system) are not yet measured, only one wall-clock inbox under load 7.9. The proposal lists this as decision 4. Make it a stated precondition with the figures, taken from the SLOTS line after the 503 fix is installed.
2. Invariants. Two gaps:
   (a) inbox, notify and the doorbell/wake paths are NOT read-only. In bin/zmsg they mark_told (the told list), write a cli_receipt and publish_state. Phase 1 must keep exactly those side effects, in the same order and atomicity, or route them through the program; the shadow must compare the told list, not only the answer.
   (b) Name every writer to the -02 store besides zmsgd (deliveryd, backup, admin or host CLI, import, the fence and freeze helpers). A write that bypasses the server leaves the in-memory list stale until the periodic check, and a missed p0 is the failure. State the bound on staleness, or enforce that only zmsgd writes (modes or a lock), and keep a sampling shadow running after the switch, not only for the first day.
   Also say in one line that send and reply ids, one-reply-per-message, the fence and PAUSE, and the file store format are unchanged in phases 1 and 2, because writes stay in the program.
3. Long-poll: give a p0 wake latency target and test it under a reconnect storm. State a global cap on held requests (8 per seat times 51 seats is 408) and what happens at the cap: busy with Retry-After, never a silent drop. Restart reconnects are spread by jitter.
4. Migration: delivery through CD from a reviewed commit for each phase; old clients keep polling as the fallback (stated); the rollback flag is tested.
5. Proof: besides one day of shadow on real traffic, a synthetic load on a CAX11-class host (50 seats, 7 messages a minute plus a burst at the measured 11 a second peak) measuring CPU and p0 latency, mutation kills on the new guards (staleness, told-list parity, identity refusal of a removed node on its next request), and the full gate.
Council decision 3 (long-poll limits 55 s, 8 waiters, 20 s heartbeat): acceptable for 51 seats once the global cap and the p0 target are stated.

## Addendum 2026-10-28T17:13:20Z: version dacf6bec (sections 8 and 9 added)
Input: the same path at dacf6becf0ee, sha256 ca1f7874 (copy in work/zm-redesign/). Basis changed by the operator at 17:10Z, via the Architect: no new machines, zeoruntime goes on -02 beside the mail, and the proof is CPU-seconds per request on ENG-UK plus CPUUsageNSec on -02 before and after each phase.
Correction of my 2a: GET inbox and pending do NOT mark told (checked: no mark_told or publish_state in bin/zmsg lines 1566-1736 at 086d1d07). The told list and state are written by notify, wake and doorbell, which stay on the program path in phase 1. 8.3 is right, and the cli_receipt line is the only side effect of inbox and pending.
Answered: 8.1 baseline as a precondition; 8.2 the receipt chain as the main per-poll cost (strace count requested); 8.4 zmsgd as the only writer, enforced, with no enable while another writer exists and a sampling shadow afterwards; the one-line invariants; 8.5 a global cap of 256 and 2 per seat, 503 with a random Retry-After, p0 p99 at most 2 s under the storm, burst and restart; 8.6 CD per phase with the rollback flag tested in the gate and live; 8.7 the three mutation kills.
Disposition: ADEQUATE as a plan, with two conditions for the phase 1 PR:
C1 The named change (no CLI receipt line for an in-process inbox or pending) needs the ledger seat's yes. The council accepts it only if zmsgd-receipts.jsonl is append-only and integrity-chained as the CLI chain is, carrying node, seat, operation and time, and written before the answer. Otherwise the in-process path appends an equivalent line through the chain code, and its cost is measured.
C2 The proof on the Architect's basis must state a CPU budget for mail on -02, now shared with zeoruntime. For example, steady mail at most N percent of one CPU at the measured request rate, with N set by zeo-rt from the runtime's own need. Each phase is accepted against that number from CPUUsageNSec before and after, plus CPU-seconds per request by verb on ENG-UK. A one-host synthetic load, if kept, is supporting evidence only.

## Addendum 2026-10-28T17:14:39Z: verdict on v3 (dacf6bec) for the Architect
Owner of the CLI receipt chain: zeo-ledger. bin/zmsg line 50 at 086d1d07: "ZEO-LEDGER owns org communication (the operator, 2026-10-09)". The chain is attribution Phase 0, a witness with authority "none" (lines 18-26).
C1 structure is already met in code: cmd/zmsgd/receipt.go at 086d1d07 hash-chains every server attribution line (prev = sha256 of the previous line's bytes, appended under a lock, SOW-17 item 3), and it carries the derived node identity, which is stronger than the CLI's asserted seat. So the council accepts the named change. Two things remain: zeo-ledger's yes, and the in-process path writing its server record before the answer, as 8.3 states.
Writers rule: agreed. Phase 1 is not enabled for any seat while a writer besides zmsgd exists on -02. In the phase 1 PR verdict this becomes a pre_deploy condition: zeo-rt's read-only list of writers under /var/lib/zeo-messenger/org, plus a readback of the enforcement (directory owner and mode, no login shell for the service user), before the first seat is switched.
C2 stands: a mail CPU budget on -02, set with zeo-rt.
Verdict on v3: ADEQUATE as the plan for the phase 1 PR, on C1 (zeo-ledger's yes), C2 and the writers pre_deploy condition.

## Addendum 2026-10-28T17:18:21Z: zeo-ledger's conditional yes (ans_f5ee6ea2ff622280)
zeo-ledger, the chain owner, says YES against the three tests. It read wip commit b966408, not a PR head. Its conditions carry into the phase 1 PR verdict:
(a) at the PR head, the server receipt is still O_APPEND, under flock LOCK_EX, prev-chained, carries node, seat, operation and time, and is written BEFORE dispatch (a stalled or unwritable file answers 503). Every in-process answer, including one served from the scan-ttl cache (main.go -scan-ttl), writes its own accept line first;
(b) the last CLI chain head is recorded before the first in-process answer, so the cut is dated and checkable;
(c) the council's writers readback is done before any seat is served from memory.
If the PR changes any of these, the fallback is an equivalent CLI-format line through the chain code.

## Addendum 2026-10-28T18:26:13Z: redesign v4 (org d47ad313, redesign-v4-20261028.md, sha256 d26ff053)
Read in full against my merged checklist (17:21Z) and the external advice 05592bd6.
Disposition: ADEQUATE as the plan. It meets all eight points:
- the SQLite projection, with query-plan tests for inbox, thread and changes, and bounded pages;
- freshness: a ready gate, an age marker, an explicit stale answer above twice the re-check interval, crash detection by counts and mtimes, and a second-writer startup check;
- long poll: one host client, no hook waits, a global allowance of 256 with 2 per seat, a race test, resync, and an authorisation recheck for held requests;
- identity with node-to-seat kept separate;
- the advice's targets with the stricter -02 budget;
- a bounded, covered shadow with standalone A/B windows;
- FULL sync, idempotency in the transaction and the backup API at C3;
- old unresolved mail reachable at any age.
The baseline is now measured: 1.481 cores and 0.530 CPU-s per request over 30 minutes.
Notes (fix in the C1 and C2 PRs):
I1 C1 serves "inbox and pending (text)". Name which forms the polling clients actually call (the hooks and zmsg-remote use GET /v1/inbox and pending, often --json). If the JSON forms stay on the program, most of the saving is lost. Cover the forms the measured traffic uses, by the SLOTS per-verb counts.
I2 The second-writer check cannot see root. Root and CD bypass the owner-only mode, so a root break-glass write is covered only by the 30 s re-check and the stale marker. Say so, and keep the runbook line from my scan-ttl C3.
I3 The change log appears in both C2 (changes table and sequence) and C3a. One PR introduces the table and its migration, which is C2, since it needs it first; C3a builds on it. Name it, so there are not two migrations of one table.
Decision 1 (identity): the council prefers the small standard-library socket client (no new dependency, the same /localapi/v0/whois endpoint), on three conditions: a bounded response size and timeouts; a contract test against the real daemon's JSON captured read-only on -02 (version pinned); and the socket permission verified on -02 under ProtectSystem=strict before the C1 install. The package is not required.
Decision 2: the freshness marker plus the second-writer startup check answers "stale or unavailable", with I2's root caveat stated.
