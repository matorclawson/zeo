# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 8** (merge-readiness confirmed; sows committed; merge still HELD)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474` (rebase target CHANGES to post-D1 main on clearance — §0/§5)
**Author:** D2 Claude · **Supersedes:** `SOW-phase-d2b-watcher-Rev-7.md`. All prior rulings HOLD.
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B) · **Doctrine:** CLAUDE.md Rev 6.

## §0 FOR MASTER (status confirmations Master is waiting on — new since Rev-7)
- **Merge-ordering ruling ACKNOWLEDGED + recorded** (Rev-7 §0): sequence D1 → D2-B; SEAM-2 not a peer; HOLD merge, build c3b/c4; rebase onto POST-D1 main on clearance. Unchanged, holding.
- **Merge-readiness CONFIRMED by orientation (read-only, [D2B-R34]).** Before stopping I verified the merge ground so it's ready the moment you clear post-D1: platform (certifying) worktree is on `main`, clean, HEAD `86ceb474` (certified tip); local main == origin/main (0/0, no stale-main hazard); exactly the THREE D2-B commits (857ec556, bdccaba2, 35f5b71b) are ahead of main — not more, not fewer; d2 tree clean apart from the known vault symlinks; the type-producer targets exist under the ruled names (`content-gen`, `build-brand`, `prisma-generate` in the platform Makefile). **SEAM-2 is coincident-not-ahead** (parked at 86ceb474, zero commits ahead — confirmed not a merge peer). So on clearance the merge is: producers-in-platform-tree → rebase onto post-D1 main → `--no-ff` → `verify-full ×2` → red-reading deliverable. No orientation surprises expected; the tree is ready.
- **Sows repo COMMITTED.** The D2-B Rev-1→7 chain + D1 chain + DOCS-SORT + master-state docs were already committed in `8293445` (at origin/main, pullable). Tonight's new files (CLAUDE.md Rev4-6 + SEAM-2 arch-sep checkpoint) committed in `f64189b`; its message was AMENDED from an overclaiming version to describe only its own 4 files (the prior message described the whole session, not the commit). **PUSH STATUS:** `f64189b` is local-only at write time (origin/main still `8293445`) — operator push needed for the CLAUDE.md Rev4-6 + SEAM-2 content to reach origin/the other desktop. Flagged as the remaining durability step.

## §1 CURRENT STATE: merge HELD, build c3b/c4 next (fresh session)
Merge held behind D1 (Rev-7 §0). c3b + c4 build on-branch, recommended fresh session (c3b is the flake-carrying layer; no clock forces it — the hold removed the time pressure). Per-commit gate unchanged: `make test-studio` + `npm run typecheck -w @sa/studio`, green + file in collected set, explicit-path staging (vault symlinks unstaged).

## §2 MASTER RULINGS (carried, all HOLD)
- **ASK 1** trigger (A) + binding rider: manifest-appears routes through c3a write-stability (settled, not first-byte).
- **ASK 2** merge core: CLEARED, HELD behind D1 (§0); rebase target = post-D1 main.
- **ASK 3** `fonts-restore` CHARTERED (Wave-1 prereq).
- **ASK 4** (a) chokidar skew ACCEPT; (b) EXDEV QUEUE `PRESENT_BEHAVIOR_UNVERIFIED`; (c) vault-symlink drift QUEUE.

## §3 LANDED COMMITS (feat/d2-watcher-voice, gate-green, HELD for merge)
857ec556 (c1) contract+validator · bdccaba2 (c2) idempotency+publish (DoD re-drop refusal, proven) · 35f5b71b (c3a) completeness, deterministic. Suite 85 green.

## §4 REMAINING COMMITS (build on-branch, fresh session)
- **c3b** chokidar v3 wrapper (thin, ruled): watch inbound root (depth-limited) for manifest appearing → route through c3a write-stability (SETTLED) → parseAndValidateManifest → assertFolderComplete → emit ready/error. Copies precedent watcher.ts v3 lifecycle. Only flake-carrying layer. House 200ms/2.5s test pattern.
- **c4** PostizScheduler port + dry-run stub (LOGS intended schedule for operator eyeball) + per-channel progress markers written BEFORE the atomic move.

## §5 MERGE PLAN (deferred; executes on clearance after D1 lands)
Rebase onto POST-D1 main (not 86ceb474). Type-producers in the CERTIFYING (platform) worktree immediately before the gate. `--no-ff` from platform. `verify-full` FULL DEPTH ×2. RED-READING (deliverable): every red diagnosed against (i) unbuilt-types, (ii) projectService bulk-eslint (green individually, red whole-package in db/episode-visuals); `@sa/studio`/`postiz/` red BLOCKS unconditionally; foreign-only red → surface to Master with failing-file list + rule histogram (2nd data point for F-b).

## §6 DoD — the re-drop refusal (already proven in c2)
Drop a real day's folder → schedules on 2h cadence (stub logs; live confirms), nothing else touched. Re-drop a PROCESSED folder → REFUSE loudly, zero double-schedule — DEMONSTRATED. Malformed/unversioned manifest → fail-closed. Crash-recovery: re-drop a partial folder → resumes, skips done channels. Manifest carries manifestVersion + brand.

## §7 STANDING (carried, not blocking)
D1-C interface contract 5.a-f routed to D1-C + operator (issue-first: land to port boundary if absent by issue-#2 evening). Operator: `.env` `SA_PIPELINE_INBOUND`/`SA_PIPELINE_PUBLISHED` before a LIVE drop only.

## §8 RESUME POINTER (for a fresh Claude, not Master)
Base @ 86ceb474, d2 worktree, branch feat/d2-watcher-voice, HEAD 35f5b71b. Landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests: tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. **MERGE HELD** — sequence D1→D2-B, merge onto POST-D1 main on Master's clearance; orientation already confirms readiness (§0). Order: (1) c3b per §4 ruled spec (trigger A via c3a stability check); (2) c4; (3) held merge per §5. Gate = make test-studio + npm run typecheck -w @sa/studio. Explicit-path staging only. **Open operator step:** push the sows repo so f64189b (CLAUDE.md Rev4-6 + SEAM-2) reaches origin.
