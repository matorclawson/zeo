# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 7** (merge-ordering ruled: HOLD merge, build c3b+c4)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-8.md`
**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474` (rebase target CHANGES on clearance — see §0)
**Author:** D2 Claude · **Supersedes:** `SOW-phase-d2b-watcher-Rev-6.md`. All prior rulings HOLD.
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B) · **Doctrine:** CLAUDE.md Rev 6.

## §0 MERGE-ORDERING RULING (asked by D2 on orientation; ruled by Master 2026-07-09)
**QUESTION:** merge orientation found platform main @ 86ceb474 coincident with `feat/seam-2-brand-token-data` (active seam-2 worktree parked there) AND D1 (`feat/d1-authoring-tooling` @ b9944666) ahead of main, mid-F-b lint-diagnosis. Is D2-B cleared to move main now, or does D1/SEAM-2 sequence ahead?
**RULING — sequence is D1 → D2-B; SEAM-2 is NOT a peer.**
- **SEAM-2** sits AT main's tip with zero commits ahead — a branch parked at the tip is not a merge contender. It merges later on its own clearance, rebasing onto whatever main is by then. Cannot race D2-B. (Correctly flagged, correctly benign.)
- **D1 sequences FIRST** and it is NOT arbitrary: D1's merge is the first real test of the F-b projectService question, and D1-A is a TINY change (docs .md + scoped-lint ruling) — the cleanest possible probe. Merging D2-B's larger `@sa/studio` change first would confound "foreign projectService condition" vs "something in the studio merge" (two variables). D1-first isolates the lint condition on the smallest change; D2-B then certifies against a main that already absorbed D1 — one variable at a time. Same discipline D2 used banking its deterministic core before the flake layer.
**ACTION (ruled):** HOLD the merge. Build c3b + c4 on the branch while D1 merges — the hold blocks NOTHING downstream (build continues on-branch). On Master's clearance AFTER D1 lands, rebase onto the **POST-D1 main** (NOT today's 86ceb474), and merge the COMPLETE D2-B (core + c3b + c4) as ONE certified unit — one merge, one certification, strictly better than core-now/rest-later in two passes. D2-B's merge then becomes Master's 2nd data point on the lint condition, on the complete stream.

## §1 CURRENT ACTION (revised by §0): BUILD, don't merge
Order on-branch: (1) c3b; (2) c4. Merge is HELD pending D1-land + Master clearance + rebase onto post-D1 main. Per-commit gate unchanged: `make test-studio` + `npm run typecheck -w @sa/studio`, green + file in collected set, explicit-path staging (vault symlinks unstaged).

## §2 MASTER RULINGS (carried, all HOLD)
- **ASK 1** trigger (A) + binding rider: manifest-appears routes through c3a write-stability (settled, not first-byte) before validate/completeness.
- **ASK 2** merge core: CLEARED but now HELD behind D1 per §0; rebase target becomes post-D1 main.
- **ASK 3** `fonts-restore` CHARTERED (Wave-1 prereq).
- **ASK 4** (a) chokidar skew ACCEPT; (b) EXDEV QUEUE `PRESENT_BEHAVIOR_UNVERIFIED`; (c) vault-symlink drift QUEUE.

## §3 LANDED COMMITS (feat/d2-watcher-voice, gate-green, HELD for merge)
857ec556 (c1) contract+validator · bdccaba2 (c2) idempotency+publish (DoD re-drop refusal, proven) · 35f5b71b (c3a) completeness, deterministic. Suite 85 green.

## §4 REMAINING COMMITS (build these NOW, on-branch)
- **c3b** chokidar v3 wrapper (thin, ruled): watch inbound root (depth-limited) for manifest appearing → route through c3a write-stability (SETTLED) → parseAndValidateManifest → assertFolderComplete → emit ready/error. Copies precedent watcher.ts v3 lifecycle. Only flake-carrying layer. House 200ms/2.5s test pattern.
- **c4** PostizScheduler port + dry-run stub (LOGS intended schedule for operator eyeball) + per-channel progress markers written BEFORE the atomic move (crash mid-schedule resumes, skips done channels).

## §5 MERGE PLAN (deferred; executes on clearance after D1 lands)
Rebase onto POST-D1 main (not 86ceb474). Type-producers `make prisma-generate content-gen build-brand` in the CERTIFYING (platform) worktree immediately before the gate. `--no-ff` from platform. `verify-full` FULL DEPTH ×2. RED-READING (deliverable): diagnose every red against (i) unbuilt-types, (ii) projectService bulk-eslint (files green individually, red whole-package in db/episode-visuals); `@sa/studio`/`postiz/` red BLOCKS unconditionally; foreign-only red → surface to Master with the failing-file list + rule histogram (2nd data point for F-b).

## §6 DoD — the re-drop refusal (already proven in c2)
Drop a real day's folder → schedules on 2h cadence (stub logs; live confirms), nothing else touched. Re-drop a PROCESSED folder → REFUSE loudly, zero double-schedule — DEMONSTRATED. Malformed/unversioned manifest → fail-closed. Crash-recovery: re-drop a partial folder → resumes, skips done channels. Manifest carries manifestVersion + brand.

## §7 STANDING (carried, not blocking)
D1-C interface contract 5.a-f routed to D1-C + operator (issue-first: land to port boundary if absent by issue-#2 evening). Operator: `.env` `SA_PIPELINE_INBOUND`/`SA_PIPELINE_PUBLISHED` before a LIVE drop only.

## §8 RESUME POINTER (for a fresh Claude, not Master)
Base @ 86ceb474, d2 worktree, branch feat/d2-watcher-voice, HEAD 35f5b71b. Landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests: tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. **MERGE IS HELD** — sequence D1→D2-B (Rev-7 §0); build c3b+c4 on-branch NOW, merge onto POST-D1 main on Master's clearance after D1 lands. Order: (1) c3b per §4 ruled spec (trigger A via c3a stability check); (2) c4; (3) held merge per §5. Gate = make test-studio + npm run typecheck -w @sa/studio. Explicit-path staging only.
