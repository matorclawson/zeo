---
sow: notation-text
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: notation-text-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb3
last_head_work_repo: 87703cb3
carry_forward:
  - "the referenced-but-absent 'Rev 3' — Rev4 cites it as its predecessor and describes changes since it, but no such file exists anywhere in this dir or corpus (notation-text-SOW-1-archaeology-recon.md, birth-order section, item 3)"
  - "Gemma's extended text-layout props (weight/textCase/density/numberStyle/labelAlign/prompt/showSuccess/decimals/badgeStyle/side), tagged UNVERIFIED at Rev5-FINAL, never confirmed or explicitly rejected in the closeout (recon 3b.ii)"
  - "T14 IR-consolidation coordination, named twice as required (Rev2, Rev5-FINAL), absent from the closeout with no record it happened (recon 3b.iv)"
  - "RT's 'notation fold fixture' (§V.5), stated as a 905 deliverable across three revs, still an open backlog item ('RT-00 fold input' / 'RT-00 recon') in the closeout, never recorded as consumed (recon 3b.v)"
  - "the SCHEMA_VERSION 7→8 move between Rev5-FINAL and the closeout, with no rev in this chain identifying which change caused it or whether the chain's own G-IX escalation clause (MS/RT/E6/T14) applied (recon 3c)"
  - "getSceneComponent reveal components (Shelves/Pipeline/Graph/Inventory/ZoomStack/SplitReveal), found unwired into comic-episodes, three options named, 'Decision still open' at the chain's own last word (recon 3e, SOW-phase-fx-fixture-coverage-Rev-A.md:177-185)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i notation-text → expect a numeric LATEST and a RESTING status after this pair lands (currently pre-schema/DARK per zeo --inbox notation-text)"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — notation-text (`phase-fx-905-906-notation-text` · FX-905/906 Notation + Text-Layout Episode Mount & Fixture Coverage)

The chain was five pre-schema revisions (Rev 1 → Rev 2 → [Rev 3, missing] → Rev 4 → Rev 5-FINAL →
`SOW-phase-fx-fixture-coverage-Rev-A.md`, ordered by each file's own self-declared "Supersedes" line —
see `notation-text-SOW-1-archaeology-recon.md` for the full birth-order derivation, since git gives no
ordering signal here). It planned, then executed, a mount program (authoring schema → compiler
passthrough → dispatcher → composition mount) to give the harness-proven KaTeX/notation and
text-layout primitives an actual episode-authoring seam, followed by two coverage fixtures (905, 906)
as the regression net.

Status is **CLOSEOUT**, not HELD/BLOCKED, because the chain's own tail
(`SOW-phase-fx-fixture-coverage-Rev-A.md`) declares itself "🟢 LIVE — reflects what is shipped +
rendered as of 2026-06-09," marks 905 and 906 ✅ in its corpus table, and states plainly that "the
notation/text-layout mount that the old 905/906 SOWs planned is shipped." It is not filed as
`SHIPPED` (that status belongs to a ledgered claim with a commit) because this pre-schema chain
carries no `ledger:` and no commit SHA anywhere backs the ✅ table — see recon 3c for the unchecked
claim in full; the recon records the shipped-claim as the chain's own assertion, not as independently
verified.

Full findings, every citation, and the carry-forward items above with their exact grounding:
`notation-text-SOW-1-archaeology-recon.md`.
