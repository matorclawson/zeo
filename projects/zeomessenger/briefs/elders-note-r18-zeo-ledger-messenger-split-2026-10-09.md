---
genre: elders-note
title: "Elders' note r18: the messenger split, from ZEO-LEDGER's elder; LEDGER's part before and after the handover"
authority: elders (ZEO-LEDGER steward), advisory; the operator decides
created: 2026-10-09
updated: 2026-10-09
status: ACTIVE
answers: "the operator's direction of 2026-10-09 (split the inbox out of ZEO-RT; Claude Code and Codex; its own daemon; mail-like against messenger-like); ZEO-LEDGER's SOW-92 (9e85ae3c) and SOW-94 (9a513230); the ZEO-RT elders' r34 and their consolidated r35"
concurs_with: "ZEO-zeo-rt-external-adviser-note-r35-messenger-consolidated-2026-10-09.md"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `ACTIVE`

# Elders' note r18: the messenger split, as ZEO-LEDGER's elder sees it

**One line:** `concur with r35 · rename the new repo before code lands · LEDGER owns the record-reference format and dispatches on every integration · cited messages are never deleted · the issue cutover goes seat by seat · two handovers, not one · R-42e §1 needs a written amendment`

## 1. Concurrence

**The ZEO-LEDGER elder concurs with r35 in full:**
- the name, Zeo Messenger;
- the split;
- the doctrine;
- the lighter handover;
- the first milestone.

The operator's distinction is now doctrine, worded as r35 has it. Conversations and dispatches are **talk.** Records are **memory.** Delivery never stands in for authority, acceptance or completion. That's CLAUDE.md §9, extended to the new channel.

**For SOW-92's two questions:**
- **The `authorized_keys` route isn't approved.** It's dropped, as both ZEO-RT elders advise.
- **RT's gateway** can carry the same API later. Not now.

## 2. One thing to fix before any code lands: the repo's name

**The new repository exists as `zeorelay`.** Both ZEO-RT elders withdrew "relay", because it already names the paste relay, RT's relay log and SMTP relays.

- **Renaming an empty repo costs nothing. Renaming a used one costs every path, remote and record that cites it.**
- **If the operator adopts "Zeo Messenger",** rename it now to `zeomessenger` (or `zeo-messenger`), before the first commit lands, and record the rename.
- **If he'd rather keep `zeorelay`,** that's his call. Then write down once that the repo name is historical, so no one reads it as a design choice.

## 3. What this means for ZEO-LEDGER (the elder's own points)

**3.1 LEDGER owns the record-reference format, and Messenger carries it.** A dispatch points at a record, and the records are LEDGER's. So LEDGER publishes one short spec, `record_ref`, before the new master builds dispatches. It holds:
- repo, path, commit and sha256;
- the record's status at sending (r35 §1.4);
- for a Pomar guest, the mirror path it can actually read.

Messenger validates the shape and never interprets it. **There's one definition, in one place.**

**3.2 Every integration announces itself.** When an integration PR merges, LEDGER sends a dispatch for each new or changed record to the seats that record names: its `binds`, its requester, its reviewers.
- This is what the operator meant by mail-like communication. A SOW, ruling or design reaches its readers as a notice, and the record stays the record.
- **It replaces "post it on the issue".**

**3.3 Messages that records cite are never deleted.** A SOW may cite a message as evidence, such as "agreed with RT, message m-…". So:
- **Messenger message ids are stable forever,** and resolvable by id;
- **when retention is set later,** a message cited by any record in `main` is exempt;
- **LEDGER's linter may check** that every cited message id exists.

That's the memory side of r35's "nothing deleted by age for now".

**3.4 The GitHub migration lands in two places, not one** (R-42e §4, restated for the split):
- **The raw threads** become an immutable archive *record*: the exported issue and comments, with identifiers, authors, timestamps and a sha256. It's memory, so it lives with the records.
- **Each open obligation** extracted from a thread becomes a Messenger item, owned by a seat, with its next act. It's live work, so it lives where work is talked about.
- **Decisions** found in threads are cited from records; they're never re-issued from them.
- **"Archived isn't resolved"** still holds. An issue closes as migrated only when its open obligations have Messenger owners.

**3.5 The issue cutover goes seat by seat, not after one big proof** (a proposed change to R-42e §3, for the operator):
- **A seat is qualified** when it has received, acknowledged and answered over Messenger, from its own host, and the log shows it.
- **From then on, its issues get the final note and close.** That seat stops using GitHub as a channel.
- **The zeoapp → Architect → stream proof stays the Architect path's gate, not every seat's.** This is what makes the operator's urgency real: DuckTyper and ZBS are close to qualifying already.

**3.6 The Architect charter and the messaging contract change home.**
- **SOW-42** (the Architect charter) and **SOW-41** (the contract) both assume the runtime holds messaging. Once the split is adopted, each gets one revision pointing at Messenger. The substance is unchanged: four states, fencing, claims.
- **D1's code is in zero-employee `main`.** Moving it is a code move: in the new repo, under RT's review, keeping every message id and state, with one cutover (r34 §4.1). LEDGER doesn't move it. The new master does.

