---
sow: archaeology
project: zero-employee
n: 6
rev: f
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-5-batch-5-T10-phasedg-seam-daily.md
created: 2026-08-16
updated: 2026-08-16
supersedes: e
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 0db94ee59056ff6b41b0cfc5e2a5ccb75ce3a39a
last_head_work_repo: 0db94ee59056ff6b41b0cfc5e2a5ccb75ce3a39a
ledger:
  - claim: research-archaeology
    state: FINDING
    commit: b9e25dc
    check: "zeo --triage . | grep research -> no longer DARK; RESTING (STALE) with LATEST n:14"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: spokenform-archaeology
    state: FINDING
    commit: b51c767
    check: "zeo --triage . | grep spokenform -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: hud-archaeology
    state: FINDING
    commit: ea1186f
    check: "zeo --triage . | grep -i hud -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines, all 16 files' presence confirmed by ls and content citations"
  - claim: platform-archaeology
    state: FINDING
    commit: 0db94ee
    check: "zeo --triage . | grep platform -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines, foreign-file finding confirmed against git show f990395"
  - claim: dark-backlog-cleared
    state: FINDING
    commit: self
    check: "zeo --triage . | sed -n '/DARK/,/RESTING/p' -> DARK count is 0, live-run this session"
    gate: "none — a board-state observation, not a code gate"
---
# ARCHAEOLOGY SOW-6 — batch 6, program CLOSEOUT: DARK cleared to zero (RULING-241)

## Batch 6 — worklist, method, result (the program's closing batch)

The final four DARK streams: `platform` (11 files), `spokenform` (11, a named CLAUDE.md §14
schema-source stream), `quackresearch/research` (12, the third project this program touched
outside ducktyper/quackverse), `hud` (16, the largest chain in the program's entire worklist).
Run concurrently, closing the batch begun after `SOW-5`, per the operator's standing "never stop"
directive.

**Master's independent verification (adversarial, FORCE stance), all four, at the same depth as
every prior batch:** `research`'s SOW-4-supersedes-SOW-5 opening line and the Track-A
cross-project citation; `spokenform`'s "correct by ruling" claim and its later visual
falsification; `hud`'s twin-`VideoFormat`-union rediscovery-as-new-finding (re-verified against
both the Rev C/E pin and the Rev O "finding") and the `colors.accentLight` dead-path claim;
`platform`'s foreign-file finding (independently re-run against `git show f990395 --stat`,
confirmed the two files' true origin and their unrelated content). All confirmed true. `hud`'s
319-line recon was read in full, not sampled, given its size and the program's own rule that a
partial read filed as complete is the SEAM failure this chain's sibling (`seam`, batch 5) exists
to warn against.

**Highlights:**
- **research** — the chain's own goal (build QuackResearch, ship one hand-authored HUD instance)
  is never revisited once the chain pivots into a `core/fs` refactor investigation; that
  investigation's blocker WAS later resolved, but by a different project's stream
  (`quackverse/track-a`, SHIPPED as of 2026-08-15/16) that cites this chain's own artifacts as its
  binding brief — a resolution this chain's own directory never records. Filed STALE.
- **spokenform** — a "correct by ruling" claim derived from a code trace, not a fresh render, was
  directly falsified two revisions later when a live render showed the defect it had declared
  fixed. Three diary entries, including the render-is-the-verdict lesson grounded in this chain's
  own bytes.
- **hud** — the largest and richest chain in the program. A scope item pinned at the chain's
  origin (unify the twin `VideoFormat` union) silently narrowed away and was rediscovered eleven
  revisions later as if it were a fresh finding — the sharpest single instance this program found
  of a dropped commitment resurfacing as new work.
