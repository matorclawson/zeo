---
sow: archaeology
project: zero-employee
n: 2
rev: b
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-1-batch-1-proving-run.md
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 95b8b09326846b0b722f453eddc532c2cc14c5bf
last_head_work_repo: 95b8b09326846b0b722f453eddc532c2cc14c5bf
ledger:
  - claim: LS-00-archaeology
    state: FINDING
    commit: 69ceade
    check: "zeo --triage . | grep LS-00 -> no longer DARK; RESTING with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: zeo-release-archaeology
    state: FINDING
    commit: dab0d7e
    check: "zeo --triage . | grep zeo-release -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: render-quality-archaeology
    state: FINDING
    commit: f80ea77
    check: "zeo --triage . | grep render-quality -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: zeo-ledger-archaeology
    state: FINDING
    commit: 31d41d3
    check: "zeo --triage . | grep zeo-ledger -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: T-5-archaeology
    state: FINDING
    commit: 13c805d
    check: "zeo --triage . | grep 'T-5' -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: rebase-coord-archaeology
    state: FINDING
    commit: 52c1228
    check: "zeo --triage . | grep rebase-coord -> no longer DARK; RESTING with LATEST n:3"
    gate: "zeo self-lint plus manual re-grep of cited lines"
---
# ARCHAEOLOGY SOW-2 — batch 2, the eight UNKNOWN-rev streams minus two deferred (RULING-241)

## Batch 2 — worklist, method, result

**Worklist:** the 8 UNKNOWN-rev streams named in SOW-1's carry-forward, minus `guide-sweep` (7
files, partially already graded elsewhere on the board) and `worldprops` (24 files, a named
schema-source stream per CLAUDE.md §14) — both held back for their own focused batch given their
size relative to this batch's six 1-2-file chains. Covered: `ducktyper/LS-00` (2),
`ducktyper/T-5` (2), `ducktyper/rebase-coord` (1), `ducktyper/render-quality` (1),
`zeo/zeo-ledger` (1), `zero-employee/zeo-release` (1).

**Method:** unchanged from batch 1, with one operational correction — `subagent_type:
zeo-fact-finder` now resolves directly (the harness picked up the registered profile between
batches), so all six spawned on the named agent type rather than the `general-purpose` workaround.

**Master's independent verification:** every recon re-checked this session — spot-grepped the
sharpest 2-3 citations per stream directly against cited line numbers before committing (LS-00's
missing-v2 chain gap, zeo-release's RULING-225 corroboration, zeo-ledger's "flywheel doc"
non-existence — including re-testing a broader single-word grep that briefly looked like it might
contradict the recon, and confirming it didn't: the wider hits were an unrelated generic use of
the word elsewhere in the corpus, not the specific artifact the chain depends on — T-5's
content-order reversal via internal dated headers, and rebase-coord's RULING-031 citation and the
tool-inbox discrepancy). No finding taken on a summary alone.

**BEFORE (measured, post-batch-1):** 65 streams / 7 projects, DARK = 20.
**AFTER (measured, post-batch-2):** 66 streams / 7 projects, DARK = 14 (2 UNKNOWN-rev +
12 pre-schema). Coverage this batch: 6 dirs. Combined with batch 1: DARK 23 → 14, **9/23 = 39%**
of the RULING-241-s1.0-measured DARK denominator now covered in two batches.

## One real operational bug caught and fixed mid-batch (not a chain finding — a program-process one)

The `render-quality` fact-finder wrote its diary entry to `projects/ducktyper/learnings/
render-quality/` instead of the fleet-wide `learnings/render-quality/` root that CLAUDE.md §5 and
the learnings-authoring-SKILL require ("learnings/ is a GENRE-dir, NOT a project... does NOT
migrate under a `<project>/`"). Caught before commit (the file was still untracked), relocated to
the correct path, and committed there. **Not fixed: `projects/ducktyper/learnings/` itself already
holds 14 pre-existing, already-committed stream dirs in the same non-conformant shape** (`sa-site`,
`sfx-vault`, `speechbubble`, `docs-sort`, `master`, and nine others) — that is historical debt
outside this program's circle of control, named here so it isn't silently rediscovered as if new.
The fact-finder profile (`.claude/agents/zeo-fact-finder.md`) is not amended over this — one
instance is not yet the recurrence bar the doctrine sets for a prose/gate change, and the doctrine
itself is unambiguous; this was Master's verification catching an execution slip, which is exactly
what the adversarial-review step in the method is for.

## A tool-mechanics finding worth Master/Governance attention (not this program's to fix)

`rebase-coord`'s recon surfaced a real discrepancy: `RULING-031` (2026-07-19) names
`REBASE-COORD-SOW-01-...md` explicitly in its own `requested_by:` field and lists `rebase-coord`
in `binds:` — by the corpus's own stated convention (`zeo --inbox`'s "ANSWERED-BY-RULING" logic)
this should render as answered. It does not: `zeo --inbox rebase-coord` reports `0
answered-by-ruling`, live-confirmed this session. Recorded here and in
`learnings/rebase-coord/2026-08-16-rebase-coord.md` as a doctrine-candidate; not diagnosed or
fixed — inbox-matching logic is governance/tooling's lane, not this program's.

