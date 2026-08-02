---
sow: docs-sort
project: governance-layer
rev: 40
n: 40
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: 39
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 1774867
last_head_work_repo: 1774867
issue_first: true
ledger:
  - claim: impl-b-durable
    state: SHIPPED
    commit: sow-lint@9529b0f
    check: "git merge-base --is-ancestor 9529b0f origin/main -> rc 0 (identity checks, additive to keystone, 25 tests)"
  - claim: rev12-durable
    state: SHIPPED
    commit: 2969e29
    check: "git merge-base --is-ancestor 2969e29 origin/main -> rc 0 (three governance folds; CLAUDE-Rev12 snapshot cmp byte-identical)"
  - claim: fold1-durable
    state: SHIPPED
    commit: sow-lint@e3e6abe
    check: "git merge-base --is-ancestor e3e6abe origin/main -> rc 0 (skill-staleness + governance-docs-first, 31 tests)"
---

# DOCS-SORT SOW-40 - HANDOVER to DOCS-SORT-4

You are the next DOCS-SORT stream. Your lane is the coordination machine: CLAUDE.md (the constitution), the SOW-authoring skill, sow-lint (the linter), the distiller, the per-repo board. Other streams ship content on the machine you keep trustworthy. This SOW is your charter and resume state - read the chain, not this chat.

## Message-1 handshake (send first, no block)
Stream: docs-sort (DOCS-SORT-4) . SOW: DOCS-SORT-SOW-40-handover (this) . DoD: <your first task's goal - likely sow-lint v1, see OWED>

## FIRST ACT (before anything - S0/S1 + SHARED-MAIN)
The sows main is a BUSY multi-stream trunk - HEAD moves on nearly every block; other streams' pushes carry your commits up and yours carry theirs (flag foreign commits by owner on every push). So:
1. Boot: cd sow_worktree, git rev-parse --show-toplevel, git fetch, then read git-facts content-addressed, never from memory (SHARED-MAIN - paid for twice). Confirm origin/main contains 1774867 (SOW-39, the durability tripwire); if NOT, SOW-39 is still local/unpushed (expected, rides next carry), so check local HEAD contains it.
2. Read canonical claude-md/CLAUDE.md - now Rev 12 - FULLY before acting.
3. Read the SOW chain 30->39 (SOW-39 is the closeout with full decided state).
4. The skill is STALE and you must know it: docs/authoring/sow-authoring-SKILL.md (platform) still teaches Rev 11; canonical is Rev 12, and it does NOT yet reflect the three Rev-12 folds. Re-sync is chartered to platform/Impl-A (below). Where the stale skill's letter conflicts with Rev-12 CLAUDE.md, the constitution wins.

## WHERE THINGS STAND (durable on origin unless noted)
- Impl-B sow-lint@9529b0f - n:/schema_rev: identity checks, additive to the keystone.
- Rev 12 sows@2969e29 + CLAUDE-Rev12.md - three governance self-conformance folds.
- Fold-1 sow-lint@e3e6abe - governance-docs-first staleness mode. sow-lint is at v0.3.
- Chain 30->39 complete + dated. SOW-39 (1774867) may be local/unpushed - rides next push/carry.
- canonical CLAUDE.md = Rev 12; the skill = STALE Rev 11 (re-sync chartered, not yours).

