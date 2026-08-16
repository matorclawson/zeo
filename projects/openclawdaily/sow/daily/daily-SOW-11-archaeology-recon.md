---
sow: daily
project: openclawdaily
rev: a
n: 11
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8bbebf5
last_head_work_repo: 8bbebf5
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Approval requested' projects/openclawdaily/sow/daily/daily-SOW-2-sow-followup-main-layout-and-closeout-rev1.md → hit at line 37"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — daily (openclawdaily) chain archaeology (RULING-241)

**Chain read: 10 files, all to EOF this session.** No frontmatter anywhere — pre-schema
throughout. Genre-first (RULING-098): every body records work-state (kanban boards, format
specs, stream handoffs, a SOW requesting adjudication) — all 10 ARE SOWs, cited like schema-era
files.

**Birth order — filenames LIE, confirmed three times over.** `git log --diff-filter=A` on the
files as they sit in `projects/openclawdaily/sow/daily/` returns the identical single commit
`38b100c` ("migrating sows to latest schema") for all 10 — a mass rename, no ordering signal.
Following the renames back (`git show -M --summary`) finds each file was renamed twice more,
through `9ea53bc` ("restructure...under projects/") and `869c729` ("restructuring repo"), to its
true original name/path. At THAT layer git gives two real commits: `a67bf03` (2026-07-05
22:33 -07:00, "adding sows for openclaw daily") added 7 files, `98599dd` (2026-07-06 00:02 -07:00,
"adding various sows") added the other 3 — still commit-level, not file-level, ordering. Content
resolves the rest: cross-references between the files place them in an order that does **not**
match either the git-commit grouping or the filename numbers 1–10. True order, established by
content (citations below):

1. `daily-SOW-10-production-kanban.md` (no rev suffix — the origin document; spawns S1/S2/E1/E2)
2. `daily-SOW-7-format-spec-v1.md` ("the S2 deliverable" that SOW-10 asked for, SOW-7:1)
3. `daily-SOW-8-format-spec-v2.md` ("v2, supersedes v1", SOW-8:3)
4. `daily-SOW-9-production-kanban-rev2.md` ("Rev 2, supersedes Rev 1"; cites Format Spec v2 as
   already DONE, SOW-9:3, and only then launches E1/E2 with directives)
5. `daily-SOW-5-sow-katex-equation-overflow-rev1.md` (filed mid-E2-work: "5 of 7 templates
   recomposed, committed a56af679..6943a9e7", SOW-5:6 — a subset of E2's eventual full 11-commit
   range)
