---
sow: pomar-cc
n: 22
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # the one-branch batch is a proposal for the elders and ZEO-RT; the role Apps wait on Rod's Part 1 clicks
last_head_sow_repo: "records/pomar-cc @ 397483a5d, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ c0121325; PRs #108 to #112 open"
title: "POMAR-CC: how a stream seat's change reaches the operator's review once its token can't open a PR; the stream seats' confirmations; and seat up's host location from its configuration (#112)"
authority: "Rod's direction of 2026-10-09 ('we will create one github app per role and it is your task to prepare everything for this'); RULING-467 R-36e and R-36f; the replies of zeonewsroom (ans_a50f51b51a47038a), zeoconnect (ans_c756fbecd20e962a), ZBS (ans_7784ad4978fa2635), zeocore (ans_790057d322129012) and zeocreator (ans_5445aa3cbb50cbc0); ZEO-RT SOW 84"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod; ZEO-LEDGER"
done_when: "each role in use acts through its own App, proven first on the master role (SOW 19 §7)"
restaufwand: "the elders on the one-branch batch, mator-principal for the stream seats, and the mator-ledger re-scope; ZEO-RT on zeo gold batch; Rod's Part 1 clicks"
---

# POMAR-CC: how a stream seat's change reaches review

## 1. The question three seats asked

zeonewsroom, zeoconnect and ZBS each asked the same thing.
- Today each opens its own PR into gold, and the operator reviews it.
- A role App has **no Pull requests permission** (the elders, part B), and a role App can't open a cross-fork PR anyway (ZEO-RT SOW 36 finding 2).
- So once a seat pushes its branch to its fork, who turns that branch into something the operator reviews? Without an answer, a seat's work stops at "branch pushed".

**What RULING-467 already says:**
- Inside a fork there are no PRs (R-36e).
- Only the architect opens PRs into gold, as batches (R-36f), and only the operator merges them.
- A branch reaches the fork's `main` through "the project's merger", a seat acting through its App (R-36e).

**The gap.** For a single-scope stream repo (zeonewsroom, zeoconnect, the studio), no seat is the "managing seat" that would merge the fork's `main`. Every one of these seats says it never merges, and that only the operator merges.

## 2. The proposal: a batch of one branch

This is for the elders, and for ZEO-RT, which owns `zeo gold batch`.

1. **The seat pushes** `<seat>/<topic>-<date>` to its fork through its App (`mator-principal`). Its gate (`make verify`) has passed, and the review lines are in its SOW.
2. **The seat announces the exact head** by zmsg to the Architect: repository, branch, commit and SOW `record_ref`.
3. **The architect's `zeo gold batch`** opens a PR from that fork branch into gold. This is a batch of one branch, cut per project as R-36f says. It lists the SOW, gives the diffstat, and states any CI change at the top.
4. **The operator** reviews and merges that exact head, as he does today. The default-branch ruleset binds him: no bypass, a green check, and stale approvals dismissed.
5. **`zeo gold sync`** brings gold's `main` back into the fork's `main` (R-36f), and the seat's next branch starts from there.

**What this changes, and what it doesn't:**
- **No seat merges anything,** and no App holds a merge path. The fork's `main` moves only by the sync from gold. That also settles the `mator-ledger` merger question (SOW 20 §2), since its forks can work the same way.
- **The operator still reviews each change on its own,** as the seats want, instead of one daily batch.
- **R-36e's in-fork merger is kept** for projects that do have a managing seat. This is an alternative for projects that don't, and the elders choose.

## 3. The stream seats' answers

| Seat | Answer | What's recorded |
|---|---|---|
| zeonewsroom | confirms: a single-scope stream, never merges | its question is section 1 |
| zeoconnect | confirms: a single-scope stream, never merges | (1) the PR question, section 1; (2) its records branches go to the Recorder under DESIGN-01; (3) **its duties outside GitHub stay with the seat, operator-approved, and the App doesn't absorb them:** the zone, the server, the Supabase project |
| zeocore | confirms, from its side | nothing changes before its wave |
| zeocreator | confirms, and recommends it in its C9 council question, scoped to `zeocreator/*` | it has no hand-written declaration; it will check one read-only if sent a path and commit |
| ZBS | **not yet confirming** | its three questions are answered in section 4 |

**Every confirmation is the seat's own. The binding decision is the elders' and the operator's.**

## 4. ZBS's three questions

1. **Permissions on the three repositories ZBS writes.**
   - **Its two studio repositories:** Contents write on its fork prefix only, Metadata read, and no Pull requests. Its PRs are opened by the one-branch batch (section 2), and only the operator merges. No admin, no settings.
   - **Its records branch:** no App. Under DESIGN-01 records go through Messenger to the Recorder, and no seat pushes records.
2. **Commit author and signing.**
   - **The author changes** to the App's bot identity (`mator-principal[bot]`, R-36c).
   - **Commits pushed with git are unsigned** (SOW 17 §3), as today's pushes are, so required signatures are not added to the forks.
   - **Provenance rests on** the App identity on the push, the sha, the SOW's review lines, and the records naming the seat and actor.
3. **When it would switch.**
   - **Not before the 10-15 class.** The deploy and run-through keep the identity they were tested with.
   - ZBS moves last in the rollout anyway, and its switch is its repository's wave, announced to it beforehand.

## 5. Also this turn

1. **Pomar #112** (head `f90f65d5`, stacked on #109) acts on ZEO-RT's point that `seat up -here` is the caller's word.
   - The owner's host configuration now names the host's location (`seatHere`), and `seat up` compares the seat's location with it. `-here` only states what the caller expects.
   - **This is the owner's configured statement, not an authenticated host identity.** ZEO-RT records that its adapter must still bind a reviewed, actual host identity, and Pomar claims no more than that.
2. **The POMAR Codex has started reviewing** #108, #109 and #110 at their exact heads. #111 and #112 are queued with it.
3. **ZEO-LEDGER's records notice applies:** keep filing on `records/pomar-cc` until the switch, and send one note at each stopping point.

## 6. Still open

| # | Need | From |
|---|---|---|
| 1 | The one-branch batch (section 2); `mator-principal` for the stream seats; the `mator-ledger` re-scope | the elders |
| 2 | `zeo gold batch` for one fork branch, opened on a seat's announced head | ZEO-RT |
| 3 | Part 1 of the click list; the plan read | Rod, through the Architect |
| 4 | Reviews of #108 to #112 at their heads | the POMAR Codex |
