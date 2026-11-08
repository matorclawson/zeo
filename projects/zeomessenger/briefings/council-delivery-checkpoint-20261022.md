# Zeomessenger: delivery checkpoint against the council direction of 22 October

sow: ZEOMESSENGER-SOW-26 / 28 / 31 / 33. Written 2026-10-22 about 04:00Z. Measurements quoted were taken between 2026-10-21T23:59Z and 2026-10-22T00:01Z, after the 23:58:41Z install and before the first briefing was written (the first briefing's timestamp slip is corrected in it). Supporting documents are in the same records directory (`projects/zeomessenger/briefings/`).

## Installed versions (current)

| Host | Installed | Source |
|---|---|---|
| Mac mini (matormini) | `8ad9306417a23cbf48971208fa2b62d6663e93dc`, installed 2026-10-21T23:58:41Z (previous 7fd79a4 in slot a) | install receipt `install-20261020/install.log` |
| ENG-UK (pomar) `zmsg-remote` client | UNKNOWN (client update pin b7d637b4 awaits approval) | none held |
| rodimac (operator) | UNKNOWN | none held |
| Hetzner -02 | nothing of Messenger installed by me; UNKNOWN beyond Root's records | none held |

Everything below marked "built" is **not merged and not installed**.

## 1. Complete mailbox traversal

**Built and tested, not merged** (PR 83, branch `paging-20261022`, head `52327860a835baffd0167e013fde5e4df7cfdb96`; gate in the table at the end):

- `zmsg inbox` and `zmsg pending` return a **page** and, in JSON, `has_more` and `next_after` (text: a `more:` line). The first page is every p0 plus the newest N other rows (default 100 for inbox, 50 for pending, N by `--limit`, at most 200), trimmed to an estimated 120,000 bytes. `--after TOKEN` walks backwards in time from the oldest row shown, so a caller reaches **every** eligible message exactly once. New mail arrives newer than anything already shown, so a walk in progress is stable: tested with a message posted mid-walk. Page size is bounded by rows **and** bytes (a 3,000-byte bound produces smaller pages that still reach all 322 messages).
- `inbox --all` is explicitly a page of 200 with `has_more` and the same cursor; it no longer means "the newest 200" silently. Behaviour change worth knowing: p2 mail is now part of the "newest others", where `--limit` used to count it without showing it (otherwise a p2 could never be reached).
- Bodies are separate from listings (`read`, `show`). A **single body over the REST ceiling** now has a path: `show ID --offset N --length N` returns a base64 part of at most **180,000** bytes with the body's total size and sha256; `zmsgd` serves it as `GET /v1/messages/{id}?offset=&length=` (and `GET /v1/inbox?after=`). Tested: a 311 KB body with multi-byte characters reassembles to the exact sha256 from 70,001-byte parts; reading parts never acknowledges. (I first wrote 200,000; base64 of that overflowed 256 KiB, which the test caught.)
- **Hooks show pending work** (`pending_block` in the digest and the idle hook): unresolved p0 and p1 counted **apart from unread**, the p0 first then the **oldest** p1 (so an old request is never behind newer ones), at most five lines, a direct command for the next page, shown when it **changed** or after a reminder interval (1 hour with unread mail, 6 hours when only pending remains), never blocking a stop (it only informs). Skipped over REST, where the remote client may not have the verb.
- **Demonstration of discoverability after restart** (`tests/pending-hook-v1.sh`, isolated throwaway store, no production seat touched): a request is read, then every piece of the seat's local state is removed; `zmsg pending` still lists it (it is derived from the store, not the session) and the next digest names it again.

**Mutants** (killed only by a named failing case): after-filter, p0-in-continuation, byte-trim, last-page flag, token validation, pending change detection, p0-first ordering, REST skip, idle block, doctor deadline, doctor seat filter, health fence, health seat, and six on the part read. One mutant (a redundant SIGTERM trap in doctor) survived because bash already runs the EXIT trap on a signal; I removed the dead line.

## 2. Human access

- **Operator-mailbox triage completed:** [operator-mailbox-triage-20261022.md](operator-mailbox-triage-20261022.md). The seat is **not unreachable**: mail is stored and retrievable; there is no way to alert Rod; nothing failed to deliver. Of 39 messages: 22 obsolete, 7 answered elsewhere, 2 no answer wanted, 4 need the Architect's confirmation, 4 need Rod (the r4 and r12 signatures, the `.env` key rotation, the billed-computation decision). The one p0 is **my own withdrawn message**. Ledger's records do not show the r4/r12 signatures (UNKNOWN, not "unsigned"). Per the Architect I have **not** sent Rod the acknowledge command; it waits until after 16:30Z. I act only through the operator's own `ack`; I do not act as the seat.
- **App endpoint:** App reviewed my v0.1 and sent six amendments; I returned the owner wire and fixtures, [app-conversation-endpoint-wire-v0.2-20261022.md](app-conversation-endpoint-wire-v0.2-20261022.md): Connect browser-delegation-v1 with a Broker check on every action, a shared attention route (CAS, idempotent, mark-unread), history and receipt fixtures with honest completion, base64 chunks, server to server only. **No route is built or reachable.** The "next integration demonstrated" is therefore the wire and fixtures, not a running endpoint; I state that the history library (PR 74) is progress, not delivery. Next: the adapter for routes 1 to 4 and 6 against a throwaway store, then the two-client flow; the attention route waits for the council's read of that section.
- No `rodimac` doorbell and no new recurring manual-install dependency has been created.

## 3. Reliable operation

- **Lost-response recovery.** Replies are retry-safe by a durable operation id (same id and bytes replay to the same answer; a different payload is a conflict, exit 8). Exercised by `reply-drill-v1` and `reply-replay-v1` (8 identical concurrent replies give one answer; 4 different give one winner) in the gate of the table below, and for sends by retrying with the same `--id` (stored once). **Not done:** a live lost-response over the REST path with a dropped connection. In the App wire, lookup after a timeout is route 3.
- **Waker handover.** The owner lock is exercised by Go tests run today: `TestOwnerLockSecondWakerRefusesAndNamesTheOwner`, `TestOwnerLockControlledHandover`, `TestOwnerLockOverlappingStartupHasExactlyOneOwner`, `TestOwnerLockCrashedOwnerDoesNotBlockTheSuccessor`: all PASS (lock level). **A live handover on a production seat is not done**; I wait for the Architect's go for a bounded p2 test.
- **Cheap health versus deep diagnostics.** `zmsg health` (built, `health-v1`): touches a fixed handful of paths, never lists mail, is still `ok` with the messages directory unreadable, and exits 6 with the reason when the store is fenced, the seat is not registered or the relay is not the pinned binary. Measured 0.17 s. `zmsg doctor` stays deep and explicit and is now **bounded and cancellable**: `--seat S`, `--max-seconds N` (default 100), partial results say `partial: true` and name the seats not checked (never reported healthy), a SIGTERM releases the host lock, and a second doctor is refused at once (exit 6). Normal inbox use never queues behind it (the doctor lock and the inbox scan lock are different locks).

## 4. Deployability

- **Signing plan:** [hosting-strategy-and-release-signing-20261022.md](hosting-strategy-and-release-signing-20261022.md) section D. Proposed owner: Runtime (Root) for the credential, me for the release procedure; **awaiting the Architect's confirmation**. Design: a dedicated user and keychain, the key usable only by `codesign` and only by a root-owned release job that builds the head of gold main; one provisioning sitting; verification and rollback unchanged. First concrete step (mine): the request protocol and verifier with a stubbed `codesign`, target 24 October. Not proven: a throwaway self-signed identity is refused by macOS, so unattended signing is **not demonstrated** until the owner provides a trusted test identity. The forecast "within 30 minutes of merge" is corrected: it was staging effort only; tonight the keychain wait alone was 1.5 hours.
- **Path A versus SQLite:** section A of the same document. Path A relocates the existing file store to Linux and changes the host and disk, not the scan behaviour; SQLite is a second step that fixes scans and atomicity but needs the CLI and `zmsgd` to read it without the file relay (a relay-side dependency for Root). Two migrations and two rollbacks, same scripts. The agreement with the Architect is my understanding of the 21 October assignment, to be confirmed by the Architect after 16:30Z; I keep path A as assigned until then.
- **Migration rehearsals, independent of host access:** `deploy/store-fence.sh` (branch `store-fence-script-20261022`, head `5b906e6`): `apply`, `verify`, `release`, `status`; `verify` **tries** each writer (files in every directory, an existing file, a raw `zeo relay register`, `zmsg send`) and exits 5 if one gets through; 19 cases; 8 mutants killed by named cases; rollback restores every mode exactly. On a throwaway store the raw relay writer is refused and `zmsg send` exits 9. Honest limit, reported by `verify` itself: while the tree is owned by the seats' uid that uid can undo the fence; the strong form is root ownership or `chattr +i`, applied by Runtime or the operator, as is making the **old Mac tree root-owned read-only after cutover** so the old writer cannot return. Next rehearsal: copy, compare, cutover marker, rollback with acks, replies, registry changes, dedup and Ledger receipts, using PR 63's move script once its hand merge is gated.
- **Locks.** Runtime has been asked (mail `locks-semantics-and-cleanup-ask-20261022`) for the semantics of the 67,844 `message-locks` files and a supported dry-run inventory and bounded cleanup, with latency measured before and after; I delete nothing.

## 5. Removing the council's availability from routine delivery (item 9)

Each remaining condition, split as the council asked. Nothing is bypassed: where policy requires a signature I ask the Architect to name the authorised coverage.

| PR / head | Implementation defect | Missing evidence | Signature or merge action | Unresolved decision |
|---|---|---|---|---|
| #78 `7d86ee63` | none | none: `make verify` EXIT 0, delivered | council marks its sidecar; Architect signs | none |
| #81 `c377aa56` | none | none: gate EXIT 0 and mutants 79/79, delivered | same | none |
| #67 `9167e7d4` | none | none: gate EXIT 0 | same | none |
| #74 `c67eecbd` | none | none: gate EXIT 0 | same | none |
| #76 `63caa676` | none known | none: gate EXIT 0 | council's fresh delta verdict, then the signature | none |
| #82 `d474e10a` | none known | gate EXIT 0 at this head; the full mutant run at this head is in progress (the installer is unchanged since the 119/119 run at 4f6afc8) | council review of the successor | none |
| #60, #61, #63, #70 | hand merges against the new main (mine, not done) | gates after the merge | reviewers | #61: retire or reduce to did-you-mean and bigbody |
| #65 | reads "blocked" (a review requirement, not a conflict) | none | zeoreviewer | none |
| #83 paging, health, hooks, parts `52327860` | none known | gate EXIT 0, delivered | council review (bin/zmsg and zmsgd), then signature | none |

Genuine decisions pending with the Architect (sent as five numbered items, answer promised after 16:30Z): path A confirmation, who applies the root step on the old tree, the signing owner, coverage for sidecar signatures, and the operator-triage routing. I have not marked any council condition satisfied.

## Gate receipts for this checkpoint's code

| Branch | Head | Gate log | Result |
|---|---|---|---|
| paging, hooks, health, parts (PR 83) | `52327860a835baffd0167e013fde5e4df7cfdb96` | `/Volumes/ZeoWork/zeomessenger/tmp/verify-page-5232786.log` | clean tree, **EXIT 0**, "all gates passed". The first gate at `b6550f8` failed on a lint rule in my test; the second at `895cddb` failed three older suites (the new pending block repeated message ids that those suites parse); both fixed in this head (the block does not name a message the digest already lists; `ZMSG_PENDING_BLOCK=0` for those suites) |
| store-fence script | `5b906e6` (stacked on #78, so no PR until #78 merges) | `verify-fencescript-5b906e6.log` | running; targeted: 19/0, lint 12/0 |
