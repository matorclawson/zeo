---
sow: phase-dg
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: phase-dg-SOW-1-archaeology-recon.md
status: HELD             # re-statused by RULING-258; census landed same day and RULING-260 s4 replaced the fired condition: now holds on (a) a real episode authoring point-cloud, or (b) an operator report that the matrix-on-cream ramp defect bites a real render. Sanctioned frontmatter-only writes (RULING-020 s7), ducktyper Master, 2026-08-16
resolved_by: "ruling: RULING-258"
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 8bbebf5
last_head_work_repo: 8bbebf5
carry_forward:
  - "Fixture id renumbering 918 -> 950: ruled DG-D7 SOW-phase-dg-diagram-primitives-rev-b.md:159 / rev-c.md:166 as settled, replaced by '950' starting SOW-phase-dg-diagram-primitives-rev-d.md:16 with no rev ever stating why or revising DG-D7"
  - "Q-AF1/Q-AF2 (attention-figure right-first-figure + lineage confirmation): raised SOW-phase-dg-attention-figure-rev-a.md:148-155, never answered in any SOW rev (only Q-AF3 gets a prose answer in HANDOVER-phase-dg.md:79)"
  - "attention-figure-rev-a's own PROPOSED status was never flipped to RULED in a SOW: HANDOVER-phase-dg.md:71 names this as the first close-out task, never performed on disk"
  - "Saturating-intensity-ramp finding on the shared DiagramScreen base (opacity-over-cream crushes low/mid attention values): HANDOVER-phase-dg.md:82-86/113/120, byte evidence pre-packaged (MatrixDiagram.tsx cellStyle, lines ~208-242), explicitly the next design decision for Master, never ruled in any file this chain contains"
  - "Merge of feat/dg-diagrams commits 132d91f1 (font) and 61033db3 (T9 seam+re-skin) into integration: HANDOVER-phase-dg.md:58/119 states READY, deferred to Master sequencing it, unverifiable from this repo (platform repo, not sow_repo)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep phase-dg"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — phase-dg (`phase-dg-*`, diagram-primitives rev-a..g → attention-figure rev-a → HANDOVER)

The chain was a 9-file implementing-Claude program (7 revs building/re-skinning the T9
point-cloud diagram primitive on the shipped T7/T8 diagram framework, one rev opening a new
NeurIPS-paper-infographics sub-chain by re-skinning T8's matrix diagram, one handover) building
the in-universe explanatory-diagram visual language for arXiv→episode content. See
`phase-dg-SOW-1-archaeology-recon.md` for the full findings (birth order confirmed by both git
`--follow` and internal cross-references — this chain's filenames were honest about order even
where its commit messages were not — dropped fixture-id renumbering, unanswered ruling
questions, and an unresolved design decision at the tail).

Status is **BLOCKED**, not CLOSEOUT: the chain's tail (HANDOVER) reports genuine, gated progress
— T9 point-cloud built and committed as two clean commits on `feat/dg-diagrams` — but explicitly
stops short of done on two fronts named by the chain itself and never resolved by any later
file. First, the two commits are "READY to merge" but integration is deferred to "Master
sequences the merge," with no successor file recording that happening. Second, and more
load-bearing, the chain's own last paragraph identifies an open design question (whether the
shared diagram base needs a saturating intensity ramp to carry magnitude legibly on a cream
background) and states in its own words that this is "the next design decision" to bring to
Master — and no file in this dir answers it. A third, adjacent thread (the NeurIPS
attention-figure re-skin) is mid-flight and uncommitted at the tail, with two of its three
named open questions (Q-AF1, Q-AF2) never answered in any SOW rev and its own status line still
reading PROPOSED. `zeo --inbox phase-dg` confirms no ruling was ever filed for this stream — all
three blockers sit outside the ruling record entirely. This is a chain waiting on rulings that,
as far as this stream's own artifacts and the org ruling corpus show, never landed.
