---
sow: platform
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: platform-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 9de63294
last_head_work_repo: 9de63294
carry_forward:
  - "the regex-alias alternative fix shape for A1, raised once and never invoked (recon 3b.i, PH1-UPDATE-001-A1-evidence-and-ruling-request.md:69-71)"
  - "the 'eslint-cache wart sharpening' ledger line-item, named once then folded into unnamed 'unchanged' summaries with no later confirmation it's still tracked (recon 3b.ii, PH1-UPDATE-002-A1-closed-A2-diagnosis.md:88)"
  - "E1's format-layer warts (schema-union hand-duplication in content-collections.ts; parallel VideoFormat types), flagged twice as chartered-queue then dropped from every later wart-ledger summary (recon 3b.iii, PH1-UPDATE-001:77-80, PH1-UPDATE-002:89-90)"
  - "wart #6 (@sa/brand exports-map incompleteness), resolved-negative for PH1's own scope but its stated hand-off to 'the brand/engine-split stream' is never confirmed landed (recon 3b.iv, PH1-UPDATE-001:24-31, PH1-UPDATE-002:17)"
  - "the platform-worktree double-green certification and the --no-ff merge landing (SOW DoD item 5) are never confirmed as a witnessed result in this chain — only described as the next procedural step (recon 3a/3c, PH1-UPDATE-009-partC-ledger-report.md:60-64,77-78)"
  - "materializer formatting churn, vitest 2.x/3.x per-workspace drift, tokens.dead/, stale package-move headers, and the remotion frame-0/spring-entry harness-README gotcha all remain open chartered-queue items at the chain's own last word (recon 3e)"
  - "two foreign, unrelated pre-PH1 documents (V1_COMPARISON.md, phase-a-status-2026-05-23.md) sit in this dir by a DOCS-SORT origin-repo classification collision, not by charter — flagged for Master to relocate (recon 3f)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i platform → expect a numeric LATEST and a RESTING status after this pair lands (currently pre-schema/DARK per zeo --inbox platform)"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — platform (`PH1` · Platform Hardening: baseline burn-down + KaTeX fit + font centralization)

The chain was a single-Claude executor stream (PH1) running a chartered three-part SOW — Part A
(retire four known-red baseline tests), Part B (fix the KaTeX scale-to-fit + TheoremBox typography),
Part C (centralize fonts into the media vault with a sha256 manifest) — across a base SOW plus 8
numbered updates (UPDATE-007 is missing from the record; see
`platform-SOW-1-archaeology-recon.md` for the full birth-order derivation and citations). Two further
files in this dir (`V1_COMPARISON.md`, `phase-a-status-2026-05-23.md`) are NOT part of this chain — a
different, unrelated, earlier work chain relocated here by a DOCS-SORT origin-repo naming collision;
see the recon §3f.

Status is **CLOSEOUT**, not HELD/BLOCKED, because PH1's own chain declares itself complete at its tail
(`PH1-UPDATE-009-partC-ledger-report.md:66-75`): "PH1's charter is complete" across all three parts,
fourteen commits, every fix instrument- or render-verified before commit. It is not filed `SHIPPED`
(that belongs to a code-landing claim this fact-finder would have to verify against a gate) and the
recon records one real gap in that closure claim: the platform-worktree double-green certification and
the actual `--no-ff` merge (the SOW's own DoD item 5) are described only as the next procedural step,
never confirmed as a witnessed result anywhere in this chain (recon 3a/3c).

Full findings, every citation, and the carry-forward items above with their exact grounding:
`platform-SOW-1-archaeology-recon.md`.
