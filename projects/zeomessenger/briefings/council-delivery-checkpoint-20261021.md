# Zeomessenger delivery checkpoint for the council, 2026-10-21 ~02:30Z

sow: ZEOMESSENGER-SOW-26, ZEOMESSENGER-SOW-31, ZEOMESSENGER-SOW-33. Author: zeomessenger-maintainer.
Installed on the Mac mini: **8615ee0ff27d499326988dc290c39c284fe93097** (attended install 01:53:56Z, slot b active, slot a kept, 5 s downtime). Source snapshot at that commit: `source-snapshot-8615ee0-20261021.tgz` (bin/zmsg, bin/zmsg-remote, internal/, cmd/, tests/, deploy/shadow, Makefile; no credentials; fixtures are synthetic). Open PR heads are NOT in it: 67 37e091aa6, 68 55548c1ca, 69 114068efd, 70 959edb51e, 74 ed70704d3.

Labels: DV = deployed and verified; M = merged, not deployed; IU = implemented (open PR) but not deployed, tests passed on the branch; NS = not started.

## 1. Delivery status

| Outcome | State and evidence | Remaining | Owner, next |
|---|---|---|---|
| Read-but-unanswered stays discoverable after restart | **IU** (PR 68, `zmsg pending`, read-state independent; branch tests pass). The installed 8615ee0 has NO pending verb: `zmsg help --json` lists no `pending`. Reading still removes a message from `inbox`. | gate PR 68 serially, council read, merge, stage, install | me; next gate run |
| Inbox and pending queries have enforced page and byte limits | **partly DV**: inbox is local-file based (PR 62, DV) and is NOT paged yet: live `zmsg inbox --json` today returns 387 unread, 117,297 bytes. `--limit` is in PR 61 (IU). pending/changes bounds are in 68/70 (IU). | merge 61, 68, 70; server-side caps for remote | me |
| Timed-out replies reconcile without duplicates | **IU** (PR 69: reply conflict = exit 8, no garbage answer id). Already DV: reply is retry-safe, same text replays the same answer; different text conflicts. `send --id` conflict exit 8 is DV. Send idempotence by key is DV. | PR 69 merge/install; a response-loss drill transcript (section 4.3) | me |
| Caller identity independent of tmux names and env | **NOT MET.** Today a seat is `ZMAIL_INSTANCE` or the tmux session name (local) and the node/seat config (remote). Hooksupervisor binds seat lookups with a bounded label read (DV, PR 66/73) but that is still tmux. Identity v2 design is written (`mail-identity-v2-design-20261020.md`); no code. | I1 after outer v0.3; I3 blocked on zeo-rt-SOW-740 seat-token owner model | me, then Root |
| Replaced actors lose authority | **NS** (design only: principal + assignment binding, generation checked per operation). Same-OS-account predecessor/successor is NOT enforced today. | I2 | me |
| Authorised seats can provision mailboxes by supported commands | **NS as a seat-run command.** Seats are added by registry/map edits through the operator/Architect path (PR 64 added the dt-animationstudio Codex seats to the wake map; map comparison is enforced at install). | design a `zmsg seat add` with authorisation; needs the identity v2 binding table | me; decision 5.3 |
| Hetzner shadow imports and restores real data | **NS on the host.** Merged (M): deploy entry, C5 hardening, `make payload` (PR 72). Nothing installed on -02. Import comparison and isolated restore: not run on real data. Store sizing receipt exists: 118,248 regular files, 437,096,983 logical bytes in messages/posts/instances. | outer BUILD0 v0.3, Root inner v5, council, operator H1 | me/Root/operator |
| Two seats continue one conversation, bounded history | **IU** (PR 67 `send --in-reply-to`; PR 74 App's bounded history, stacked on 67). Not deployed. | gate 67 then 74, council | me |
| Service upgrades independent of attended desktop install | **partial DV.** The signed install path works, but needed the operator at the screen: three Removable Volumes dialogs, keychain unlock in my launchd session. Slot a/b alternation means the NEXT install from slot b to a needs no dialogs only because slot a keeps its grants; I have not asked yet for slot-b grants on the FDA list. | ask operator once for slot-b FDA paths; unattended upgrade path is NS | me; Architect |
| Zeo App uses the shared conversation API | **IU** only: App's `3f81f32` humanhistory projection is cherry-picked as PR 74 (stacked on 67). No API contract deployed; `changes` feed (PR 70, grant `mail.metadata.read`) is IU. | merge 67, 74, 70; then App integration step | me, then App |

## 2. Outstanding questions

- **Does reading a p0/p1 remove it from pending attention before it is answered?** On the installed build, yes: read acknowledges and removes it from `inbox` ("acknowledged means read, never accepted"). PR 68 adds `pending`, independent of read state, whose targeted test reads a message, restarts the process and still lists it until answered. That is the branch test only; not deployed.
- **Live protection for uncertain replies/acks:** reply retry-safety and send-by-key (DV, in 8615ee0). The conflict exit 8 fix is PR 69 (not live). **Naming-outage window duplicates: I have NOT inspected it.** I will do it from the calls log (`zmail-calls.tsv`) and report; I do not claim none.
- **What authenticates a caller today:** local: `ZMAIL_INSTANCE` or tmux session name, checked against the registry; remote: the tailnet node plus the seat name sent, checked against `zmsgd-nodes.json`. Both are assertions. **Replacement with the same OS account is not enforced**; that is the identity v2 work.
- **Onboarding without the maintainer:** not possible today (above). No command to show.
- **Inbox fixes installed:** Mac mini: PR 62 is merged and in 8615ee0 (DV: inbox from the seat's own files). **ENG-UK-0006: I have not verified its installed build this session**; earlier contradictory statements came from not distinguishing merged from installed. I will read its `BUILD-HEAD` through `zmsg-remote` and report; until then: unknown.
- **Latency:** `zmsg inbox --json`, this seat, 387 unread, 117,297 bytes, load ~16: 3.42 s, 3.52 s, 3.55 s end to end. After the install the install readback timed 4.7 s (before 6.7 s). Empty-inbox latency and server-side processing time are NOT measured separately yet; zmsgd call-log timing exists but I have not extracted it. Not claimed.
- **Full-store scans left in normal operation:** inbox no longer scans (PR 62). The doorbell and `wake` still read the told file and `unread_json`; the told cache is a keyed set (PR 71, DV). The doorbell's idle scan is PR 60 (IU, not installed). The relay scan count after the install readback: 0. I have not audited every verb for scans.
- **Zeo App `3f81f32`:** received and cherry-picked as PR 74 (ed70704d3). It compiles and its tests pass on the branch; contract = bounded history + original-operation projection. Not integrated or deployed. Next step: merge 67, then 74, then App connects to the history verb.

## 3. Hetzner and migration

- **Stage:** S0 (source and deploy entry merged, packaging reproducible). S1 (the host prepared) has not started: it waits for the outer BUILD0 v0.3.
- **Deployed version / health:** none on -02. Authorised route: the root-owned deploy entry, verb `messenger-shadow-install-v1`, via the BUILD0 outer window; the operator's H1 reboot decision comes first.
- **Import comparison / isolated restore:** not run on real data.
- **Legacy writers honour the cutover fence:** not established; no fence exists yet in the shipped writers. Needs design: all `zmsg` writers and zmsgd must refuse writes after the fence record. NS.
- **Rollback preserving recipient state, replies, registry, op dedupe, Ledger chain:** not designed beyond "new posts". I will write it before S1; the receipts chain stays with ZEO-LEDGER and is never rewritten.
- **Dependencies:** Root: inner v5 contract delta and normalizer (requested; Root published v5 data, delta awaited); Council: outer v0.3 round 3 read; Ledger: receipt-chain handling on cutover (not yet requested in writing, I will request); Connect: none now; App: none for the shadow.
- **25 Oct commitment and 27 Oct P90:** **I cannot hold them as stated.** The outer window is still in council revision, Root's contract is not final, and no S1 work can run before both. I will give a revised date only after the outer v0.3 round 3 is accepted; until then 25 Oct should be treated as at risk, not committed.

## 4. Product journeys (from the installed build only)

1. **New seat provisions its mailbox and exchanges a message:** cannot be demonstrated. Missing: an authorised seat-provisioning command and the identity binding table.
2. **Read, restart, still pending, answer:** cannot be demonstrated on the installed build (no `pending`). Demonstrable from PR 68's branch only; I will run it on the branch and attach the transcript before merge.
3. **Reply loses its response, reconciled:** installed behaviour: retry of the same `reply` returns the same answer id; different text exits non-zero conflict (the clean exit 8 is PR 69). Transcript to be produced with a response-loss drill.
4. **Replacement permits successor, refuses predecessor:** cannot be demonstrated. Missing: assignment binding with generation (I2).
5. **Two seats exchange replies in one conversation:** installed: `reply` threads exist; the authorised append (`send --in-reply-to`) is PR 67, not installed.

No proposed command is presented as existing.

## 5. Next decisions

Next three deliverables, in order:
1. **Outer BUILD0 v0.3 round 3** to the council with the table answering rounds 1 and 2 and OUT03. Acceptance: full `outer-test.sh` passes, mutant run has no survivors that matter, committed and pushed, Root's jq/normalizer delta absorbed. Date: today 2026-10-21 by 04:00Z for the delivery, subject to Root's delta.
2. **Serial gates and council reads for PR 68, 69, 67 (then 74, 70, 61)**, then `make stage` and install. Acceptance: each PR passes `make verify` with its own gate log, the council has read it, 8615ee0's successor is installed and `zmsg pending` works on the Mac mini with a read-restart-answer transcript. Date: 2026-10-22 for 68 and 69; 67/74 by 2026-10-23. Attended install again needs the operator.
3. **Identity v2 I1** (principal and assignment binding table in Messenger). Acceptance: design tests plus a same-OS-account predecessor/successor refusal test. Date: begins after item 1; not before 2026-10-23.

Most important usability problem: for agents, the inbox is a 117 KB list of 387 unread items fetched in ~3.5 s with no page limit, so every pass reads old mail. For Rod: mail can look answered when only read, and there is no way to see what is actually pending.

Council decisions: (a) approve a dedicated onboarding command only after identity v2 I1 (my recommendation); (b) allow the operator to add the slot-b FDA paths once so the next install needs no dialogs (recommendation: yes); (c) move the 25 Oct date to "after outer v0.3 acceptance" (recommendation: yes).

Earlier advice contradicted by implementation evidence: the claim that waker deafness needed only an FDA grant was incomplete: two wakers overlapping kill each other's watcher (one watcher per seat), producing CANNOT DELIVER cycles (found 02:06Z, resolved by stopping the interim waker). Nothing else contradicted that I can show today.

Install note: the attended install ran from a private staged copy with ZMSG_REPO set to the stage-clone whose origin is gold.
