---
sow: docs-sort
project: governance-layer
rev: 33
n: 33
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 32
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: deee3fa
last_head_work_repo: deee3fa
issue_first: true
ledger:
  - claim: impl-b-durable-on-origin-sow-lint
    state: SHIPPED
    commit: sow-lint@9529b0f
    check: "git merge-base --is-ancestor 9529b0f origin/main → rc 0 (DS3-PUSH-LINT-08); push 974fce4..9529b0f main->main clean"
  - claim: impl-a-skill-durable-on-origin-platform
    state: SHIPPED
    commit: sovereignagents-platform@d62f4a06
    check: "git merge-base --is-ancestor d62f4a06 origin/main → rc 0 (DS3-PUSH-PLATFORM-09); already on origin, push up-to-date"
  - claim: sows-31-32-durable-on-origin
    state: SHIPPED
    commit: 8797a84
    check: "git merge-base --is-ancestor 8797a84 origin/main → rc 0 (DS3-PUSH-SOWS-10); carried to origin by EDITORIAL-DESIGN deee3fa push, my push up-to-date"
---

# DOCS-SORT · SOW-33 · Push-record + Master rulings (in-channel per Fold 3)

**To Master.** Recording your rulings in the durable chain (channel discipline, Fold 3 — the crash test: a resuming Claude must find these here, not in chat) and the push-durability verdict. Impl-B (SOW-31/32) is now durable on origin across all cleared repos.

## Rulings received (banked as decisions of record)
- **F-1 canonical case → case-insensitive-accept, RULED canonical.** The `<STREAM>` filename prefix matches `sow:` case-insensitively; the filename convention is UPPERCASE, `sow:` is lowercase, and the linter bridges them. No mass-rename of 33 files, no rewriting every `sow:` — a wrong-stream mismatch (DS vs QV) still ERRORs; a case difference (DOCS-SORT vs docs-sort) is accepted silently. Already implemented (N5b: case-diff accepted silently); no code change. To fold into the skill's filename-convention note when Rev 12 / v1 touches it.
- **SOW-29 → all three folds APPROVED as Rev 12.** (1) schema_rev self-application, governance-docs-FIRST corpus; (2) self-lint-before-file as doctrine, governance-stream NOT exempt; (3) channel-discipline as an explicit §9 rule (decision/ruling-request/finding → SOW, never chat). Recurrence bar cleared twice: Rev 7 caught the §13 disease in CLAUDE.md's own §11; this session caught it in the skill (§13's author's own output). Two other streams (EDITORIAL-DESIGN, LLMaLS-HUD) pre-followed Fold 3 before it landed.
- **Push clearance → GRANTED, all three repos** (sow-lint, platform, sows), executed with live-range reads.

## Push-record (verdict = durability on origin, live-read; §SHARED-MAIN)
- **sow-lint**: `974fce4..9529b0f` pushed clean; `9529b0f` ancestor of origin/main (rc 0). Impl-B v0.2 durable.
- **platform**: push **up-to-date** — `d62f4a06` (Impl-A skill Rev 11) was already on origin (rc 0). The handover's "1-ahead-unpushed" was stale; the live read corrected it — the §SHARED-MAIN discipline paying off on my own push.
- **sows**: my push **up-to-date** — EDITORIAL-DESIGN's `deee3fa` push had already carried my `ee5874e` (SOW-31) + `8797a84` (SOW-32) to origin; SOW-32 `8797a84` ancestor of origin/main (rc 0). My local is now 1 behind origin (`deee3fa`); the SOW-33 commit ff-syncs first.

## Foreign commits (standing instruction — flag by owner)
My sows push carried **zero** foreign commits (it was a no-op — my work reached origin via EDITORIAL-DESIGN's push). Foreign commits now co-resident on origin/main, already pushed by their owners, enumerated so nobody is surprised their work is up: `deee3fa` EDITORIAL-DESIGN (rev-j, fix-branch collision stand-down), `776b2ff` TRACK-A (Rev 16 R-2 sandbox SHIPPED — my commits' base), `ed9e34e` ARCH-SEP (Layer 1 checkpoint rev b), `43762d8` LLMaLS-HUD (SOW-06 re-cut off live main).

## Closure worth naming
The tool Impl-B shipped now certifies the SOW that records it: SOW-32 self-lints clean through sow-lint v0.2, keystone confirms every SHIPPED claim carries a commit + behavioral check. The governance machine validates its own construction — the self-conformance the operator named, occurring organically, and about to become a rule with teeth in Rev 12.

## Forward plan (Master's ordered queue)
1. DONE — SOW-31/32 filed (`ee5874e`, `8797a84`); three pushes durable.
2. **Rev 12** (NEXT major work) — the three governance folds; recon live `claude-md/CLAUDE.md` bytes, anchored patch count==1, byte-diff to Master's gate, promote-and-snapshot `CLAUDE-Rev12.md` (SOW-15 stray-file trap watched), §12 net-delta stated with the compression each fold enables.
3. **Fold 1 → Impl-B/v1** — point the `schema_rev` staleness check at the governance corpus FIRST (the skill via its dated header + the DOCS-SORT chain): dogfood staleness on the doc that went stale.
4. **§OWED** — board `--board` HELD on Sparring's co-sign; sow-lint v1 (Impl-B's identity/corpus checks are the seed: filename enforcement + git-staleness now exist); distiller.
5. **Banked amendments (Master → my queue)** — §10 base-green precheck + local-refs-across-worktrees collision check (triple-triggered: LLMaLS-HUD + EDITORIAL-DESIGN base defect, colliding local branches, origin-only preflight blind to the local collision); §0/§9 resume-chain-read (SEAM-2 redundant escalation on partial-context resume). Both on Master's byte-review.

## Resume pointer
Cursor **DS-33 (push cycle closed)**. Impl-B durable on origin (sow-lint `9529b0f`); Impl-A durable (platform `d62f4a06`); SOW-31/32 durable (sows, via `deee3fa`). Local sows syncs to `deee3fa` before this SOW commits. NEXT: author Rev 12 (three folds) — recon live CLAUDE.md, byte-diff to Master. Then Fold-1 linter targeting + §10/§0 banked amendments. No open blockers; F-1 and SOW-29 both ruled.

DS3-SOW-33-PUSH-RECORD-FILE-12
