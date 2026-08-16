---
sow: quackverse-track-C
project: quackverse
rev: 7
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 6
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: 2ae98d4
last_head_work_repo: 9ad2441
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'fs-result-linter-coordination' projects/quackverse/sow/track-c/quackverse-track-C-SOW-6-trackc-tier1-linters.md → hit at lines 36 and 55; grep -n 'monorepo-import-graph' projects/quackverse/sow/track-c/quackverse-track-C-SOW-6-trackc-tier1-linters.md → hit at line 50; find . -type d -iname '*fs-result-linter*' -o -type d -iname '*monorepo-import*' → zero directories (neither charter ever spawned as its own stream)"
    gate: "none — recon citation re-grep, not a project verify gate"
genre: sow
---

# RECON — quackverse-track-C chain archaeology (RULING-241)

**Chain read: 6 files, birth order established by `git log --diff-filter=A --format='%h %ad %s'
--date=short` per file (with `--follow` to defeat the 2026-08-09 mass schema-migration commit
that flattens all six to one add-commit if read naively):** `SOW-TrackC-tier1-linters-Rev1.md`
(3bef605, 2026-07-10) → `quackverse-track-C-SOW-2-...md` (schema-migrated from Rev1 at commit
20640d8, same day) → `SOW-3` (6f82b26, 2026-07-10) → `SOW-4` (7e207b1, 2026-07-11) → `SOW-5`
(70ef102, 2026-07-11) → `SOW-6` (fdcaecf, 2026-07-13). Filename numeric order matches true birth
order exactly. All 6 read to EOF this session.

This stream is board-visible (`zeo --board`: `quackverse quackverse-track-C 6 CLOSEOUT
2026-07-11`), RESTING — **not dark, not closed by this recon.** This is read-only archaeology; it
changes nothing and files no stub.

**Inbox / diary.** `zeo --inbox quackverse-track-C`: 0 truly open, 0 answered-by-ruling, 1
resolved (SOW-3 `<- ruling: RULING-070`), 0 by-supersession. `learnings/quackverse-track-C/`
(fleet-wide root) does not exist on disk (checked, absent) — this recon files the stream's first
diary entry below (§3b findings are doctrine-shaped).

## 3a. DoD as first stated, and what the last rev claims

- **First stated** (`SOW-TrackC-tier1-linters-Rev1.md:5`): "the Tier-1 directional + hygiene
  linters are wired into `make verify-full` — HARD on the safe rules (fail with `file:line`, pass
  clean on the current tree), and the `.success/.data` linter present but NON-BLOCKING until
  Track A lands." Unchanged in substance through Rev2/SOW-3 (`quackverse-track-C-SOW-3...md:109`).
- **Last rev's claim** (`quackverse-track-C-SOW-6...md:65-68`): "**Work:** COMPLETE. Merged
  `feat/7` @ `2646c6c6`; migration audit 4/0... **Stream C:** OFFLINE." The HARD-now bundle (4
  directional/hygiene claims) is `SHIPPED` throughout SOW-4/5/6 with fire-proven checks
  (add-violation → RED `file:line` → remove → clean). The one deliverable named in the ORIGINAL
  DoD as "present but non-blocking" — the `.success/.data` linter — is **not** present at
  closeout: SOW-6's own ledger (`quackverse-track-C-SOW-6...md:33-36`) carries it `state: HELD`
  with `commit: none`, "HELD→CHARTERED-FORWARD to a fresh session... NOT resumed by this stream."
  So the literal Rev-1 DoD ("present but non-blocking") is not what shipped — what shipped is "not
  built, deferred to a charter that does not yet exist" (see 3b/3e).

## 3b. Dropped ideas (raised then absent from a later rev, or routed and never chartered)