6. `daily-SOW-6-authoring-note-wide-equations-rev1.md` ("Ruling origin: E2-SOW-KaTeX-Equation-
   Overflow-Rev1.md (option A + C)", SOW-6:3 — postdates SOW-5's decision)
7. `daily-SOW-3-handoff-hud-layout-rev1.md` ("Status: DONE"; cites the authoring note by name for
   the committed convention, SOW-3:15 — postdates SOW-6)
8. `daily-SOW-4-handoff-hud-layout-rev2.md` ("Supersedes Rev 1... merged at cd3a171e", SOW-4:3-4)
9. `daily-SOW-1-handoff-tweet-card-dual-render-rev2.md` (explicitly "re-verified in E2's merged
   shell", SOW-1:8 — postdates E2's merge recorded in SOW-4)
10. `daily-SOW-2-sow-followup-main-layout-and-closeout-rev1.md` ("Base: merged feat/54-arxiv @
    412c61d0"; "E1 (3 commits) and E2 merged into arxiv", SOW-2:3,7 — postdates SOW-1, which was
    itself still pre-merge, "Awaiting master-claude review", SOW-1:13)

So the true sequence is **10, 7, 8, 9, 5, 6, 3, 4, 1, 2** — the numeric filenames read almost
backwards from true chronology for the second half of the chain (E1's own "Rev 2" handoff, filed
as `SOW-1`, is in fact the 9th of 10 documents written).

**Inbox / diary.** `zeo --inbox daily`: 0 open, 0 answered-by-ruling, 0 resolved, 0
by-supersession — confirmed by direct grep, no `RULING-` string appears anywhere in any of the
10 files. `learnings/daily/` does not exist on disk (checked, absent).

## 3a. DoD as first stated, and what the last rev claims

- SOW-10 (origin) states the DoD in its own words: "this board exists to ship the **first
  issue**, then make issues repeatable" (SOW-10:3), with the critical path stated as "S1+S2+E1+E2
  → P1" (SOW-10:32) and P1 defined as "produce the first OpenCLAW Daily by hand" (SOW-10:66),
  closing the buffer "0→1" (SOW-10:69).
- The chain's last word, SOW-2, is an E1 stream's request for adjudication on a rendering defect
  and a further handoff revision — it never mentions P1, "issue #1", or "shipped" anywhere in its
  39 lines. Grepped: `grep -n "issue #1\|Issue #1\|shipped\|first issue" daily-SOW-1-*.md
  daily-SOW-2-*.md daily-SOW-3-*.md daily-SOW-4-*.md` → **zero hits across all four E1/E2
  handoff/follow-up documents.** The entire second half of the chain (SOW-5,6,3,4,1,2 — the
  E1/E2 engineering work) never once returns to P1 or issue #1: the DoD stated at origin (SOW-10)
  is not claimed met, not claimed missed, simply never revisited after the engineering streams
  begin. E1's own DoD ("ONE canonical fixture tweet... renders correctly BOTH ways", SOW-1:15-16)
  and E2's own DoD ("HUD reads clearly on mobile... operator-judged", SOW-3:3) are each claimed
  met — but those are sub-stream DoDs, not the board's DoD (shipping issue #1).
- The chain terminates on an unanswered request: SOW-2:37-39 asks Master for approval on three
  items and states "E1 executes nothing until ruled." No SOW-3 (in true chronological terms, i.e.
  no 11th document existed before this archaeology pass) ever recorded that ruling landing.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

- **The "4 posts/day" cadence (SOW-10:3, SOW-7:60) was NOT silently dropped** — flagging this
  explicitly because it looks like a drop candidate at first read. SOW-8:3 explicitly revises it
  to "6 posts/day... interest-graph distribution" with a stated rationale, and SOW-9:3,84,147
  carries the "6" figure forward consistently. This is a tracked revision, not a disappearance —
  recorded here so a future reader doesn't re-flag it.
- **Option B (fix `Equation.maxWidth` in `episode-visuals`) and the TheoremBox internal-sizing
  fix, chartered together as "micro-stream B"** (SOW-3:31 "IS the brief for micro-stream B";
  SOW-6:24-25 "chartered for fix in the post-streams micro-stream B"; SOW-3:29 "Master Ruling 3:
  fix is width-proportional internals... rides with micro-stream B") — never appears again after
  SOW-6. Grepped: `grep -rln "micro-stream B" projects/openclawdaily/` → only SOW-3 and SOW-6.
  `grep -rln "micro-stream B" .` (whole repo) → the same two files plus one unrelated DuckTyper
  platform doc. No `micro-stream B` SOW was ever filed under `projects/openclawdaily/`.
- **"Master Ruling 3"** (SOW-3:29, the TheoremBox width-proportional-internals decision) is cited
  by name but resolves to nothing: `find . -iname "*RULING-003*" -o -iname "*RULING-3-*"` finds
  only `projects/ducktyper/ruling/RULING-003-class-a-audit-f2.md` — an unrelated DuckTyper
  ruling. "Master Ruling 3" here is an informal in-relay decision number, not a citable
  `RULING-NNN` document; it does not resolve and is never referenced again after SOW-3.
- **"Baseline burn-down" (E2's stated next assignment)** — "Next assignment per master: baseline
  burn-down (SOW to follow)" (SOW-4:41-42), tied to warts #1/#2 (the pre-existing `@sa/studio`
  test-collection and flaky-eviction failures, SOW-3:26-28). No such SOW ever landed under
  `projects/openclawdaily/`: `find projects/openclawdaily -type f` lists exactly the 10 files in
  this chain, nothing more. (The phrase "baseline burn-down" does recur in several
  `projects/ducktyper/sow/master/` and `projects/ducktyper/sow/platform/` documents — a different
  project's chain; whether that is the same promised follow-up is outside this stream's dir and
  not asserted here.)

## 3c. Claims asserted without a check

- SOW-3:26 ("`@sa/studio` voice-loader.test.ts fails collection on clean feat/54-arxiv — blocks
  green verify-full for ALL streams") — asserted as a wart, no repro command or log excerpt
  pasted in the chain.
- SOW-1:52-56 ("Render verdict (operator eyes, mobile size): HUD frame vs newsletter PNG — wrap
  points agree...") is a legitimate perceptual verdict per doctrine (render is the verdict for
  visual work) — not flagged as a gap, noted here only so the DoD claim on SOW-1:15-16 ("DoD
  met") is traceable to this specific verification line.
- SOW-2:5-8 asserts "Merge integrity VERIFIED: diffstat E2-tip → merged arxiv over
  templates/+brand/ = 283 insertions, 0 deletions, 0 modifications" — the diffstat numbers
  themselves are pasted as a claim in the SOW body; no command is shown that produced them (a
  `git diff --stat` invocation is implied, not quoted).
- The origin kanban's central architectural claim — "the tweet-design is ONE source that renders
  two ways" (SOW-10:7) — is only closed out as verified in SOW-1 (E1's own Rev-2 handoff,
  DoD-met), a document authored by the same stream that built it, cross-checked against the
  board's DoD only by the operator's render-eyes (3c does not fault this; RULING-241's own
  method treats a render-verdict as sufficient for visual claims — recorded for completeness).

## 3d. Open questions answered in prose

- SOW-5 (§4, SOW-5:105-113) poses three explicit numbered questions to Master ("1. Approve A...
  2. Is B chartered...? 3. TheoremBox internal sizes: charter alongside B, or accept?"). None of
  the three is answered by a filed ruling — grepped, no `RULING-` string in this chain. Question
  1 IS answered in prose, by way of SOW-6 existing at all (SOW-6:3, "Ruling origin:
  E2-SOW-KaTeX-Equation-Overflow-Rev1.md (option A + C)") — an inline "ruling origin" note, not a
  routed ruling. Questions 2 and 3 are answered the same informal way inside SOW-3:29-31 ("Master
  Ruling 3", "rides with micro-stream B") — again prose, not a filed `RULING-NNN`.
- SOW-2:38 ("(b) Item 2 — confirm Rev 1 retained vs superseded") is a direct question to Master;
  no later document in this chain answers it — the chain ends before any answer is recorded.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- SOW-5's entire body is E2 declaring itself "BLOCKED on this for ConceptOfTheDay only" (SOW-5:6)
  pending Master's decision among options A–D. Resolved in-chain: SOW-6 shows option A (+C
  fallback) adopted (SOW-6:3-21) — this is the one blocker in the chain that DOES resolve on the
  page, informally (no `RULING-NNN`, see 3d).
- SOW-3's wart #1 ("blocks green verify-full for ALL streams") is explicitly deferred: "(Master:
  chartered for post-streams baseline burn-down.)" (SOW-3:26). Per 3b, no such SOW was found
  under this stream's dir — deferred, landing unconfirmed.
- SOW-2's three-item approval request (SOW-2:37-39, "E1 executes nothing until ruled") is the
  chain's terminal blockage — the last document in true chronological order and it ends on an
  unanswered ask. `zeo --inbox daily` shows 0 open/0 answered/0 resolved/0 by-supersession — no
  ruling was ever formally requested through the ruling system for this stream at all; every
  "Ruling"/"Approval requested" in this chain (SOW-5 §4, SOW-3:29, SOW-2:37) is prose addressed
  to "master claude" inside a stream SOW, never a `RULING-REQUESTED` status or a routed
  `RULING-NNN` citation.
