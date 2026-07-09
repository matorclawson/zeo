# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 6** (Master confirmed + §4 worktree correction; EXECUTION rev)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-7.md`
**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474`
**Author:** D2 Claude · **Supersedes:** `SOW-phase-d2b-watcher-Rev-5.md`. All Rev-2 rulings (4.a-4.g) + Rev-5 §1 rulings HOLD (Master confirmed).
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B) · **Doctrine:** CLAUDE.md Rev 6.

## CHANGES FROM REV-5
Master CONFIRMED the merge plan and the red-block discriminator, with one §4 correction (below) and one new obligation. (1) **§4 correction:** type-producers run in the CERTIFYING (platform/main-holding) worktree where `verify-full` executes — NOT the d2 tree (producers in the wrong tree don't help the gate). (2) **Red-reading is a DELIVERABLE:** if the projectService bulk-eslint condition appears, capture the exact failing-file list + rule histogram and bring it to Master as the 2nd data point (with D1's) for the lint-infra charter. Cleared to execute in stated order.

## §1 MASTER RULINGS (confirmed 2026-07-09 — carried from Rev-5 §1)
- **ASK 1** trigger (A) CONFIRMED + binding rider: manifest-appears routes through c3a's write-stability check (settled, not first-byte) before validate/completeness. Reuse the c3a `settleMs` primitive on the manifest file itself.
- **ASK 2** merge core NOW, CLEARED scoped-green (see §4).
- **ASK 3** `fonts-restore` CHARTERED as a Wave-1 prerequisite.
- **ASK 4** (a) chokidar skew ACCEPT (keep ^3.6.0 explicit); (b) EXDEV QUEUE `PRESENT_BEHAVIOR_UNVERIFIED`; (c) vault-symlink drift QUEUE (hygiene).

## §2 LANDED COMMITS (feat/d2-watcher-voice, gate-green, NOT yet merged)
857ec556 (c1) contract+validator · bdccaba2 (c2) idempotency+publish — the DoD re-drop refusal, proven · 35f5b71b (c3a) completeness, deterministic. Suite 85 green, typecheck clean.

## §3 REMAINING COMMITS
- **c3b** chokidar v3 wrapper (thin, ruled): watch inbound root (depth-limited) for manifest appearing → route through c3a write-stability (settled) → parseAndValidateManifest → assertFolderComplete → emit ready/error. Copies precedent watcher.ts v3 lifecycle. Only flake-carrying layer. House 200ms/2.5s test pattern.
- **c4** PostizScheduler port + dry-run stub (LOGS intended schedule for operator eyeball) + per-channel progress markers written BEFORE the atomic move (crash mid-schedule resumes, skips done channels).

## §4 MERGE PLAN (CORRECTED — cleared scoped-green; red-reading is a deliverable)
1. **In the CERTIFYING (platform/main-holding) worktree** — the tree where `verify-full` executes, NOT d2 — run the type-producers `make prisma-generate content-gen build-brand` immediately before the gate (Rev-6 §10 step 5). Fast no-op if epoch types already built; needed if the tree is fresh. Producers in the wrong worktree do NOT satisfy the gate.
2. rebase `feat/d2-watcher-voice` onto main.
3. `--no-ff` merge into main from the platform worktree.
4. `verify-full` at FULL DEPTH, **twice** (variance check).
5. **RED-READING (DELIVERABLE — proxy-fails-closed on the red).** Diagnose EVERY red against the two named foreign patterns before believing it: (i) unbuilt-types (producers not run in the certifying tree); (ii) `typescript-eslint` projectService bulk-`eslint .` — files green individually, red whole-package, in `db`/`episode-visuals` (D1 Rev 5 / F-c). **Real red anywhere in `@sa/studio` or `postiz/` BLOCKS unconditionally** — attributable, the merge's own code. **Foreign-only red on (i)/(ii) → surface to Master for scoped-green clearance; if the projectService condition appears, CAPTURE the exact failing-file list + rule histogram (cf. D1's 298-error no-unsafe-* breakdown) — 2nd data point for the F-b lint-infra charter.**

## §5 DoD — the verdict is the re-drop refusal (already proven in c2)
Drop a real day's folder, schedules on 2h cadence (stub logs; live confirms in Postiz), nothing else touched. Re-drop a PROCESSED folder, REFUSE loudly, zero double-schedule — DEMONSTRATED. Malformed/unversioned manifest, fail-closed. Crash-recovery: re-drop a partial folder, resumes, skips done channels. Manifest carries manifestVersion + brand.

## §6 STANDING (carried, not blocking — Master confirmed)
D1-C owed interface contract 5.a-f (base URL, auth+.env key, schedule endpoint+payload, channel identity+mapping, idempotency-key support, 2h-cadence anchor) routed to D1-C + operator as D1-C's deliverable; issue-first holds — land to the port boundary (stub) if absent by the issue-#2 evening. Operator: `.env` needs `SA_PIPELINE_INBOUND` + `SA_PIPELINE_PUBLISHED` (sibling paths, one volume, 4.e) before a LIVE drop only; build/tests inject tmpdirs.

## §7 RESUME POINTER (for a fresh Claude, not Master)
Base @ 86ceb474, d2 worktree, branch feat/d2-watcher-voice, HEAD 35f5b71b. Landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests: tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. Master ruled + CONFIRMED all asks (§1); cleared to execute. Order: (1) MERGE per §4 — **producers in the PLATFORM/certifying worktree**, rebase, --no-ff from platform, verify-full ×2, read reds against the two foreign patterns, capture histogram if projectService appears, @sa/studio/postiz red blocks; (2) c3b per §3 ruled spec; (3) c4. Per-commit gate = make test-studio + npm run typecheck -w @sa/studio, green + file in collected set. Stage explicit paths only (vault symlinks unstaged). No push beyond the cleared merge.