## What each recon recovered (highlights; full detail in each stub's carry_forward)

- **LS-00** — a "Supersedes `…-v2.md`" pointer to a revision that does not exist anywhere in the
  corpus; the register-freeze dependency it should have closed is unexplained. Diary: supersedes
  pointers are not self-verifying.
- **zeo-release** — a charter whose own step 2 ("file ZEO-RELEASE-SOW-01, HALT") was never
  executed, independently corroborated by RULING-225 the very next day recording it `CHARTERED`,
  never advanced.
- **render-quality** — a probe recipe (`fill="#FF00FF" fillOpacity="0.6"`) that a sibling chain
  had already found does not survive rendering as pure `#FF00FF`, never cross-checked in-chain.
- **zeo-ledger** — an entire content backlog ("~27 seeds... flywheel doc §3") whose source document
  does not exist anywhere on disk; chartered 2026-07-13, named in a Master's own "never once
  reported" list two days later, untouched for 34 days.
- **T-5** — three follow-up items (a species cross-check, a `.placeholder` marker, four audio
  seams) present in the earlier document and silently absent from the later "complete" one, with
  no stated reason either way.
- **rebase-coord** — a ruling that ratified its plan and twice instructed a closing citation that
  was never paid, plus the inbox-tool discrepancy above.

None of the six produced a doctrine-shaped finding rising to a diary entry from zeo-release,
T-5, or render-quality's chain content itself (render-quality's diary entry is about the probe
recipe cross-check gap, which is doctrine-shaped and was filed); LS-00, zeo-ledger, and
rebase-coord each got one.

## Discipline ledger

- Diary misplacement caught and corrected before commit (above) — the one real process gap this
  batch.
- All six recons independently spot-verified against live bytes before committing, per §6's FORCE
  stance — not taken on the sub-agent's word.
- Explicit pathspec used on every commit; `git diff --cached --name-only` checked first each time,
  which caught and excluded a concurrent quackverse session's own in-flight files from this
  program's commits on two occasions this batch.

## Carry-forward / next batch

**Deferred from this batch, now the priority-one remainder of the UNKNOWN-rev set:**
`ducktyper/guide-sweep` (7 files — note the board's NEEDS-A-SUCCESSOR section already shows
`guide-sweep SOW-1 -> RULING-065` and `SOW-4 -> RULING-045`, meaning this chain is MIXED: some
files already schema-graded, others not — the fact-finder for this one needs to be told about the
mixed state explicitly, not assume a uniformly pre-schema dir) and `ducktyper/worldprops`
(24 files — a named CLAUDE.md §14 schema-source stream, the largest and highest-value chain in the
DARK set; deserves a dedicated, carefully-scoped run rather than being bundled).

**After those two, remaining pre-schema DARK in file-count order:** `materializer-split` (4 —
also a named §14 schema-source stream), `T-6` (5), `notation-text` (5 — also named), `quackverse/
master` (5), `T-10` (9), `phase-dg` (9), `seam` (9), `openclawdaily/daily` (10), `platform` (11),
`spokenform` (11 — also named), `quackresearch/research` (12), `hud` (16, the largest remaining).

**Resume pointer:** next act is `guide-sweep`, spawned with an explicit note about its mixed
graded/ungraded state; `worldprops` should run alone or paired with at most one other stream given
its size, not folded into a six-wide batch like this one.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes. No open
question was created or answered by this batch.

## Durability

Everything above committed on `main`; batch 1 was pushed to `origin/main` before this batch
started. This SOW and the six batch-2 pairs remain to be pushed at this session's next durability
checkpoint.