Three ideas were raised as HARD-now scope or as explicit reclassifications, then routed to a named
follow-on charter — and none of the three charters were ever spawned as their own stream, as of
this reading (2026-08-16, five weeks after Track C's closeout):

- **`.success`/`.data` (success-data) linter, chartered to `fs-result-linter-coordination`.**
  Raised as HARD-now-adjacent in Rev1 (`SOW-TrackC-tier1-linters-Rev1.md:30-31`), carried `HELD`
  through SOW-2/3/4/5, then at closeout named its successor by name: "chartered to a fresh session
  — `fs-result-linter-coordination`, a small A2+C mini-relay" (`quackverse-track-C-SOW-6...md:55`,
  also the ledger check at line 36). **Grep for that exact name across the whole corpus**
  (`grep -rln "fs-result-linter-coordination" .`) hits only 4 files: this chain's own SOW-6, plus
  three OTHER streams that each *mention* it as a queued/deferred destination but never as a
  spawned stream — `projects/quackverse/sow/track-a/quackverse-track-A-SOW-22...md:33,82` (defers
  `REMOVE-HASDATA-TYPE` to it, "Master owns the charter + trigger"), `projects/quackverse/sow/
  track-b/quackverse-track-B-SOW-01...md:40` (same phrase), and `projects/quackverse/sow/
  repo-hygiene/quackverse-repo-hygiene-SOW-32...md:76` (2026-07-19, lists it under "Queued charters
  (recorded, not spawned)... carried from prior revs / Master's queue"). `find . -type d -iname
  '*fs-result-linter*'` → zero directories. The idea is named by four independent streams and
  chartered by none.
- **producer↛consumer directional contract, routed to a "monorepo-import-graph linter charter."**
  Raised HARD-now in Rev1/SOW-2 (`SOW-TrackC-tier1-linters-Rev1.md:26`,
  `quackverse-track-C-SOW-2...md:63`: "producer packages (quackcore/quackintegrations/
  quackplugins) do-not-import consumer code"). SOW-4 recon found it can't be expressed inside a
  single-`work_repo` and reclassified it: "routed to whatever linter owns the monorepo import
  graph" (`quackverse-track-C-SOW-4...md:71`). Reaffirmed by name in SOW-5
  (`quackverse-track-C-SOW-5...md:75`, "routed to a `monorepo-import-graph` linter charter") and
  SOW-6 (`quackverse-track-C-SOW-6...md:50`). `grep -rln "monorepo-import-graph" .` hits **only**
  these two track-c files (SOW-5, SOW-6) — no other stream in the corpus ever picks up the name,
  and `find . -type d -iname '*monorepo-import*'` → zero directories.
- **"nothing imports a Tool" (global/broad form), named a "Tier-2 candidate."** The HARD-now
  bundle's blanket form ("nothing imports a Tool") false-fired on tools' own submodule imports;
  SOW-4 shipped only the enforceable narrow core and flagged the broad form as needing "an
  allowlist/independence design" (`quackverse-track-C-SOW-4...md:73`, not yet named "Tier-2" at
  this point). SOW-5 gives it the name: "→ Tier-2 candidate (not chartered now — building it now
  would be the cathedral)" (`quackverse-track-C-SOW-5...md:75`), restated verbatim in SOW-6
  (`quackverse-track-C-SOW-6...md:52`). `grep -rn "Tier-2" projects/quackverse/` (excluding
  track-c itself) → zero hits anywhere else in the project. No Tier-2 linter charter exists.

## 3c. Claims asserted without a check

- **Durability of the pushed branch, tacked onto a different claim's check.** SOW-5's
  `directional-import-contracts` ledger check ends with "Durable: origin/feat/tier1-linters
  contains a3f0e10f" (`quackverse-track-C-SOW-5...md:32`) — this sentence is prose appended to the
  arch-check fire-proof, not itself a runnable command (no `git branch -r --contains` /
  `git log origin/... | grep` shown). The arch-check portion of that check is behaviorally proven;
  the durability portion is asserted.
- **The merge landing itself, inside a check that only re-proves the contracts.** SOW-6's sole
  ledger claim states "MERGED at 2646c6c6" as its opening clause
  (`quackverse-track-C-SOW-6...md:31-32`), then the check that follows only re-runs
  `make arch-check` against the post-merge tree (proving the 4 contracts hold, not that
  `2646c6c6` is actually reachable from `origin/feat/7` or trunk). No `git merge-base
  --is-ancestor` / `git log --oneline feat/7 | grep 2646c6c6` (or equivalent) appears anywhere in
  this chain to independently verify the merge landed.
- **SOW-chain durability itself, left as an open, unconfirmed dependency at final CLOSEOUT.**
  SOW-6's own final disposition names this explicitly rather than hiding it: "SOW chain Rev 1–6 on
  sows-repo `main`... an **operator sows-repo push** makes the chain records durable (not C's to
  action)" (`quackverse-track-C-SOW-6...md:66`). This is an honest admission, not a silent gap —
  but it means the chain's own committed-to-origin status was never confirmed inside the chain
  itself.

## 3d. Open questions answered in prose

- **SOW-3's three Master questions** (`quackverse-track-C-SOW-3...md:87-89`: (1) approve
  `import-linter` now? (2) approve `ast-grep-cli` now or hold? (3) `.[dev]` extras or a dedicated
  `.[lint]` extra?) are answered **in SOW-4's prose**, not by a citable ruling document: "Rev 3 was
  `RULING-REQUESTED`; Master ruled (import-linter approved into `.[lint]`; ast-grep HELD pending
  proof; zero-dep work GO)" (`quackverse-track-C-SOW-4...md:56`), corroborated by the as-built
  `.[lint]` extra landing at `quackverse-track-C-SOW-4...md:60`. **This prose answer is NOT the
  same event as the ruling that formally closes SOW-3's board row.** `zeo --inbox
  quackverse-track-C` reports SOW-3 `RESOLVED <- ruling: RULING-070`, but RULING-070 (filed
  2026-07-23, quackverse-scoped) is dated **12 days after** SOW-4's 2026-07-11 prose answer, and
  its own §4 states plainly it does NOT adjudicate content: "§2 and §3 close BOARD ROWS on
  terminal-state ground... They do **not** adjudicate whatever those requests contained... If
  either held a durable DOCTRINE question... that question is not answered here"
  (`projects/quackverse/ruling/RULING-070-track-streams-questions-disposed.md`, §4). So the actual
  three-question fork is answered only in SOW-4's prose, never in a ruling — RULING-070 later
  closed the board row on terminal-state grounds alone, explicitly disclaiming that it settled the
  question's substance.

## 3e. Blocked / deferred items, and whether a ruling landed

- **The §8 dependency ruling request (SOW-3).** Per `zeo --inbox quackverse-track-C`: RESOLVED via
  `RULING-070`, but per 3d above, that ruling closes the row on terminal-state ("stream is
  offline") grounds only — the content (import-linter yes / ast-grep hold / `.[lint]` extra) was
  settled in SOW-4's prose weeks earlier, never in a ruling of its own.
- **`.success`/`.data` linter → `fs-result-linter-coordination`.** HELD with a named successor
  charter (`quackverse-track-C-SOW-6...md:36,54-58`); per 3b, that charter has never spawned as of
  2026-08-16, despite being named by four independent streams (track-C, track-A SOW-22, track-B
  SOW-01, repo-hygiene SOW-32) over a month-plus span.
- **producer↛consumer → "monorepo-import-graph" linter charter.** Per 3b, never spawned; the name
  appears only inside track-C's own chain.
- **"nothing imports a Tool" broad form → "Tier-2 candidate."** Per 3b, never chartered; zero
  mentions elsewhere in the project.
- **sows-repo push durability (Rev 3/4/5/6 unpushed on `main` at filing time).** Deferred to "an
  operator sows-repo push" (`quackverse-track-C-SOW-5...md:79`, restated
  `quackverse-track-C-SOW-6...md:66`) — no ruling; the chain never records confirmation this
  happened, though the files are now readable on `origin/main` today (this recon's own boot
  confirms `main @2ae98d4` contains them), so the dependency was eventually satisfied by *someone*,
  untracked by name in this chain.

— quackverse-track-C-archaeology Claude, 2026-08-16
