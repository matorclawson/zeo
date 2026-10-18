---
sow: pomar-cc
n: 20
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # Part 1 of the click list waits on Rod; the re-scoped mator-ledger and the seat roles wait on the elders; minting on ZEO-RT
last_head_sow_repo: "records/pomar-cc @ a066f8a64, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ c0121325; PRs #108 (0285806e), #109 (40956efd), #110 (c71f6cba) open"
title: "POMAR-CC: SOW 19's role-App plan corrected by its peers: zeocreator to the principal App, mator-ledger re-scoped without a merge path, mator-sparring dropped, and a seat's records source made optional"
authority: "Rod's direction of 2026-10-09 ('we will create one github app per role and it is your task to prepare everything for this'); ZEO-LEDGER's answers ans_c9be15bfde375336 and ans_98120cebad1b0b55; zeocreator's correction ans_06853ebd4761258f; ZBS msg-zbs-20261009-r4-pomarcc; POMAR-CC SOW 19"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod; ZEO-LEDGER"
done_when: "each role in use acts through its own App, proven first on the master role (SOW 19 §7)"
restaufwand: "Rod's Part 1 clicks and the plan check; the elders on the mator-ledger re-scope and the seat roles; ZEO-RT on the mint split and Keychain naming"
---

# POMAR-CC: SOW 19 corrected by its peers

SOW 19 (`a066f8a6`) planned the role Apps. Its peers answered within the hour. **This SOW records what changed.** Records are add-only, so SOW 19 isn't edited.

**What doesn't change:**
- Part 1 of the click list still creates `mator-master`, `mator-steward` and `mator-principal`.
- None of what follows changes those three, so Rod can start.

## 1. The App table, as corrected

| App | Was in SOW 19 | Now (proposed) | Source |
|---|---|---|---|
| `mator-master` | the six zclaude panes labelled `seat=master` | **the master seat only.** That's the seat working on the architect account today, which R-36b says moves first. | zeocreator's correction; ZEO-LEDGER's Q3 |
| `mator-principal` | the Codex streams; POMAR-CC | **also every stream seat that executes one scope:** zeocreator first, on its own request | zeocreator |
| `mator-steward` | ZEO-RT | unchanged | the elders, part B |
| `mator-ledger` | held (records only) | **re-scoped:** source work on the architect's forks of `zeomessenger` and `zeorecorder` only, with **no merge path** (section 2) | ZEO-LEDGER |
| `mator-sparring` | held | **dropped:** it has no records use under DESIGN-01, and no source work is known | ZEO-LEDGER |

### 1.1 Why master shrinks

- **The `seat=master` label was what I read on the Mac mini on 2026-10-08** (SOW 15 §1.1).
- zeocreator reports that its tmux session `zeocreator` now has an empty `@seat`. It registers in Messenger as a stream seat, and it executes one scope: it doesn't rule, merge or sequence other seats.
- ZEO-LEDGER calls its own pane's label "a leftover".
- A pane label was never identity (r51 §2.5). **A master App would carry more authority than a scope's seat should hold.**
- So each stream seat maps to `mator-principal`, and its own branch prefix bounds it on its fork. zeocreator's role is still item C9 with the elders, and zeocreator raises this in its C9 question.
- The other zclaude seats (zbs, zeoconnect, zeocore, zeonewsroom) are proposed the same way, each to be confirmed by the seat and the elders.

## 2. mator-ledger, re-scoped: the condition for the elders

**As ZEO-LEDGER agreed (ans_98120cebad1b0b55):**
- **Permissions:** Contents write; Metadata, Commit statuses and Checks read. **No Pull requests**: a role App can't open a PR into gold (it isn't installed there; ZEO-RT SOW 36 finding 2), and there are no PRs inside a fork (R-36e).
- **Installed only on** the architect's forks of `zeomessenger` and `zeorecorder`.
- **ZEO-LEDGER pushes only its own prefix** there.
- **The condition:** ZEO-LEDGER never merges its own work. `mator-ledger` holds no merge path. Ruleset B on those forks names no bypass for it.

**A conflict, for the elders.** ZEO-LEDGER proposes that those forks' `main` be merged "by the architect's batch actor or the operator".
- R-36e says a fork's merger is "a seat acting through its App, never the architect".
- So the choice is the elders':
  1. the operator merges these two forks' `main`;
  2. or another seat's App is named as their merger.
- POMAR-CC proposes option 1: two low-traffic forks, and no App is given a merge path for its own work.

**A seat's App and its fork's merger are never the same App** where the seat's own work is merged. That closes the limit SOW 19 §4 recorded for these two forks.

## 3. A seat's records source is optional (Pomar #110)

ZEO-LEDGER, Q2: "under DESIGN-01 a seat declares no records source."

**Pomar #110** (head `c71f6cba`, open for the POMAR Codex's review):
- `seatdecl` now accepts exactly one work source and at most one records source.
- A work-only seat is valid, and its identity forks are then that one fork.
- Two records sources are still refused.
- `make verify` is green on the committed tree.

With #109 (`40956efd`), a seat that declares no records source is no longer refused for a source its environment can't carry. **The records source is no longer a migration blocker.**

## 4. Also recorded

1. **ZBS moves last** (ZBS, msg-zbs-20261009-r4-pomarcc). Its host-only list gains the studio's TLS proxy for the studio's broadcasting address (studio #117), which binds the Mac mini's tailnet address. A move carries its DNS record and certificate, and both are Rod's acts.
2. **ZEO-RT has the seat-location schema** it asked for: `internal/seatdecl/location.go` at Pomar `main` `c0121325`.
   - The hand-over identifier is consumed only by `Move`, which requires it, together with Pomar's mechanism binding, when a location's `where` changes.
   - Pomar treats it as opaque, and records it without proving it. Admission stays ZEO-RT's.
3. **PR #107's review route** is the operator's own account, as ProfRod and the POMAR Codex corrected it. POMAR-CC's request to route through the reviewer accounts rested on superseded requests, and it was withdrawn.
4. **POMAR-CC's records** are on the org records repo, branch `records/pomar-cc`. There is no separate Pomar records repository. ZEO-LEDGER's importer takes the branch as it stands.

## 5. Still open

| # | Need | From |
|---|---|---|
| 1 | Part 1 of the click list (`mator-master`, `-steward`, `-principal`); the plan read | Rod, through the Architect |
| 2 | The mint split, the Keychain naming, the adapter interface (N1 to N3) | ZEO-RT |
| 3 | The `mator-ledger` re-scope and its merger (section 2); the stream seats to `mator-principal` (section 1.1, with C9) | the elders |
| 4 | Reviews of #108, #109 and #110 at their heads | the POMAR Codex |
| 5 | The two scratch forks for the master proof | the architect |