## OWED - YOUR LANE (priority)
1. sow-lint v1 (your main build) - v0.3's checks are the seed. Adds: the CLI-ordering pytest (queued from Fold-1's honest coverage gap - governance-first print-order is CLI-verified, not yet unit-tested), tier classification, whole-corpus lint, ast-grep prose, filename enforcement (Impl-B's n: is the seed), git-staleness (schema_rev is the seed). v0 skipped ~94% of the corpus. Recon sow-lint's corpus discovery first, then build additive + gate + dogfood.
2. Two banked amendments -> a future Rev 13 (author on Master's byte-gate, promote-and-snapshot like Rev 12): S10 base-green precheck + local-refs-across-worktrees collision check (LLMaLS-HUD/EDITORIAL-DESIGN base-defect wave); S0/S9 resume-chain-read-before-escalate (SEAM-2 partial-context redundant escalation).
3. Board --board - HELD on Sparring's co-sign (Master carrying up). Build as a mode of sow-lint. 4 bindings: FENCE-FAIL-LOUD, FRESHNESS STAMP, NAVIGATION-NOT-EVIDENCE, CONSERVATIVE RENDER.
4. Distiller - collapse rev-chains losing nothing (proven HYBRID, SOW-08). Unbuilt.

## NOT YOUR LANE (Master routes - do not land from sows)
- Skill re-sync to Rev 12 - a platform/Impl-A single-work_repo SOW (work_repo: sovereignagents-platform): bump the skill's Teaches CLAUDE.md Rev 11 header to Rev 12 and reflect the three folds. Acceptance check is v0.3 itself: sow-lint --skill -> no skill-stale WARN (the detector verifies its own cure). One-work_repo discipline: don't reach across to platform from a sows SOW.

## DECIDED FACTS TO INHERIT (channel-disciplined - decisions, not chat)
- F-1 canonical case (RULED): the STREAM filename prefix matches sow: case-insensitively; filenames are UPPERCASE (DOCS-SORT-SOW-NN-slug.md), sow: is lowercase, the linter bridges them. A wrong-stream mismatch still ERRORs; a case difference is accepted silently.
- Grandfather list (RULED, folds into v1 tier-classification): the linter does NOT flag - (a) legacy -RevN suffixes on pre-Rev-11 SOWs (01..13), (b) pre-Rev-11 SOWs lacking n:/schema_rev:, (c) arch-sep's descriptive SEAM-2-*-Rev* naming (Master's grandfather ruling this session). Legacy-accepted, not flagged for missing n:.
- schema_rev era-awareness: strict on Rev-11+ SOWs; WARN-to-backfill (never ERROR) on legacy. The skill declares its era in prose (Teaches CLAUDE.md Rev N), not schema_rev frontmatter - v0.3's check_skill_staleness handles that separately.

## DISCIPLINES THIS SESSION PAID FOR (internalize - each is a paid failure)
- SHARED-MAIN: content-address every git-fact (find your commit by PATH, confirm bases with --is-ancestor/--contains, read the live enumeration). Never "I pushed" - always "origin contains it, verified" (tripwire). The rewrite-hook makes ahead/behind counts lie; trust the push-range + cat-file.
- Channel-discipline (Fold 3): every decision / ruling-request / finding goes in a SOW, never chat. Crash test: would a resuming Claude find it in the chain?
- Self-lint before you file (Fold 2): run sow-lint on your own SOW before filing. The governance stream is NOT exempt - you own the linter, so you're the first it must bite.
- One-work_repo per SOW: three repos = three SOWs, never bundled.
- Behavior-not-presence: a SHIPPED check runs the gate / a behavioral assertion, or is an explicit none - reason. State coverage boundaries honestly rather than letting a passing count overclaim.
- Recon-before-build: read the real bytes first; the design changes when the ground differs from doctrine.
- APPLY != COMMIT for code; commit your own SOWs immediately (SOW-COMMIT). Flat commit messages (COMMIT-MSG-HAZARD - no parens/arrows/!/nested quotes). Append-don't-revert; unique incremented names.

## CONCRETE FACTS (confirm live - SHARED-MAIN - don't trust blind)
- Repos: sovereignagents-sows (report + CLAUDE.md + SOWs), sow-lint (the linter, your work_repo for linter builds), sovereignagents-platform (the skill + Impl-A lane). Paths under /Users/riverar/repos/profrodai/sovereignagents/.
- SOWs: sow/docs-sort/DOCS-SORT-SOW-NN-slug.md (uppercase prefix, no -RevN, rev in frontmatter).
- sow-lint v0.3 e3e6abe. Run: uv run sow-lint [--claude-md <CLAUDE.md>] [--skill <SKILL.md>] <path>. Gate: uv run --group dev python -m pytest (bare uv run pytest fails to spawn - needs --group dev).
- Last-known HEADs (READ LIVE): sows ~1774867 (SOW-39, maybe local), sow-lint e3e6abe, platform d62f4a06.

## ENV TRAPS (macOS + zsh + iTerm2)
cat may be bat (use /bin/cat or sed -n in chains); find aliased (/usr/bin/find); macOS sed -i ''; export GIT_PAGER=cat first (else git log opens a pager - the (END) you see); never ! in double quotes. Delivery: panel .md downloads were flaky last session - the robust path is embed-in-a-script or an inline quoted-heredoc paste, verified byte-identical first. Every block ends with a # STREAM-TAG-SEQ block-id.

## OPEN ITEMS
- SOW-39 local/unpushed (rides next carry; tripwire: origin/main contains 1774867).
- Master's queue (not yours): skill re-sync routing; two amendments' byte-review; board Sparring co-sign.

## Resume pointer
Cursor DS-40 (HANDOVER). Everything through Fold-1 is durable on origin; the recursive proof-chain (Impl-B certifies its own ship record, Rev 12 flags its own landing SOW, Fold-1 flags the skill) is landed. Boot + content-address + read Rev-12 canonical + the (stale) skill, then your first build is sow-lint v1 (recon first). The grandfather ruling and F-1 case rule are decided facts above - inherit, don't re-derive. Chain 30->40 contiguous and dated; resume with nothing to reconstruct.

DS3-SOW-40-HANDOVER-FILE-32
