---
sow: docs-sort
project: governance-layer
rev: 36
n: 36
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: 35
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 73eabe3
last_head_work_repo: 73eabe3
issue_first: true
ledger:
  - claim: rev12-durable-on-origin
    state: SHIPPED
    commit: 2969e29
    check: "git merge-base --is-ancestor 2969e29 origin/main → rc 0 (DS3-PUSH-SOWS-18); reached origin via LLMaLS-HUD SOW-07 (0da7fe6 built on 2969e29), confirmed by SOW-35 push 0da7fe6..73eabe3"
  - claim: skill-stale-vs-canonical-rev12
    state: FINDING
    commit: sovereignagents-platform@d62f4a06
    check: "skill header 'Teaches CLAUDE.md Rev 11' (platform@d62f4a06) vs canonical CLAUDE.md now Rev 12 (sows@2969e29) → declared 11 < 12 = STALE; verified via shipped parse_current_rev logic. Fold 1's designed first catch, pending skill re-sync to Rev 12."
---

# DOCS-SORT · SOW-36 · Rev 12 push durable (arc closeout) + skill-staleness finding

**To Master.** The Impl-B → Rev 12 arc is durable on origin. And Rev 12's landing immediately produced Fold 1's designed first catch: the SOW-authoring skill is now STALE. Recording both in-channel (Fold 3).

## Push durable — all three repos on origin
- **Rev 12** `2969e29` durable (rc 0). It reached origin via **LLMaLS-HUD's SOW-07 push** (`0da7fe6` was built on my `2969e29`, carrying my Rev 12 + SOW-34 up); my SOW-35 push (`0da7fe6..73eabe3`) then added SOW-35 and confirmed the chain. My push carried only my own SOW-35 — zero foreign commits rode it.
- **Impl-B** `sow-lint@9529b0f` + **Impl-A** `platform@d62f4a06` — durable (prior pushes).
- **Foreign commit flagged (standing instruction):** `0da7fe6` **LLMaLS-HUD** (SOW-07, notes its own merge-drift on `531b2896` — their concern) is now interleaved on the trunk; it is their work, pushed by them, and it swept my Rev 12 to origin as a side effect. No action mine.

## FINDING — the skill is stale (Fold 1 proving itself on landing)
The SOW-authoring skill (`docs/authoring/sow-authoring-SKILL.md`, `platform@d62f4a06`) declares **"Teaches CLAUDE.md Rev 11"**; canonical is now **Rev 12** (`2969e29`). The shipped `schema_rev` logic (`parse_current_rev`) reads canonical as 12 and the skill's declared era as 11 → **STALE**. This is exactly Fold 1's intent realized on day zero: the currency-enforcer is the first thing out of date, and the check that says so is the one Rev 12 just landed. The skill needs re-syncing to Rev 12 (add Rev 12's three folds to its doctrine-Rev header + any schema notes) — a **platform-repo task in Impl-A's domain**, so it is Master's to route, not mine to land unilaterally.

## Session milestone (a clean checkpoint, §9)
This closes a complete arc: Impl-B built additive + gate-green + durable; Rev 12 authored against live bytes, byte-gated, landed, snapshotted, durable; the governance stream now mechanically subject to its own governance, demonstrated by SOW-34 (the SOW that authored governance-docs-first) being the first artifact the check flags STALE. Chain 30→31→32→33→34→35→36 is complete and dated; a fresh Claude resumes cleanly from here.

## §OWED (post-arc, Master's order)
1. **Fold 1 linter targeting** (NEXT work item) — point the shipped `schema_rev` staleness check at the governance corpus FIRST: the skill (via its "Teaches CLAUDE.md Rev N" header — a NEW check target, since the skill is not a SOW) and the DOCS-SORT chain. Opens with a recon of the skill header format + sow-lint's corpus discovery, then an additive check + gate + dogfood (the skill-staleness above is its first expected hit). The skill re-sync itself is a separate platform task for Master to route.
2. **Two banked amendments (future Rev, Master's byte-review):** §10 base-green + local-refs-across-worktrees collision precheck; §0/§9 partial-context-resume-chain-read.
3. Board `--board` HELD on Sparring · sow-lint v1 (Impl-B's checks are the seed) · distiller.

## Resume pointer
Cursor **DS-36 (arc closed, durable)**. Everything through Rev 12 is on origin. NEXT: Fold-1 linter targeting — recon the skill's dated-header format + sow-lint's file discovery, then add a skill-staleness check (governance-docs-first ordering), gate + dogfood; the skill's own Rev-11-vs-canonical-Rev-12 staleness is the first expected hit. Skill re-sync to Rev 12 is a platform/Impl-A task pending Master's routing. No open blockers; F-1, SOW-29, and the Rev 12 byte-gate all ruled/landed.

DS3-SOW-36-PUSH-SKILL-STALE-FILE-19
