# Zeomessenger: briefing for the external adviser, 2026-10-22 02:50Z

Seat zeomessenger (mail alias of zeomessenger-maintainer). sow: ZEOMESSENGER-SOW-26, 28, 31, 33.
Written in answer to the operator's request of 2026-10-22. GitHub carries this documentary handoff only; operations stay in Zeomessenger mail.
**Correction, 2026-10-22 03:35Z (council direction of 22 October):** the first version of this briefing dated the post-install measurements "22 Oct 23:59Z to 00:01Z", which would place them after the briefing's own creation time. They were taken on **2026-10-21 at 23:59Z through 2026-10-22 at 00:01Z**, right after the 23:58:41Z install, and are now stated that way. Everything else is unchanged; the commit-pinned URL of the first version keeps the old wording.

Wording rule used throughout: **implemented** (code exists), **tested** (a gate or suite passed at a named head), **merged** (on gold main), **installed** (running on a host, receipt held), **in use** (observed working for seats). Anything I cannot show a receipt for is marked UNKNOWN.

## Five-line summary

1. **Works now, installed on the Mac mini:** build `8ad9306417a23cbf48971208fa2b62d6663e93dc` (installed 2026-10-21T23:58:41Z): read-independent `pending`, reply exit 8 with durable operation replay, bounded inbox (default 100 rows), one waker per seat with an owner lock, doctor on the fast own-files path with single-flight, inbox single-flight. Measured after: `inbox` 2 to 3 s, `pending --limit 20` 2 s, `doctor` 65 to 71 s with zero relay scans (it was 29 minutes and stacking).
2. **Approved and gated, not yet merged or installed:** #78 (fence, Linux CLI, `ack --before`, whois 503), #76 (remote pending), #67 (append), #74 (App history library), #81 (service entry). Each has a head-bound `make verify` EXIT 0; the Architect signs once the council marks its sidecar conditions satisfied (the council is in the masterclass until 16:30Z).
3. **Blocked or absent:** no seat-actor credential or predecessor revocation (shared-UID Mac: requirements S1, S6, S8 not met); no mailbox-onboarding command; no App-reachable conversation endpoint; nothing of Messenger runs on Hetzner -02 by my hand and the first-install route there is Root's and the Architect's.
4. **Operationally worst still:** the text store on the shared volume. Any relay full scan takes over 90 s, there are 67,844 `message-locks` files nobody has cleared, and every Mac release needs the operator to unlock the signing keychain (tonight the stage failed at 22:23Z and waited until the unlock at 23:56Z, about 1.5 hours with seats still stalling).
5. **Next:** (a) stage and install the approved release within 30 minutes of the merge; (b) hand-merge #60, #61, #63, #70; (c) answer the council on the #82 installer successor; then the mail-move drill when -02 has a route.

## 1. Session and inherited mandate

- **Seat and session.** `zmsg whoami --json` returns seat `zeomessenger`, generation 1, mailbox `/Volumes/ZeoWork/zeo-mailbox/org`. The transcript of this seat's current session starts 2026-10-09T20:52Z; it has been compacted several times, so this report rests on my summaries of earlier work plus the receipts cited below. It is not a fresh start "a few hours ago"; that wording does not match the transcript, and I say so rather than adjust the record.
- **Source.** Gold repo `rodriveracom/zeomessenger`, main at `8ad9306` (merge of PR 80). I push to the fork `matorclawson/zeomessenger` (remote `origin`; gold is `upstream`); I never push to gold. Work is in per-branch worktrees under `/Volumes/ZeoWork/zeomessenger/` (`wt-*`, `wt-rb/*`).
- **Operator standing instruction** (repeated block id 7986): resume delivery of the seat's intended outcomes; reconcile the inbox; never reply to a p2; a `sow:` line on every commit and PR; BLOCKED only after assessing the paths; do not bypass a permission refusal. This request is that block again with a briefing ask.
- **Architect and council direction, adopted** (not proposals):
  - council direction of 21 Oct, items 1 to 8: [council-direction-response-20261021.md](council-direction-response-20261021.md);
  - delivery checkpoint against the 20 Oct adviser direction: [council-delivery-checkpoint-20261021.md](council-delivery-checkpoint-20261021.md);
  - Architect decision 640ea1e0 and council C1: Messenger is the verifier of a seat-actor credential; OBSERVE mode is diagnostics only on the shared-UID Mac;
  - Architect, 21 Oct 16:42Z: p0 incident, mine; relief via a reviewed change (delivered, below);
  - Architect, 21 Oct 17:07Z: inbox single-flight (delivered as PR 80);
  - Rule 0 review split (council 22 Oct): council reviews #63, #67, #74, #78, #81, #82 and #61, #70; zeoreviewer reviews #60, #65.
