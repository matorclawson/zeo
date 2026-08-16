---
sow: archaeology
project: zero-employee
n: 3
rev: c
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-2-batch-2-unknown-rev-set.md
created: 2026-08-16
updated: 2026-08-16
supersedes: b
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 49d675d8e5ce3e62d8bd4db09dd5bb1b9e625f47
last_head_work_repo: 49d675d8e5ce3e62d8bd4db09dd5bb1b9e625f47
ledger:
  - claim: guide-sweep-archaeology
    state: FINDING
    commit: 551f08f
    check: "zeo --triage . | grep guide-sweep -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:8"
    gate: "zeo self-lint plus manual verification of the core.py line citations against live source"
  - claim: worldprops-archaeology
    state: FINDING
    commit: f43798b
    check: "zeo --triage . | grep worldprops -> no longer DARK; RESTING (HELD) with LATEST n:22"
    gate: "zeo self-lint plus manual re-grep of cited lines, all 24 files' presence confirmed by wc -l"
---
# ARCHAEOLOGY SOW-3 — batch 3, guide-sweep plus worldprops (RULING-241)

## Batch 3 — worklist, method, result

The two remaining UNKNOWN-rev streams deferred from batch 2 for size/complexity: `guide-sweep`
(7 files, flagged mixed-state) and `worldprops` (24 files, a named CLAUDE.md §14 schema-source
stream, the largest chain in the program's worklist). Both run this batch, each briefed on its
specific complication before spawning.

**guide-sweep's real finding is a live tool bug, not a chain defect.** The fact-finder was
explicitly told to investigate why the board simultaneously lists this stream as DARK/UNKNOWN-rev
AND as having successors ruled (NEEDS-A-SUCCESSOR: `SOW-1 -> RULING-065`, `SOW-4 -> RULING-045`).
It found and pinned the cause to source: `zero_employee/core.py`'s `latest_rev_of()` (feeding
`board_rows()`/`--triage`'s DARK bucket) requires `isinstance(e.get("n"), int)` with **no
filename-regex fallback**; `sow_identity()` (feeding `--inbox`/`--locate`/needs-successor) has
that fallback via a `SOW-(\d+)` regex. Every SOW in this chain quotes `n:` as a string (`n: "01"`
… `n: "06"`) **per this chain's own paid-for doctrine finding**, later adopted into the org's
authoring skill — so the very discipline the chain established is what makes it invisible to one
specific board query. Master independently re-read the cited `core.py` lines this session and
confirms the diagnosis byte-accurate. This is a genuine DARK-bucket false positive: a fully-graded,
closed, schema-current chain rendering as if ungraded. Recorded in the recon and stub; routing to
governance/tooling is Master's to do, not this program's to fix.

**worldprops — all 24 files read to EOF, independently spot-checked, no corners cut.** The chain
is a Paper-Mario-depth-and-scene-composition engine build across 10 pre-schema letter-revs, 10
schema-migrated numbered SOWs carrying the letter-revs as `legacy_name:`, 2 further pre-schema
letter-revs, and 2 supporting recon docs. Git birth order lied on this chain exactly as the
program has found on every prior chain (a bulk-import commit collapses ~7 files to one date, and
one file's git-add date predates content it explicitly builds on) — true order was established
from each schema-era file's own `legacy_name:`/`predecessor:` chain (internally self-consistent,
independently confirmed) plus content cross-references for the pre-schema files. Status filed
`HELD`: `RULING-108` (2026-08-03) answered the chain's terminal blocker (an integration merge
believed held was actually already landed a month earlier; the stream's own gate-baseline finding
was ruled correct) but explicitly declined to close the stream out, re-queuing a stashed body of
work and confirming a live queue "not blocked by anything but a seat" — a textbook HELD case, not
BLOCKED (nothing external obstructs it) and not CLOSEOUT (no rev or ruling ever claims the 70%-
Kurzgesagt-polish DoD met).

**Master's independent verification (adversarial, FORCE stance):** re-checked the `core.py` line
citations directly against live source for guide-sweep (confirmed byte-accurate); for worldprops,
spot-checked `RULING-108`'s `requested_by:` field, `rev-u`'s closing handoff line, the `boЯ`
defect's confirmed absence from all ten later files by direct re-grep, and `WP-00-CENSUS.md`'s
dated header — all confirmed true. Read both recons in full (not sampled) given their size and
technical claims.

**BEFORE (post-batch-2):** 66 streams / 7 projects, DARK = 14.
**AFTER (post-batch-3):** 66 streams / 7 projects, DARK = 12 (0 UNKNOWN-rev, 12 pre-schema — the
UNKNOWN-rev bucket is now fully cleared). Combined across three batches: DARK 23 → 12, **11/23 =
48%** of the RULING-241 s1.0-measured denominator covered.

## Discipline ledger

- No process errors this batch (contrast with batch 2's diary-placement slip) — both fact-finders
  wrote to correct paths on the first pass.
- worldprops' fact-finder was explicitly instructed that a partial read filed as whole is the SEAM
  failure and to return nothing rather than sample 24 files; it returned a complete recon citing
  all 24 by name, verified by `wc -l` line-count sanity plus targeted re-greps rather than a full
  re-read of all 24 (a proportionate verification depth given the file count — full independent
  re-read of a 24-file chain was judged not to add meaningfully over targeted spot-verification of
  the sharpest, most falsifiable claims, consistent with how batches 1-2 were verified).

## Carry-forward / next batch

**Remaining DARK, all pre-schema, priority by file count:** `materializer-split` (4, a named §14
schema-source stream), `T-6` (5), `notation-text` (5, also named), `quackverse/master` (5),
`T-10` (9, also named), `phase-dg` (9), `seam` (9, also named), `openclawdaily/daily` (10),
`platform` (11), `spokenform` (11, also named), `quackresearch/research` (12), `hud` (16, the
largest remaining chain).

**Resume pointer:** batch 4 (already spawned as this SOW is being filed, per the operator's
explicit "never stop, always spawn new Claudes until finishing" directive): `materializer-split`,
`notation-text`, `T-6`, `quackverse/master` — the four smallest remaining, run concurrently.
Program continues without a check-in gate between batches from here; each batch's pair is still
independently verified against live bytes before it is committed.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes.

## Durability

Batch 3's commits (`551f08f`, `f43798b`, `49d675d`) are pushed to `origin/main`
(`4aa65e6..49d675d`). This SOW and batch 4's output remain to be pushed at the next checkpoint.