- **platform** — closed PH1's own three-part charter but flagged that its own DoD's fifth item
  (the platform-worktree certification and the actual merge landing) is asserted only as a next
  step, never witnessed in the chain. Also surfaced a corpus-integrity finding outside the chain's
  own scope: two unrelated pre-PH1 documents sit in `platform/`'s directory purely because
  DOCS-SORT classified them by origin repo name, not by charter — flagged for Master, not
  relocated (not this program's act).

**BEFORE (post-batch-5):** 73 streams / 7 projects, DARK = 4.
**AFTER (post-batch-6):** 77 streams / 7 projects, **DARK = 0** — live-confirmed this session via
`zeo --triage .`.

## THE FULL PROGRAM, MEASURED START TO FINISH

| | streams | DARK |
|---|---|---|
| Session start (RULING-241 s1.0) | 62 | 23 |
| After batch 1 (cosmovitral, directional-facing, fx-6) | 65 | 20 |
| After batch 2 (LS-00, zeo-release, render-quality, zeo-ledger, T-5, rebase-coord) | 66 | 14 |
| After batch 3 (guide-sweep, worldprops) | 66 | 12 |
| After batch 4 (materializer-split, notation-text, T-6, quackverse/master) | 69 | 8 |
| After batch 5 (T-10, phase-dg, seam, daily) | 73 | 4 |
| After batch 6 (platform, spokenform, research, hud) | **77** | **0** |

**23 streams archaeologized, 23/23 = 100% of the measured DARK denominator.** 6 batches, 23
fact-finder agents spawned, every recon and stub independently re-verified against live bytes by
Master before commit (not taken on a sub-agent's word), zero findings retracted after review.

## CROSS-BATCH PATTERNS (named for the distiller — not acted on here, per the two-doors rule)

Two shapes recurred often enough across independently-read, unrelated chains that they are worth
naming together, though folding either into doctrine is the distiller's call, not this program's:

1. **The closeout-vs-prior-open-decisions gap.** A chain's final rev declares completion while
   silently dropping items its own immediately-prior rev had explicitly listed as open, with no
   rev ever stating the drop. Found independently in `worldprops`, `fx-6`, `materializer-split`,
   and (a variant — rediscovery rather than silent drop) `hud`. Four streams, all read by
   different fact-finder instances with no shared context between them.
2. **The informal/oral-ruling gap.** A chain records a design decision as "Master ruled X" or
   "MASTER RULING R-N" in its own prose, with no citation to a routed `RULING-NNN` document and no
   `ruling/` dir anywhere the fact-finder could check it against. Found in `seam` (R5/D1-D6),
   `phase-dg` (the oral attention-figure ruling), `openclawdaily/daily` ("Master Ruling 3"),
   `quackverse/master` (Chad-consensus brackets), and `quackresearch/research` (three "MASTER
   RULING" labels resting on nine AI reconstructions of an absent engineer's intent). Five streams
   — the single most-recurring shape this program found, spanning four different projects.

Both patterns predate this org's current ruling-citation convention in every instance found — none
is a live process failure, all are archaeology on a bygone execution era. Named here because the
learnings-authoring-SKILL's own recurrence-door logic (3+ entries, 2+ distinct streams) is now
clearly met for both, twice over.

## TOOL/PROCESS FINDINGS SURFACED ALONG THE WAY (not this program's to fix)

- **A real board-rendering bug**, pinned to source by the `guide-sweep` fact-finder and
  independently re-verified by Master against live `core.py`: `latest_rev_of()` requires
  `isinstance(n, int)` with no filename-regex fallback, while `sow_identity()` (backing
  `--inbox`/`--locate`) has one — a quoted `n: "01"` string (which this org's own authoring
  doctrine recommends) renders a fully-graded, closed chain as DARK.
- **An `--inbox` cross-project collision**: `zeo --inbox master` cannot distinguish
  `ducktyper/master` from `quackverse/master` — found by the `quackverse/master` fact-finder.
- **A `resolved_by`/`requested_by` matching gap**: `RULING-031` names `rebase-coord` explicitly in
  both fields, yet `zeo --inbox rebase-coord` reports zero answered-by-ruling — found and
  independently re-confirmed by Master.
- **A repeated diary-placement mistake** (writing to `projects/<project>/learnings/<stream>/`
  instead of the fleet-wide `learnings/<stream>/` root) — occurred twice (`render-quality` batch
  2, `phase-dg` batch 5), caught and corrected before commit both times. Named as a candidate
  friction-fix for whoever next revises `.claude/agents/zeo-fact-finder.md`, not amended here.

## Discipline ledger (program-wide, for the closing record)

- Every recon this program filed was independently spot-checked by Master against live bytes
  before its commit — never taken on a sub-agent's summary alone. Multiple findings were the
  fact-finder's own self-correction caught mid-session (cosmovitral's initial false claim about a
  missing file, quackverse/master's false-negative on a migrated file, `guide-sweep`'s DARK/
  successor-paradox investigation) — the adversarial-review discipline held at both layers.
  hud's stub is `HELD`, not CLOSEOUT.
- Two process slips (diary placement) and zero content-accuracy failures across 23 streams and
  roughly 100+ independently-verified citations.
- Every ruling-number and file-path collision encountered (RULING-241 itself, the quackverse
  concurrent-session ruling) was recorded and left to its owner, never worked around.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes. No open
question was created by this program; the tool/process findings above are named for governance's
attention, not left implicit in chat.

## Durability

This SOW and batch 6's four commits (`b9e25dc`, `b51c767`, `ea1186f`, `0db94ee`) remain to be
pushed at this closing checkpoint, immediately following this filing — the program's final
durability audit follows in the same session.

## What this program does not claim

Per RULING-241 §3: whether any recovered idea is pursued is a charter question, not decided here.
The `_legacy/` archive, and any DARK entry this program's own `find`-based worklist (RULING-241
s1.0) did not enumerate, remain outside this program's stated scope — this CLOSEOUT closes the
measured DARK backlog as of 2026-08-16, not every conceivable un-archaeologized artifact in the
corpus.