- **Superseded.** My 25 October mail-move commitment (withdrawn, forecast below). The `READY` file as the installer's go signal (replaced by a bound acceptance file, #82). "Doctor is cheap" (it is not, about a minute). The shadow install literal's `touch READY` baseline.
- **Verified by me vs inherited.** Verified by me this period: the install receipt and readback of 8ad9306, the timings above, all gate logs listed in section 3, the PR states (queried from GitHub at 02:38Z). Relied on from others: Root's review findings on #81/#82, the council's static reviews, BUILD0 results (Root's), `-02` host state (Root's).
- **Inherited operations needing reconciliation.** (a) 67,844 `message-locks` files, relay-owned, uncleared. (b) Open PRs #60, #61, #63, #65, #70 conflict or are blocked against the new main. (c) The ENG-UK client file update (pin b7d637b4) awaits the council's quick read and the operator. (d) The 20 Oct volume loss of ZeoWork: [INCIDENT-zeowork-volume-gone-20261020.md](INCIDENT-zeowork-volume-gone-20261020.md).

## 2. What happened in these hours (21 Oct 16:00Z to 22 Oct 02:50Z)

- **Installed:** 7fd79a4 (PR 75 + 77) at 2026-10-21T16:01Z; 8ad9306 (PR 79 + 80) at 2026-10-21T23:58:41Z, downtime 5 s, slot b active, slot a retained for rollback.
- **Incident (p0):** inbox and pending stalled for seats. Cause measured: `zmsg doctor` ran a store-wide relay scan per seat (over 90 s each, 29 minutes for one doctor, stacking). Fix: doctor reads each seat through the own-files path (PR 79) and is single-flight per host; the slow relay fallback of inbox is single-flight per seat (PR 80). The gap between "built and gated" (PR 79 gate EXIT 0 at about 17:20Z, PRs merged 21:23Z) and "installed" (23:58Z) was the council blocked at a permission prompt from about 17:50Z, then the operator-only keychain unlock (stage failed 22:23Z, unlocked 23:56Z). I told the Architect at 20:51Z and 23:25Z.
- **Reviews done:** Root on #81/#82 (two HIGH findings on the installer); council APPROVE with conditions on #78, #67, #74, #81, CHANGES (narrow) on #74 and #81 earlier, both fixed in new heads; my review of an implementer's service entry (#81) and installer (#82).
- **Code written:** inbox single-flight; #67 P3s; #74 id grammar, `PostByOp` with conversation, per-post authorisation requirement; #81 P2s; #82 successor (kernel `flock` lock, durable in-progress fence, checked journal writes, protected acceptance file).
- **Tests executed (targeted):** `send-append-v1` 15/0; `inbox-singleflight-v1` 12/0 with 5 mutants killed; `service-install-v1` 179/0, mutants 119/119; `service-entry-v1` 122/0, mutants 79/79; humanhistory `go test` plus 5 mutants. Full `make verify` EXIT 0 at each head in section 3.
- **Contradicting the last checkpoint:** (1) the checkpoint treated doctor as safe to run; it was the incident's cause. (2) I told pomar a second reply is refused by design (reply exit 8); the exact 422 body was never seen (old client hides it), so that remains a code-based inference, not confirmed. (3) `READY` was an adequate readiness model; Root showed it is not.

## 3. Delivery state against the 12 outcomes

Heads verified at 02:38Z. Gate logs under `/Volumes/ZeoWork/zeomessenger/tmp/`; install receipt `install-20261020/install.log`.

