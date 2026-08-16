---
sow: rebase-coord
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: REBASE-COORD-SOW-01-serialized-rebase-onto-font-inclusive-main.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'next rev cites RULING-031' projects/ducktyper/ruling/RULING-031-merge-queue-live-serialization.md → hit at line 47 (\"rebase-coord's next rev cites RULING-031 and records the retirement\"); grep -rl RULING-031 projects/ducktyper/sow/rebase-coord/ → empty (owed citation never paid, confirmed by re-grep this session)"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — rebase-coord (`REBASE-COORD-SOW-01` — serialized rebase onto font-inclusive main)

RULING-241 chain-archaeology program. This stream is DARK on the board — `zeo --board` and
`zeo --triage` both show `UNKNOWN-rev, ducktyper/rebase-coord`, not `pre-schema`: the single file
in this dir **does** carry full schema frontmatter (`schema_rev: 12`), but it has no `n:` field —
the identity-number field the schema made required from Rev 11 onward (`authoring/sow-authoring-
SKILL.md:69`, "Both are required from Rev 11 on"), and `schema_rev: 12 > 11`. That gap — a
schema-conformant file missing a field its own declared schema_rev already required — is why the
board cannot compute a `LATEST` and renders `UNKNOWN` rather than either a number or `pre-schema`.
Recorded, not fixed (circle of control).

## Chain census (RULING-241 method step 1)
1 file. `find projects/ducktyper/sow/rebase-coord -type f` → exactly
`REBASE-COORD-SOW-01-serialized-rebase-onto-font-inclusive-main.md`. Read to EOF this session (112
lines). Birth order: filename/commit history LIE here — the only commit touching the file's current
path (`9ea53bc`, 2026-08-02) is the `projects/` restructure move, not authorship. `git log --follow`
on the file surfaces the true birth commit: `ebbb18b 2026-07-12 "rebase-coord SOW-01 serialized
rebase order onto font inclusive main..."`. True birth date: **2026-07-12**. N=1, no truncation.

`zeo --inbox rebase-coord`: 1 document, all readable, **0 open · 0 answered-by-ruling · 0
resolved · 0 by-supersession**. No `learnings/rebase-coord/` dir exists (`find learnings -iname
'*rebase-coord*'` → empty). This 0-answered-by-ruling reading is itself a finding — see 3e: a
ruling that names and binds this stream exists and was found by direct grep, but the tool's own
inbox mechanism does not surface it for this stream. Recorded as a corpus/tool discrepancy, not
resolved here.

## 3a — The DoD as first stated, and what the last rev claims
First-stated DoD (`REBASE-COORD-SOW-01...md:27-29`, the sole ledger claim): *"serialized-rebase-
order — the three streams rebase onto font-inclusive main in a fixed order, each verified green
before the next, chain-integrity respected,"* `state: PLANNED`, with an explicit check ("per
stream: `git merge-base --is-ancestor <font-inclusive-main-tip> <branch>` -> rc 0 AND `make verify`
green... each stream files its own rebase-done SOW"). **There is no later rev in this chain** — the
file's own last (and only) word is unchanged: `status: DRAFT`, claim still `PLANNED`. The chain
never closes itself.

**External corroboration, outside this dir (recorded per the fx-6 precedent's cross-reference
practice, RULING-241 §2a-adjacent):**
- The plan's own precondition — "FONT-INFRA-SOW-01 lands on main FIRST" (`SOW-01:52-56`) — was met
  the very next day: `projects/ducktyper/sow/font-infra/FONT-INFRA-SOW-06-main-font-verified-
  stream-closed.md:9-14` records `MAIN_FONT = 0ea08294`, byte-verified on origin, dated 2026-07-13.
  Nothing inside `rebase-coord/` acknowledges this event ever happened.
- Seven days later, `projects/ducktyper/ruling/RULING-031-merge-queue-live-serialization.md`
  (2026-07-19, `status: ACTIVE`) explicitly names `REBASE-COORD-SOW-01...md` in its own
  `requested_by:` field (line 8) and binds `rebase-coord` (line 12, `binds: [rebase-coord,
  speechbubble, llmals-hud, guide-sweep, d2, arch-sep, master]`). Its §1 (lines 37-48) **ratifies
  the SOW's structure as the queue's law** ("serialize... trivial-or-small replays first... the
  rebase target is LIVE-READ... a branch counts as rebased only when [ancestor-check] returns 0
  AND the gate is green") and states the SOW's "status moves DRAFT -> its plan is ACTIVATED AS
  AMENDED BY THIS RULING." So the DoD was answered — but by a ruling that landed in a different
  dir, never by a rev inside `rebase-coord/` itself. See 3e.

## 3b — Ideas raised and dropped
**i. The 2026-07-12 three-branch order and divergence numbers — raised in full, explicitly
RETIRED by RULING-031, never updated in this chain.** `SOW-01:18-25` (frontmatter comment) and
§A/§B (`SOW-01:40-74`) state: SEAM-2 ahead 7 / behind 13 (real replay, last); EDITORIAL-DESIGN
ahead 0 / behind 6 (trivial ff, first); LLMaLS-HUD ahead 0 / behind 1 (trivial ff, second); font
fix lands first, defining `MAIN_FONT`. `RULING-031:44-48` (§1): *"Its section A divergence numbers
(2026-07-12: 'editorial-design ahead 0 behind 6, pre-build'; 'font fix lands first') are RETIRED
with `valid_to: 2026-07-19` - the font fix and editorial-design are on main; section 0's table
replaces them."* Confirmed absent from the ruling as live data (not merely quoted-and-retired):
`grep -n "ahead 7\|behind 13\|ahead 0 behind 6\|ahead 0 behind 1"
projects/ducktyper/ruling/RULING-031-merge-queue-live-serialization.md` → exactly one hit, line
44, which is the retirement sentence itself quoting the old numbers to kill them, not restating
them as current. The replacement queue (`RULING-031:21-35`, §0) is a **different, larger set** —
five branches (`feat/sb-bubble-motion`, `feat/llmals-hud`, `feat/guide-sweep`,
`feat/d2-watcher-voice`, `feat/seam-2-brand-token-data`), not the three `SOW-01` named, because the
live 2026-07-19 read found three of the charter's originally-cited branches (editorial-design,
sfx-vault, d1-authoring-tooling) already merged. `SOW-01` itself was never revised to reflect any
of this — no rev-c, no acknowledgment.

**ii. The owed closing citation — instructed twice by RULING-031, never paid.** `RULING-031:47-48`
(§1): *"rebase-coord's next rev cites RULING-031 and records the retirement."* Restated at
`RULING-031:85` (§5 RECEPTION): *"Owed by: rebase-coord (next rev cites this ruling and retires its
numbers)..."* Grepped this stream's own dir for the ruling: `grep -rl RULING-031
projects/ducktyper/sow/rebase-coord/` → **empty**. No second rev of any kind exists in this dir
(confirmed by the census above) — the citation was never filed. This is the direct, mechanical
reason the stream sits DARK: the ruling that would have closed the loop landed seven days after
the SOW and pointed back at it by name, and nothing ever answered.

## 3c — Claims asserted without a check
None inside this chain. The sole ledger claim is `state: PLANNED` (never `SHIPPED`/`FINDING`), and
it carries a fully specified check (`SOW-01:29`) even at the planning stage — there is no
completion-without-proof gap to report; the gap here is closure-without-a-rev, not proof-without-
a-check.

## 3d — Open questions answered in prose
None. `grep -n '?' REBASE-COORD-SOW-01-...md` → zero hits. The document is a coordination
directive (an ordered plan with rules), not a question-raising design memo — it poses nothing that
a later rev could be seen answering.

## 3e — Blocked / held / deferred to a ruling
`SOW-01` itself declares no internal block/hold/defer language (`status: DRAFT` throughout, no
"blocked"/"held"/"deferred to ruling" phrasing found on read). Externally, one ruling landed that
directly engages this chain: **RULING-031** (2026-07-19, `status: ACTIVE`), which names
`REBASE-COORD-SOW-01` in its own `requested_by:` field and lists `rebase-coord` in `binds:` — by
the corpus's own convention this is an answered request. Yet `zeo --inbox rebase-coord` (run this
session) reports **0 answered-by-ruling**. This is a genuine discrepancy between what a direct grep
of the ruling corpus shows and what the tool's inbox view surfaces for this specific stream —
recorded here as observed, not diagnosed or fixed (outside this fact-finder's circle of control;
the tool/board mechanics belong to Master/Governance, not this recon).

Separately, downstream execution evidence for the *individual* rebases RULING-031 ordered lives
entirely in other streams' own dirs (e.g.
`projects/ducktyper/sow/llmals/LLMALS-HUD-SOW-07-merge-drift.md`, a base-safety hold on a
different, earlier defect unrelated to `MAIN_FONT`) — none of it is recorded inside
`rebase-coord/`, consistent with RULING-031's own reception clause routing each stream's
certification to its own chain, not back through rebase-coord. That confirms `rebase-coord/`'s own
silence is not itself evidence the plan failed to execute — only that this dir was never used to
record it.
