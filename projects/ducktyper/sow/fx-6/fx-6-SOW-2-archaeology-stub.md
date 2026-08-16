---
sow: fx-6
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: fx-6-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: d5330ef
last_head_work_repo: d5330ef
carry_forward:
  - "the dormant `weight` field on CompositionObstacle, deliberately deferred to `-7` (sow-phase-fx-6-addendum-rev-b.md:51, §10.1)"
  - "the §8 mirrored-shirt/flip-name-texture bug, instructed to be filed as its own ticket, no evidence it ever was (sow-phase-fx-6-addendum-rev-a.md:118)"
  - "the `-7`/`-8` sequencing (scene-visual obstacles, maximal-empty-rectangle fallback, codeblock migration onto the chooser) named but never chartered as fx-7/fx-8 (sow-phase-fx-6-addendum-rev-c.md:116-121, §9.3-9.4)"
  - "the §7 recon question (where do scene-visual rects come from) is unanswered anywhere in the corpus (sow-phase-fx-6-addendum-rev-a.md:112-114)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --triage . | grep -i fx-6 → currently 'pre-schema ducktyper/fx-6 (3 files)'; after this pair lands, expect a numeric LATEST and status CLOSEOUT"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — fx-6 (`phase-fx-wide-visual-reflow` · `-6` Design Resolution & Composition Roadmap)

The chain was three pre-schema revisions (rev-a → rev-b → rev-c, ordered by content — see
`fx-6-SOW-1-archaeology-recon.md`) of one design-resolution addendum: it resolves the `-6` composition
engine's design across two external reviews and one implementer-amendment round, ending with
`sow-phase-fx-6-addendum-rev-c.md:177`, "Build is GREEN-LIT on Rev C."

Status is **CLOSEOUT**, not HELD/BLOCKED, because the chain's own tail is a terminal design decision
(nothing left open inside the chain — every §6-proposal question it opened is answered by rev-c), and
independent corroboration outside this dir (`projects/ducktyper/ruling/RULING-084-sparring-flags-closed.md:27`,
`_legacy/readme-cards/README-episode-visuals.md:96`) shows the design was in fact built and is the
live `composition/` module. It is not SHIPPED here because no SOW inside `fx-6/` itself records that
landing — the recon's claim is a recorded observation of the chain's state, not a verified shipping
event; see recon 3a for the full caveat.

Full findings, all citations, and the dropped/stalled items above: `fx-6-SOW-1-archaeology-recon.md`.