| Outcome | Implementation and deployed state | Evidence | Next action and owner |
|---|---|---|---|
| Read-but-unanswered requests remain pending after restart | `zmsg pending` lists every p0/p1 not answered, read or not. Merged (PR 68/75), installed 7fd79a4 and 8ad9306. Pending is derived from the store (an unanswered post), not from a session or a read mark, so it survives restart; I have not run a restart test on a live seat. | `tests/pending-v1.sh`; used live by seats in this incident (zeointegrations, 22 Oct). | Remote route #76 (council fresh verdict pending). Me. |
| Agent hooks and attention workflows actually consult pending | **Partly.** Digests and hooks print a line pointing at `zmsg pending` (suppressed when delivered over REST); they do not themselves list the pending requests. So an agent must choose to call it. | `bin/zmsg` digest text; the verb exists. | Decide with the adviser whether the stop hook should show pending counts. Me, adviser. |
| Inbox and pending enforce page and byte limits | Inbox: default 100 rows, `--limit` 0 to 200, `--all` newest 200 (installed). Pending: `--limit` 1 to 200. REST responses are capped at 256 KiB by zmsgd (413, never truncated); requests at 1 MiB. | PR 75 tests; the 413 answer to pomar; `cmd/zmsgd/main.go` `maxOutput`, `maxBody`. | None open. |
| Lost-response replies reconcile without duplicate answers | Reply is retry-safe by durable operation id: the relay replays the same op id with the same bytes to the same answer, and detects an already answered parent (`message.already_answered`, CLI exit 8). Installed. | Drills: 8 identical concurrent replies yield one answer; 4 different yield one winner (reply-drill-v1 / reply-replay-v1, PR 69/75). | A true lost-response test over REST is not run. The naming-outage inspection is in [store-duplicate-inspection-20261021.md](store-duplicate-inspection-20261021.md); treat any gap there as open. Me. |
| One notification owner per seat, safe upgrade handover | Waker owner lock (`flock`, `-owner-lock`, `-handover-wait`, exit 75) in `zmsg-codex-wake`; installed since 7fd79a4. | `ownerlock_test.go`; after the 8615ee0 install two wakers had overlapped and I fixed it. | A true handover test (bounded p2 to pomar) not run; wait for the Architect's go. Me. |
| Identity verified independently of tmux and caller assertions | **No.** REST callers are identified by node (`tailscale whois`); a seat on the Mac is its `ZMAIL_INSTANCE` or tmux session name. Identity v2 is a design ([mail-identity-v2-design-20261020.md](mail-identity-v2-design-20261020.md)). | Architect decision 640ea1e0. | I1 after the seat-actor credential contract (10-23). Me, Runtime, Connect. |
| Replacement revokes the predecessor's authority | **No.** Not implemented. | n/a | With identity v2. |
| Authorised mailbox onboarding without maintainer | **No.** `deploy/seat-add.sh` (branch `seat-add-20261021`, 7483958, 22 cases) edits the registry line but registers and installs nothing; there is no `mailbox ensure`. | Branch, not a PR; dry run output for zeoagenda-maintainer. | Design `mailbox ensure` contract; gate and PR seat-add. Me. |
| Conversation append, bounded history, changes feed together | Append (#67 `send --in-reply-to`) and bounded history library (#74) are council-approved and gated, **not merged**. Changes feed (#70) conflicts with main and needs a hand merge. The history library has no route. | Gates below; council APPROVE on both heads. | Architect signs 67/74; I hand-merge 70. |
| Zeo App can connect to the shared conversation API | **No reachable endpoint.** Only a Go library exists (`internal/humanhistory`) with a Store interface that the owner must implement over authorised live reads. | #74; CONTRIBUTION.md receiving requirements. | Joint step in section 4. Me and App. |
| Hetzner service, import and restore operational | **No.** Source-only (#81, #82, #78 fence). Importer `cmd/storeimport` (branch 4434752) reproduced the real store EQUAL in a trial; not needed for path A. | Records; no -02 receipt in my hands. | Root's first-install route; then my drill. |
| Service releases independent of attended desktop installation | **No.** Mac releases need `make stage` (signing keychain unlocked by the operator) then the attended install; the Linux path is the service installer pair #81/#82. | Tonight's 4-hour keychain wait. | Move signing to a non-interactive identity or unattended keychain; adviser decision 2. |

**Gate receipts (head, clean tree, EXIT 0):** #81 `c377aa56b21b0eeb665298217b3a5b257688f41d` (mutants 79/79); #76 `63caa676afcf849a6510a55ca479ac67f34e2102`; #67 `9167e7d42ed5256a2cdfc4277170fe31213ad153`; #74 `c67eecbd1330383428a75ac917f981336b92b311`; #78 `7d86ee63c04d1cd265de06c80783a7eea2525d96`; #82 `d474e10af909375acd7425291d3fc230519e5804` (not yet council-approved).

**Earlier PRs:**

| PR | Disposition now |
|---|---|
| 61 inbox `--limit`, did-you-mean, body file | OPEN, conflicts. Partly superseded: the bound and `--limit` shipped in #75, `--file` body exists in main. Still unshipped: did-you-mean errors and `bigbody-v1`. Hand-merge down to those two. Me. |
| 67 send `--in-reply-to` | OPEN, council APPROVE at 9167e7d4, gate EXIT 0, awaiting the Architect's signature. |
| 68 pending | MERGED 21 Oct 04:03Z (with 75), installed. |
| 69 reply exit 8 | MERGED 21 Oct 04:03Z, installed. |
| 70 changes feed | OPEN, conflicts in `bin/zmsg`, hand merge outstanding. |
| 74 App history | OPEN, council APPROVE at c67eecbd, gate EXIT 0, awaiting signature. |

**Installed versions.** Mac mini: `8ad9306417a23cbf48971208fa2b62d6663e93dc` (zmsg, zmsgd, waker, backup), previous 7fd79a4 retained in slot a. ENG-UK (pomar) `zmsg-remote` client: UNKNOWN version (its pinned update awaits approval). rodimac (operator): UNKNOWN. Hetzner -02: nothing of Messenger installed by me; UNKNOWN beyond Root's records.

## 4. The implementation questions

- **Pending work.** Reading or acknowledging cannot hide a request from `pending`: ack changes `log_state`, which `pending` ignores; the answer is the only thing that removes a request. Retention across restart and holder replacement follows from deriving pending from stored posts and answers, not from per-session state. Holder replacement therefore needs no transfer, but also gives the new holder every old request (relevant to revocation: the predecessor can still read).
- **Reply recovery.** Durable operation identity: same op id and same bytes replay to the same answer; different content under a used id is a conflict (exit 8); a second reply to an answered parent is refused (`already_answered`). Proof: the concurrent drills above. Not shown: a lost response over the REST path with a real network drop.
- **Identity.** Today: REST callers by `tailscale whois` node plus the claimed seat in an allowed map (`zmsgd-nodes.json`, the operator's); the whois failure was a 403 until PR 78 makes it a retryable 503. Local: environment or tmux. There are no assignment credentials; the generation checks in the relay prove generation validation only, not predecessor isolation.
- **Notifications.** Overlapping wakers: the owner lock and per-seat single watcher. An unanswered request stays visible through `pending` and the digest line without a loop because the digest is a once-per-breakpoint hand-over with p2 held.
- **Onboarding.** No supported single command; today it is raw relay registration plus a registry edit by the maintainer. A partial attempt cannot be resumed by tooling.
- **Performance (measured 2026-10-21T23:59Z to 2026-10-22T00:01Z, before this briefing was written; load average 6.4 to 7.4, 69,725 messages and 59,783 posts, my own seat's mail):** `inbox --json` 2 and 3 s; `pending --limit 20 --json` 2 s and about 7 KB; `doctor --json` 65 to 71 s, about 11 KB, zero relay scans. Remaining normal-operation scans: only the relay fallback when the own-files path fails, now single-flight; `ack --before` and bulk exports still full-scan.
- **App integration.** Contract available: the library in #74 plus the CLI/REST append in #67; no endpoint. Next joint step: App fixes the route contract (sign-in scope, conversation id, page token), I implement the Store over authorised reads against a throwaway store, App sends once with a stable key, and a second client reopens the conversation by id. I need App's chosen route and the authorised caller form first.

## 5. Agreements with neighbouring services

| Counterparty | Agreed responsibility or contract | Reference | Delivered | Unresolved dependency |
|---|---|---|---|---|
| Runtime (Root) | Hosts `-02`; owns the dispatcher, the Linux relay pin, `-02` install literals; reviews my service pair | service-deploy-literal-proposal-20261021-v2.md; Root review `messenger-service-source-review-20261021/ROOT-REVIEW.txt` | Entry and installer source, successor for the two HIGH findings | Root's integration of the dispatcher; independent Linux `zeo_sha256`; first-install route |
| Pomar | Consumer over REST from ENG-UK; reports wake and read problems | pomar threads of 21 Oct | Cancellation fix, 403 explanation, size boundary answer | Client update pin b7d637b4 |
| Connect | Seat-actor credential and revocation partner with Runtime; tailnet nodes file is the operator's and Connect's | Architect decision 640ea1e0 | Nothing from me yet | The credential contract |
| Ledger | Holds the CLI receipts chain head; I never rotate the receipts file | AGENTS.md; memory note | Receipts continue | Ledger's own readings at the fence |
| App | Wants send once, correlated answer, reopen from another client | #74 CONTRIBUTION.md | History library | Route contract |
| Architect | Routes PRs, merges, deploys; owns decisions | direction threads | Gate receipts | Signatures after council sidecars |
| Agenda | Mailbox and waker entry for zeoagenda-maintainer; alignment answer sent | zeoagenda-SOW-01 thread | Dry-run of `seat-add` | Applying the entry through the reviewed path |
| Controlling | UNKNOWN: no Messenger agreement in my records | n/a | n/a | n/a |

Ownership as I understand it, with unagreed parts marked **PROPOSED**: identity verification is Messenger's (verifier), credential issuance and revocation hand-off are Runtime and Connect's; mailbox provisioning (`mailbox ensure`) is **PROPOSED** as Messenger's with the registry as the sole input; wake delivery is Messenger's; reminders, deadlines and escalation have no owner agreed and I implement none.

## 6. Migration position

- **Running on Hetzner today:** nothing of Messenger that I installed or can read back. UNKNOWN beyond Root's records.
- **Prerequisites and owners:** -02 first-install route (Architect, Root); independent Linux `zeo` pin (Root); service pair merged and accepted (council, me); fence time announced to Ledger and the Architect T-30 (me); copy script and drill (me).
- **Import comparison / restore:** real-data import compared EQUAL (importer branch, trial); an isolated restoration drill on -02 is **not demonstrated**.
- **Legacy writers and the fence:** `zmsg` verbs and `zmsgd` obey `$ROOT/FENCE` (exit 9, 503 `store-fenced`) once #78 is installed (not yet). Raw relay writers do not; the belt is read-only trees (council notes `relay register` is also unfenced).
- **Rollback fidelity:** the design covers posts, acknowledgements, replies, registry, deduplication and Ledger receipts ([mail-move-fence-and-rollback-design-20261021.md](mail-move-fence-and-rollback-design-20261021.md)); not demonstrated.
- **Can proceed now:** hand merges, the `mailbox ensure` design, seat-add review, fence drill on a throwaway store, the installer acceptance work.
- **Forecast (assumptions explicit).** Mail-move work is about 9 hours after a verdict, plus review waits. If (a) Root provides a `-02` route and the Linux pin by 23 Oct 12:00Z, (b) the council reads #82 by 23 Oct 18:00Z, (c) the operator or the Architect gives a fence window, then the throwaway drill is done 24 Oct, the real drill 25 Oct, and cutover no earlier than 26 Oct. If any of (a) to (c) is late by N hours, the later dates move by N plus review time. No date is promised without (a).

## 7. Recommendations

1. **Next three deliverables.**
   - Release install: stage and install the merged #78/#76/#67/#74 build, acceptance: readback equal, inbox below 5 s, fence verbs present, `zmsg upgrade --check` clean. Expected within 30 minutes of the Architect's merge; earliest 22 Oct after 16:30Z.
   - Hand-merge #60, #61 (down to did-you-mean and bigbody), #63, #70 onto main with gates; acceptance: each green head mailed to its reviewer. 22 Oct.
   - #82 acceptance: council APPROVE, then `mailbox ensure` design (acceptance: written contract with resume semantics, reviewed by the Architect). 23 Oct.
2. **Most consequential operational defect:** the shared-volume text store: relay full scans over 90 s, 67,844 uncleared `message-locks` files, and no automatic fallback other than my fast path.
3. **Most consequential usability gap for Rod:** two. The operator seat is UNREACHABLE in my own doctor run at 2026-10-22T00:00Z (39 unread, one p0, oldest urgent age about 12 days, no wake route), and the App has no reachable conversation endpoint so Rod cannot send once and reopen elsewhere.
4. **Decisions needed from the adviser, with my recommendation.**
   1. Whether final-state `message-locks` files may be removed by the relay's own tool via Runtime. Recommend yes, after Runtime names the tool and a dry-run listing, never by me deleting them.
   2. Release signing without an operator unlock. Recommend a dedicated unattended signing identity on the build host, with the keychain unlock removed from the release path.
   3. Whether the stop hook should list pending requests (not only point at `pending`). Recommend yes, count only, capped at 5 lines.
   4. Operator seat wake route: decide the supported route for the human. Recommend the App conversation endpoint as the route and a stopgap doorbell on rodimac.
5. **Earlier guidance to change.** Retire the idea that doctor is a routine health probe (measured about a minute, single-flight); retire `READY`-file readiness (replaced by a bound acceptance in #82); and treat the 256 KiB REST response cap as a design input for App, not an incident.

## Evidence links (all in the records repo unless noted)

- Install receipt, readback and measurements: `/Volumes/ZeoWork/zeomessenger/tmp/install-20261020/` (on the host; not in git).
- [council-delivery-checkpoint-20261021.md](council-delivery-checkpoint-20261021.md), [council-direction-response-20261021.md](council-direction-response-20261021.md), [store-duplicate-inspection-20261021.md](store-duplicate-inspection-20261021.md), [mail-move-fence-and-rollback-design-20261021.md](mail-move-fence-and-rollback-design-20261021.md), [service-deploy-literal-proposal-20261021-v2.md](service-deploy-literal-proposal-20261021-v2.md), [mail-identity-v2-design-20261020.md](mail-identity-v2-design-20261020.md), [elder-briefing-owner-status-20261022.md](elder-briefing-owner-status-20261022.md).
- Source: PRs 61, 67, 70, 74, 76, 78, 81, 82 at `https://github.com/rodriveracom/zeomessenger/pull/<n>`; credential-free source snapshot of the earlier 8615ee0 state: [source-snapshot-8615ee0-20261021.tgz](source-snapshot-8615ee0-20261021.tgz). No code review is requested by this briefing.

---

## Update 2026-10-23 12:55Z (delta since 22 October 03:35Z; fresh observations, nothing copied forward as current)

sow: ZEOMESSENGER-SOW-26 / 28 / 31 / 33. Observed today: GitHub PR states at 12:47Z, `BUILD-HEAD` on the Mac mini, gate logs. Mail was down 05:00Z to about 11:55Z (ZeoWork volume gone, see [INCIDENT-zeowork-volume-gone-again-20261023.md](INCIDENT-zeowork-volume-gone-again-20261023.md)); nothing in this period was mailed until 12:30Z.

### 1. What changed

| | Implemented (source, gated) | Merged into gold main | Installed |
|---|---|---|---|
| Remote pending (#76, `586db51`) | yes | **yes, 12:05Z** (main `8199479`) | no |
| Service entry (#81, `c377aa5`) | yes | **yes, 04:27Z** | no |
| Service installer (#82) | **`31769e2`**: all council items P1-1..P1-3, P2-1..P2-3, IPv6 unit pattern, and P1-4 (Linux reads the root-owned `zeo.sha256`); `make verify` EXIT 0, 202/0 service-install, 14 new pin cases | no (open) | no |
| Release #78, paging/health/hooks #83, hook latency #85, waker busy-seat #84, #60 #61 #63 #65 #67 #70 #74 | #78 `5b1bc46`, #83 `5232786`, #85 `c714f74` (new this period: stale-while-revalidate prompt hook), #84 `85d3c05` | no | no |

- **Versions.** Source: gold main `8199479`. Installed on the Mac mini: **`8ad9306`, unchanged** (`BUILD-HEAD`, 2026-10-22T00:57Z slot b). Nothing new is installed anywhere; ENG-UK and Hetzner installed versions are UNKNOWN to me.
- **Newly verified in use:** nothing new on the Mac mini or ENG-UK. Verified only in gates: #82 at `31769e2` (log `evidence-20261023/verify-31769e2-apfs.log`, HEAD and DIRTY 0 lines, also posted on the PR).
- **Attempted, unsuccessful:** (a) the ZeoWork volume vanished mid-gate; uncommitted P1-3 and P2 edits were lost and re-applied from GitHub plus my own record; (b) the first #82 gate on HFS+ storage failed on a 100 GB sparse-file test (AIPEMedia1 is HFS+); re-run with scratch on the APFS boot disk passed; (c) the first full mutant run at `fb5d72b` killed 137/140 (M24 and M48 stale patterns, M84 an equivalent mutant): retargeted; the re-run at `31769e2` was **still running at 12:55Z** and #82 is not claimed fully mutation-tested; (d) after #76 and #81 merged, #78, #83, #85 and the others show merge state DIRTY again (Makefile `SUITES` line): not yet re-merged.
- **Nothing changed** in: Hetzner (nothing of Messenger installed or running there), App endpoint (no route built), signing (no credential, no job), lock cleanup (no Runtime answer received by me), mailbox ensure.

### 2. Promised deliveries

| Commitment | Result | Exact remaining action and owner |
|---|---|---|
| Release with #78, #76, #67, #74 | #76 merged. #78 `5b1bc46` gated EXIT 0 but now DIRTY against main. #67 `9167e7d`, #74 `c67eecb` DIRTY. No release staged, none installed. | Me: re-merge main into #78, #67, #74 and re-gate (about 1.5 h each, sequential, after #82). Architect: signature and merge. Runtime/operator: the release is staged with keychain unlocked (no automated signing exists). Last followed up: checkpoint 22 Oct 05:25Z; Architect told today 12:30Z that heads are ready. |
| Resolve #60, #61, #63, #70 | Not started this period (the priority became #82 and the Hetzner move). All four DIRTY. | Me: hand merges and gates. Architect: #61 retire-or-reduce decision (asked 22 Oct 05:25Z, no answer seen by me). |
| #82 installer review conditions | All council conditions implemented at `31769e2`; gate EXIT 0; full mutant re-run pending. Not merged. | Council re-review of `31769e2` (the council had found no log on the PR; posted 12:50Z); Architect signature; Root installs. |
| Authorised mailbox ensure contract | Not delivered. I have no ensure design or endpoint; the missing piece is Connect/Runtime's authorisation contract, which I have not received. | Runtime/Connect: the contract. Me: implement once received. Last followed up: 22 Oct checkpoint; no newer follow-up. |
| Runtime's Hetzner route and Linux pin | Linux pin: **received** (Architect 11:58Z: real linux/arm64 `zeo` built by Root at `/Volumes/ZeoWork/zeo-rt/shadow-relay-482-20261023/zeo`, sha256 `12b6dfc8c89a0952554580465e62415de142c81fa21f741f4303b7418618888b`, two identical builds). Route to -02: **not received by me**; SSH from here fails host-key verification and I hold no other route. | Root: install on -02 after #82 merges. Architect: the transport decision. Me: payload rebuild at the merge commit (about 20 min). |

### 3. Council direction of 22 October

| Item | Disposition |
|---|---|
| Complete mailbox traversal beyond 200 | **Underway**: built and gated in #83 (cursor, `has_more`), not merged, not installed |
| Byte-aware pagination | **Underway**: same PR (row and byte bound, body parts up to 180,000 bytes); not merged |
| Pending requests at safe points | **Underway**: hook pending block in #83; remote pending (#76) is merged but not installed |
| Human mailbox vs missing notification | **Done** as analysis ([operator-mailbox-triage-20261022.md](operator-mailbox-triage-20261022.md)); no alert route to Rod exists; not started as software |
| Conversation endpoint ownership | **Underway** as design only (wire v0.2); no route built |
| Automated signing | **Not started** beyond the plan; first step (request protocol, stubbed codesign) was targeted for 24 Oct and is not begun; credential owner Runtime |
| Lock-file semantics before cleanup | **Underway, blocked**: asked of Runtime 22 Oct; no answer seen; I delete nothing |
| Cheap health vs deep diagnostics | **Underway**: `zmsg health` and bounded `doctor` in #83; not merged |
| Path A vs SQLite explanation | **Done** ([hosting-strategy-and-release-signing-20261022.md](hosting-strategy-and-release-signing-20261022.md)); path A stays as assigned and the Architect has not reversed it |
| Routine delivery without repeated council decisions | **Underway**: #82 consolidated to one head; condition lists carried per head |

Answers already given are carried forward: path A as assigned, no ownership change, no council condition marked satisfied by me, shadow relay is the real linux/arm64 `zeo`. No decision is re-asked here.

### 4. What can be used now

| Journey | State |
|---|---|
| Older pending request through pagination | **Unavailable** (code in #83, not merged or installed). Library test only. |
| A read request visible after restart | **Unavailable in production.** Only `pending-hook-v1` on an isolated store. |
| Remote seat using `pending` | **Unavailable**: #76 is merged but no client or server release containing it is installed |
| Reply recovered after an interrupted response | **Partial**: retry-safe replies work in the installed build over the local CLI (suite level); the REST lost-response drill has not been run |
| Conversation endpoint used by App | **Unavailable**, no route |
| Messenger service on Hetzner | **Unavailable**, nothing installed; shadow requires #82 merge |

### 5. Next two deliverables

1. **#82 merged and a shadow `zmsgd` running on -02.** Acceptance: council APPROVE of `31769e2`, full mutant run ALL KILLED, merge, payload rebuilt at the merge commit (about 20 min), Root installs with the #81 entry, `/v1/healthz` and `/v1/version` answer on -02, and a whoami/send/read round trip with the real linux/arm64 relay. Estimate: payload and checks about 35 min after the merge and Root's install access. Confirmed: Linux relay, P1-4 done. Independent: mutant run, payload rebuild script.
2. **ENG-UK Codex waker for pomar.** Acceptance: the pomar-cc install succeeds and a test p2 produces `pomar: woke thread 01a101bc-...` in the ENG-UK waker log with no WRONG SESSION. Handoff sent 12:30Z (supported route: `zmsg install --codex-waker`). Estimate: about 30 min after pomar-cc runs it. Dependency: the ENG-UK client must be new enough (its version is unknown); if not, the client update needs an Architect-approved install.

**Consolidated request to the Architect:** (a) merge #82 after council APPROVE; (b) the transport route to -02 for Root and the install window; (c) the keychain unlock and your signature for a release containing #78 and #83 (the staged release cannot be automated yet); (d) answer on #61 (retire or reduce); (e) confirm the ENG-UK client update pin if pomar-cc reports the verb is missing. Waiting is mostly merge, signing and access, not implementation: the implementation backlog is the re-merges of #78 #67 #74 #83 #85 against main, about 6 hours of gates.

---

## Checkpoint 2026-10-23, evidence cutoff 16:25Z (delta since the 12:55Z update)

sow: ZEOMESSENGER-SOW-26 / 28 / 31 / 33. Observed at cutoff: GitHub PR states (16:08Z), `BUILD-HEAD` on the Mac mini, the mutant run's scratch directory. NOT checked, and not carried forward as current: the Hetzner host itself (no access from this seat), ENG-UK, and the mailbox contents after 16:06Z, because ZeoWork is saturated (97% full, 49 readers in disk wait per the operator at about 16:15Z) and every scan I run makes it worse.

### What users can use now

Nothing new on any host. Installed on the Mac mini: `8ad9306` (unchanged since 22 Oct 00:57Z). Merged to gold main `8199479`: #76 (remote pending) and #81 (service entry), neither installed.

| Outcome | Implemented | Merged | Installed | Verified in use |
|---|---|---|---|---|
| #82 service installer (`3bf7527c`) | yes, all council items, gate EXIT 0 | no (OPEN, BLOCKED: awaits council verdict, which waits for the installer mutant result) | no | no |
| #86 `make service-payload` (`dbca542`) | yes, gate EXIT 0, two byte-identical builds | no (OPEN, BLOCKED: review) | no | no |
| #76 remote pending | yes | **yes** | no | no |
| #78 release, #83 paging/health, #85 hook latency, #74, #70 | yes (heads `5b1bc46`, `5232786`, `c714f74`, `c67eecb`, `959edb5`) | no (all DIRTY against main since #76 merged) | no | no |

### 1. Hetzner

#82 has not merged and nothing of Messenger is on -02. Verification: the head-bound `make verify` at `3bf7527c` is EXIT 0 (40 suites; `evidence-20261023/verify-3bf7527-apfs.log`). The council holds its verdict until the installer mutant run prints ALL KILLED with the HEAD and file hashes recorded. That run is a clean clone at `3bf7527c` (started about 13:50Z, isolated HOME and TMPDIR); at 16:25Z it had reached mutant M51 of 141 after 2h20m because the host load averages 21 to 29, so it needs roughly four more hours. Root reported -02 as a clean target (13:16Z, shasum present) and the real linux/arm64 relay `12b6dfc8...` is accepted. Remaining actions: mutant result (me, about 4 h), council verdict, merge of #82 and #86 together (Architect, ruled 15:12Z), manifest from the final main (me, 20 min), Root install on -02 (shadow, endpoint 100.105.32.109:7743), then health/version, send/read and persistence across restart (not run). Everything here is shadow; production routing is unchanged. No restart or persistence result exists.

### 2. Mailbox release

#76 merged, not installed. #78, #83, #85 are open and conflicting with main; the Architect (13:02Z) ruled #78 rebases after #82. No user can traverse beyond 200, fetch large bodies in parts, see read-but-unanswered requests through the hook, or use remote pending from an installed build today. Hook latency from the installed build: the 5 s UserPromptSubmit hook timed out at about 15:22Z under host load 21 to 29; after I stopped my redundant mutant run it measured 2 s. That is the old behaviour; #85 (stale-while-revalidate) is the fix and is not installed. `zmsg health` is built (#83) and not installed, so cheap-health behaviour from the installed build is that it does not exist.

### 3. Controlling and #70

Controlling answered #70 as a consumer (13:30Z). Their reader contract is merged on their side. Gaps they named: cursor persistence (theirs), stable cursor and an expired-cursor exit code (mine), grant check by verified identity (mine). I accepted those (reply about 13:55Z). #70 head `959edb5` is OPEN and DIRTY. Grant status: not granted in any installed build. No consumer has demonstrated cursor persistence or restart, because #70 is not installed. I did not start the #70 work: it waits behind #82 and the shadow.

### 4. Reliability

ZeoWork disappeared again on 23 Oct from about 05:00Z to 11:55Z (incident note `INCIDENT-zeowork-volume-gone-again-20261023.md`). It is back but saturated now. What protects mail and work: the nightly mailbox backup (last known 02:17Z, on the boot disk), all my code on GitHub, gate logs and records in this repo. Known loss: my uncommitted edits in ZeoWork worktrees (re-applied from GitHub and tested); no mail loss established, not verified by a restore. No restore drill was run. Releases still need the keychain unlock: no automated signing exists (design only, no credential owner delivery).

### 5. Product commitments, one line each

- App conversation endpoint: wire frozen (note `7f93736d`); handlers are zeoapp's contribution on PR 74's base with a default-off mount, authoring only; no route reachable. Next: review after #82; dependency: Connect's delegation contract.
- Mailbox onboarding: not started this period; dependency: Connect/Runtime authorisation contract.
- Stable identity: M1/M2 accepted as a Seats contribution; I bound files, fixtures, selectors and the REST child hunk; no code yet; dependency: Root's ENG tuple.
- Predecessor revocation: no change; blocked on Runtime/Connect.

### Priority change, accounted for

Agreed order was Hetzner shadow, usability release, then the metadata feed. Actual order held: #82 first. What displaced time: the ZeoWork loss (about 6 h of mail and rebuild), the head-bound rework the council required (merge of main, new gate, a clean mutant re-run), the ENG-UK waker handoff (about 30 min, supported client path, not yet confirmed installed: I have no reply from pomar-cc), and design receiving for Agenda, App, Controlling and Seats (replies only; no source written by me). Contributions (#86 payload, M1/M2, App handlers) were routed to others or were small. The ENG-UK waker does not replace any of the three outcomes.

### Next two deliverables

1. **Installer mutant ALL KILLED at `3bf7527c`, verdict, and the shadow manifest.** Acceptance: RESULT line ALL KILLED with no SURVIVED or INVALID, sent with log path, sha256, HEAD and file hashes; council verdict/v1; manifest from the merged main. Expected: result about 20:30Z if load stays; manifest 20 min after the merge. Depends on host load (the disk saturation slows it); I cannot speed it without cutting the mutant list, which the council's rule forbids.
2. **#78 re-merge and gate after #82, then #83/#85 in order.** Acceptance: each head-bound `make verify` EXIT 0. Starts when #82 merges; about 1.5 h each. Independent now: nothing that does not load the disk further.

A forecast slipped: the shadow was expected within hours of the 04:30Z decision; it slipped by the volume loss, the extra head and the slow mutant run.
