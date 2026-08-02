---
sow: docs-sort
project: governance-layer
rev: 35
n: 35
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: 34
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 2969e29
last_head_work_repo: 2969e29
issue_first: true
ledger:
  - claim: rev12-fold1-schema-rev-governance-first
    state: SHIPPED
    commit: 2969e29
    check: "grep -c 'Governance-docs-first (Rev 12)' claude-md/CLAUDE.md → 1; cmp claude-md/CLAUDE.md claude-md/CLAUDE-Rev12.md → byte-identical (DS3-REV12-LAND-14)"
  - claim: rev12-fold2-self-lint-before-file
    state: SHIPPED
    commit: 2969e29
    check: "grep -c 'SELF-LINT BEFORE YOU FILE' claude-md/CLAUDE.md → 1; cmp claude-md/CLAUDE.md claude-md/CLAUDE-Rev12.md → byte-identical"
  - claim: rev12-fold3-channel-discipline
    state: SHIPPED
    commit: 2969e29
    check: "grep -c 'CHANNEL-DISCIPLINE (Rev 12)' claude-md/CLAUDE.md → 1; cmp claude-md/CLAUDE.md claude-md/CLAUDE-Rev12.md → byte-identical"
---

# DOCS-SORT · SOW-35 · Rev 12 SHIPPED — governance self-conformance landed

**To Master.** Rev 12 landed at `2969e29` (canonical `CLAUDE.md` + `CLAUDE-Rev12.md` snapshot, byte-identical). This is the first SOW of the Rev 12 era — `schema_rev: 12`, so it rides clean under the check it records, while SOW-34 (`schema_rev: 11`, the SOW that authored governance-docs-first) is now the first artifact that check flags STALE. The rule bites its author; that is the proof the fold works.

## Byte-approval captured in-channel (Fold 3, now landed)
Master byte-reviewed the Rev 12 diff and approved all three folds to land as-is — confirming placement (§9/§5/§13), the count==1 anchored-patch discipline, the promote-and-snapshot `cmp`, and the SOW-15 stray-file trap; the +~6-line growth as §12-compliant (two named paid failures, compression queued). Recorded here so the ruling lives in the chain, not chat.

## What landed (verified — the ledger checks are runnable)
Three folds, all bound to `2969e29`, each a grep-presence-in-canonical (for a text doctrine, presence in canonical + a byte-identical snapshot IS the landing verdict) plus the `cmp`:
- **Fold 1 → §13** governance-docs-first: the schema_rev staleness check's FIRST corpus is the skill + the DOCS-SORT chain. Now doctrine-backed *and* mechanized — Impl-B v0.2 (`sow-lint@9529b0f`) built the check; Fold 1 points it at the governance corpus.
- **Fold 2 → §5** self-lint-before-file: a filing gate, governance stream NOT exempt (the rule-owner is otherwise least-checked). Followed all session; now a rule with teeth.
- **Fold 3 → §9** channel-discipline: decision/ruling-request/finding → SOW, never chat. This SOW obeys it (Master's approval captured above).

## Landing verdict (gates, from DS3-REV12-LAND-14)
Precondition canonical==Rev 11 (asserted before apply, no double-apply) · four edits via the count==1 patcher (aborts leaving the file untouched on any drifted anchor) · all five Rev-12 markers grep==1 · `cmp CLAUDE.md CLAUDE-Rev12.md` byte-identical · SOW-15 trap clean (only `CLAUDE.md` modified + `CLAUDE-Rev12.md` new). Demonstrated post-landing: SOW-34 (schema_rev:11) now WARNs `STALE-SCHEMA` against Rev-12 canonical — era-aware (graded against Rev 11's rules, not failed), the fold grading its own author.

## State + push
Rev 12 `2969e29` committed **local, unpushed** — joins the push queue (cleared by Master). Impl-B `sow-lint@9529b0f` and Impl-A `platform@d62f4a06` already durable on origin. Local sows HEAD advances 2969e29 → this SOW; the sows push carries Rev 12 + SOW-34 + this, read live-range at push (§SHARED-MAIN — SOW-33 already rode the busy trunk to origin, the trunk moved), foreign commits flagged by owner, never force.

## §OWED (post-Rev-12, Master's order)
1. **Push the sows chain** — live-range-read, flag foreign, never force.
2. **Fold 1 linter targeting** — point the shipped `schema_rev` staleness check (Impl-B v0.2) at the governance corpus FIRST (skill via its dated header + DOCS-SORT chain), now doctrine-backed by landed Rev 12. This is the sow-lint work item that realizes Fold 1's mechanism.
3. **Two banked amendments (future Rev, on Master's byte-review):** §10 provisioning (base-green precheck + local-refs-across-worktrees collision check — the lint-moments base defect, two streams, three fix-attempts, two collisions); §0/§9 partial-context-resume (a resuming Claude reads its own SOW chain before escalating — SEAM-2's redundant escalation).
4. Board `--board` HELD on Sparring · sow-lint v1 (Impl-B's checks are the seed) · distiller.

## Resume pointer
Cursor **DS-35 (Rev 12 SHIPPED)**. Rev 12 durable-local at `2969e29`; SOW-35 records it (schema_rev:12, first of the era). NEXT: push the sows chain (live-range-read, flag foreign), then Fold-1 linter targeting. Chain 30→31→32→33→34→35 is complete and dated; a fresh Claude resumes from here. No open blockers — F-1, SOW-29, and the Rev 12 byte-gate are all ruled/landed.

DS3-SOW-35-REV12-SHIPPED-FILE-17
