---
sow: asset-additions
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes:
status: HELD                 # resting: pausing on an open ruling-request (Rev 16 terminal-state)
lifecycle: ESCALATION        # genre: raising a fork for a ruling (distinct from status)
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: b23ac0e86d4eb94a61a9d82f0f48af55bef0c373
last_head_work_repo: a749cf3f96d315dfb21dd6d654f1fcb932f2022c
issue_first: true
ledger:
  - claim: remotionrod-consumers-repointed
    state: PROGRESS          # applied, NOT committed — no sha, so not SHIPPED (keystone: SHIPPED needs commit+check)
    commit: uncommitted
    check: "grep -rn RemotionRod packages apps → old-symbol hits 0 (DT-RENAME-FIX-04 [1]); promotes to SHIPPED as ducktyper@<sha> on commit + make verify-full green ×2"
---

# SOW — asset-additions Rev A · ProfRod↔HumanRod identity partition (ESCALATION, HELD on ruling)

> **Created:** 2026-07-24 · **Last-updated:** 2026-07-24 · **Status:** HELD (awaiting RULING-86 + Sparring co-sign)
> Records a blind-sweep finding and escalates one shared-contract fork. HELD, not working: the
> deterministic half (the gate-breaker) is applied but uncommitted; the load-bearing half (the IR-id
> contract) is fenced pending a co-signed ruling.

## A. What happened (the recon, byte-grounded)

A 116-file identity sweep (scripts `guide-sweep-edit-v1.py` / `-v2.py`, owned by the pre-schema
`guide-sweep` stream) substituted `\brod\b → profrod` across the codebase. ~90% is the intended,
coherent alignment of the drawn cartoon teacher to the id the pipeline already uses (`profrod`). But
`\brod\b` cannot tell the cartoon from four other meanings of "rod", and it corrupted all four:

1. **The video-human character.** `content/definitions/characters/rod/` (species `video-human`,
   role `narrator`, status `draft` — a *different character* from the cartoon) had its
   `characterId` rewritten `rod → profrod` in `bible.md`, `voice.yaml`, `relationships.yaml`, and
   was then `git mv`'d — because its new name collided with the existing cartoon dir — INTO
   `content/definitions/characters/profrod/rod/`. Result: two distinct characters both asserting
   `characterId: profrod` (a hard loader collision) and one nested inside the other.
   *Ground:* DT-RENAME-HUMAN-06 [1][2]; DT-RENAME-RECON-04 [4][5].

2. **Contact / legal email.** `rod@dreamhuggers.com` → `profrod@` in Privacy/Terms/About/
   `contactData.ts`. *Ground:* DT-RENAME-FIX-04 [3a].

3. **Transactional sender.** `RESEND_FROM_EMAIL` and `env.ts` default `rod@notifications.profrod.ai`
   → `profrod@`. A sender identity must be Resend-verified or mail delivery fails silently.
   *Ground:* DT-RENAME-FIX-04 [3a].

4. **Media-vault path.** `normalize-recordings.mjs` default + the `Makefile` `mkdir` target
   `recordings/rod` → `recordings/profrod`. But `HUMANROD_ASSETS` points at `recordings/humanrod`.
   Three different values; neither the sweep nor a plain revert is correct. *Ground:* DT-RENAME-FIX-04 [3b].

The gate broke on a *fifth*, separate incompleteness: `RemotionRod → RemotionProfRod` was renamed
only inside `render-remotion`; six downstream consumers (`ComicCover`, `BrandWatermark`,
`EnsembleStage`) still imported the old symbol → TS2724. This half is deterministic and is applied
(uncommitted): DT-RENAME-FIX-04 [1], old-symbol hits = 0.

## B. The decided partition (what RULING-86 binds)

Operator-directed and byte-consistent: **the cartoon teacher is `profrod`; the video-human host
is `humanrod`; the two contact/sender email addresses are a named exception and keep `rod@`.**
The code registries already honour this split in HEAD (`PROFROD_ASSETS` = cartoon sprites,
`HUMANROD_ASSETS` = human clips under `recordings/humanrod`) — the sweep damaged the *char-def*
and *path/email* layers, not that split.

## C. The fork this SOW escalates (what RULING-86 must NOT close blind)

Renaming the human to `humanrod` is **not** a file rename. The compiled IR currently keys the
video-human as `profrod`: `"id": "profrod"` in `.ir.json` fixtures, `VIDEO_ASSETS = { profrod:
HUMANROD_ASSETS }`, `resolveVideoAsset(state.characterId, …)`. Retargeting to `humanrod` forces
**regenerating compiled IR fixtures** and changing the resolver key — compiled artifacts that
sibling worktree branches also consume. That is a shared-contract change across worktrees, so it
is fenced here and handed up for a co-signed ruling rather than executed stream-local.

**Also unverified (must-report, §7):** `SA_MEDIA_ROOT` was empty in the working shell (DT-RENAME-HUMAN-06 [3]),
so the vault dirs (`recordings/humanrod` vs `rod`) could not be read. The path fix is pending env-load.

## D. Fix plan (once RULING-86 lands + co-sign — reversible, one concern each, verified between)

1. Un-nest + rename: `git mv characters/profrod/rod → characters/humanrod`.
2. Restore the human's identity: `characterId: profrod → humanrod` in its bible/voice/relationships
   frontmatter (and reconcile the draft prose that conflated the two).
3. Revert the email super-exception: emails + `RESEND_FROM_EMAIL` back to `rod@`.
4. Vault path → `recordings/humanrod` (NOT sweep's `profrod`, NOT pre-sweep `rod`) — after env-verify.
5. Agent service `services/character-agents/rod/` — resolve which character it embodies, then key it
   `profrod` (cartoon) or `humanrod` (human) accordingly. Do not guess.
6. [co-sign-gated] IR-contract change: regenerate fixtures, repoint the resolver key.
7. `make verify-full` green ×2, ending on frames.

## E. Cross-worktree sequencing

This branch renames physical files and (pending) vault dirs. Sibling worktree branches reference
the old paths / the `profrod`-keyed IR. On RULING-86 landing, they rebase onto it; the vault
`git mv` is recorded here so a sibling knows the physical move happened.

## F. Channel audit
All decisions / ruling-requests this session are filed in this SOW chain: **yes**, except the
hands-on gate-repair blocks (DT-RENAME-*), which are terminal working-record and are summarised
here with their block-ids for provenance.

## G. Resume pointer
A fresh Claude resumes at §D step 1 once RULING-86 lands + Sparring co-signs. The gate-breaker
fix (§A, item 5) is applied but uncommitted — commit it first (it lands in `sovereignagents`, so
its ledger ref is `ducktyper@<sha>`), verify ×2, then proceed down §D. Find your commit by
path, never position (§SHARED-MAIN) — the work trunk is busy.