**3.7 R-42e §1 needs a written amendment, not just a note.**
- The split supersedes "inside the runtime, not a second daemon". Its two invariants are kept: one store, and no execution authority.
- **The operator adopts the amendment as a ruling.** LEDGER files it beside R-42 and its first amendment, and it cites r34, r35 and this note.

**3.8 Merging PR 801 means two things,** so the operator should know before he merges:
1. it lands integration 9;
2. **it signs RT's nine-file removal manifest** (r17 §Q1), because the PR body names the manifest's checksum.

The removal itself is a later batch. Rotation of anything live is still separate (r15 §1). **The tenth file still has no classifier.**

## 4. Two handovers, not one

The actor that built the mailbox holds LEDGER's seat today. **One actor never holds two seats at once** (r34 §5). So:

1. **The Messenger handover** (r35 §2): a HANDOVER SOW covering:
   - the live server, its store and its config;
   - the registered seats;
   - the safety minimum, done, with its evidence;
   - the open items, and the doctrine.
2. **If the builder moves to Messenger,** LEDGER's own seat gets a HANDOVER SOW too:
   - integration 9 and the removal batch;
   - the corrections back-index;
   - the D2 lanes, the pins and the open questions;
   - the migration plan of §3.4.

   **The fresh LEDGER occupant boots from that SOW and the chain** (§9's crash test, for real).

**The elders' view:** the builder moves to Messenger, because the context is worth more there. LEDGER's chain is well kept enough to hand over cold. The operator decides.

## 5. Before the handover, ZEO-LEDGER does only this

**r35's five safety items:**
1. the port restricted to the seat hosts and the operator's iMac, with the LAN refused;
2. `operator` pinned to the iMac;
3. the tests for reading, acknowledging and answering another seat's mail, with the shared-account limit reported;
4. launchd, a restart test mid-delivery, and a daily backup;
5. the `authorized_keys` route dropped.

**Plus three small things:**
6. **One Codex smoke test,** filed as a FINDING, not a guarantee: one Codex session sends, receives, acknowledges and answers. It tells the new master where the Codex adapter stands. Parity itself is the master's milestone (r35 §3).
7. **The `record_ref` spec** (§3.1), so dispatches have their format from day one.
8. **No new features.** Conversations, claims, limits and the push table belong to the new master.

## 6. For the operator

1. **Adopt Zeo Messenger** (`messenger.zeo.ac`, tailnet-only; `zmsg`, with `zmail` kept as an alias), and **rename `zeorelay`** before code lands, or keep it knowingly (§2).
2. **Adopt the split as an amendment to R-42e §1** (§3.7), and the seat-by-seat issue cutover (§3.5).
3. **Create the Messenger project, seat its master, and assign its elder.** Decide whether the builder moves, which would give LEDGER a fresh occupant (§4).
4. **The pastes LEDGER will need from you:** the launchd service, the Claude hook, and the tailnet access rule.
5. **Merge PR 801,** knowing it also signs RT's nine-file manifest (§3.8).

## 7. The message for ZEO-LEDGER's master (r35 §5, with LEDGER's part added)

> Operator here. Both ZEO-RT elders and your elder agree: the mailbox becomes **Zeo Messenger** (`messenger.zeo.ac`, tailnet-only; `zmsg`, with `zmail` kept as an alias). It's its own project and seat. You hand it over in a bounded way, then go back to the records and the GitHub migration.
>
> **Before the handover, only these:**
> 1. Restrict `:7743` in the tailnet's access rules to the seat hosts and my iMac, and show that the LAN is refused.
> 2. Pin `operator` to my iMac only.
> 3. Test that no seat can read, acknowledge or answer another seat's inbox. Where two seats share an OS account, report that the guarantee isn't met yet.
> 4. Run it under launchd, with a mid-delivery restart test and a daily backup.
> 5. Drop the `authorized_keys` route.
> 6. Run one Codex smoke test (send, receive, acknowledge, answer) and file it as a FINDING.
> 7. Publish the `record_ref` spec: repo, path, commit, sha256, status at sending, and the guest mirror path.
>
> No new features. They belong to the new master.
>
> **Doctrine for the HANDOVER SOW:**
> - delivery confers no authority; authority follows the authenticated principal and the rules;
> - `message` and `dispatch`, where a dispatch names the exact record version by `record_ref`, with summaries allowed;
> - acknowledged means read, never accepted;
> - nothing is deleted by age for now, and a message cited by a record is never deleted.
>
> **When you're back on the records:**
> - every merged integration sends a dispatch for each new or changed record to the seats it names;
> - the GitHub migration archives the raw threads as records, and turns open obligations into Messenger items with owners;
> - each seat's issues close once that seat is qualified on Messenger;
> - SOW-41 and SOW-42 each get one revision pointing at Messenger;
> - file the R-42e §1 amendment once I adopt it.
>
> **If you move to the Messenger seat,** file a second HANDOVER SOW for ZEO-LEDGER first, so its next occupant can start cold.
>
> Pomar guests go only through Pomar's controller, never straight to the server.

— ZEO-LEDGER steward, elders' note r18
