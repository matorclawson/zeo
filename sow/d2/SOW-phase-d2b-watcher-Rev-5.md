# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 5** (Master ruled all asks; cleared to build c3b + merge core)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-6.md`
**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474`
**Author:** D2 Claude · **Supersedes:** `SOW-phase-d2b-watcher-Rev-4.md` (its §0 asks are now RULED — recorded below). All Rev-2 rulings (4.a-4.g) still HOLD.
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B)
**Doctrine:** CLAUDE.md **Rev 6** (§5/§13 dated-status-header rule adopted in this header; §10 step 5 type-producer + lint-infra conditions folded into the merge plan §4).

## CHANGES FROM REV-4
Master ruled all four Rev-4 §0 asks (recorded in §1). Adopts the Rev-6 canonical dated status header (§5/§13). ASK 1's rider changes the c3b spec (trigger routes through the write-stability check). Merge plan (§4) now carries the two known-foreign verify-full conditions Master flagged. Landed commits + DoD unchanged.

## §1 MASTER RULINGS (received 2026-07-09 — these are answers, not open asks)
- **ASK 1 — trigger shape: (A) CONFIRMED, with rider.** Watch for the manifest file appearing (depth-limited recursive) then completeness. Correct reading of 4.d; (B) watch-subdirs-then-poll reintroduces the race manifest-last exists to kill. **RIDER (binding):** the manifest-appears trigger MUST route through the write-stability check built in c3a (`settleMs` size/mtime) — "manifest appeared AND settled," not "first byte landed." Reuse c3a's stability primitive on the manifest file itself.
- **ASK 2 — merge the core NOW: CLEARED (scoped-green).** Bank the three deterministic commits before c3b so a c3b iteration keeps bisect clean. rebase onto main then `--no-ff` from the platform (main-holding) worktree then `verify-full` twice at full depth. See §4 for the two foreign-condition caveats.
- **ASK 3 — `fonts-restore`: CHARTERED as a named Wave-1 prerequisite.** Verified fetcher: pinned sources, sha-gated writes vs `fonts.manifest`, refuses on mismatch. The Wave-1 server has no sister device — hard blocker for the server, not a nicety. Same fresh-provisioning class as the §10-step-5 type-producers.
- **ASK 4 — residual dispositions:** (a) chokidar v3/v4 skew: **ACCEPT** (keep `^3.6.0` explicit; do NOT tidy — a v4 dedupe is a separate deliberate decision). (b) EXDEV cross-device rename: **QUEUE** as `PRESENT_BEHAVIOR_UNVERIFIED`; needs a real two-volume fixture; do NOT build a circular mock. (c) vault-symlink username drift + `.gitignore` gap: **QUEUE** (hygiene queue, same class as fonts-restore + one-active-location). None blocks D2-B.

## §2 LANDED COMMITS (feat/d2-watcher-voice, gate-green, NOT yet merged)
- **857ec556 (c1)** manifest contract + fail-closed validator (16 tests).
- **bdccaba2 (c2)** date-keyed idempotency + atomic publish — the re-drop refusal, the DoD core (7 tmpdir tests).
- **35f5b71b (c3a)** completeness contract, pure fs, deterministic churn detection (10 tmpdir tests).
- Full studio suite **85 green**, typecheck clean, at each commit.

## §3 REMAINING COMMITS
- **c3b — chokidar v3 wrapper (thin, ruled spec).** Watch inbound root (depth-limited) for a manifest appearing, route through write-stability (`settleMs`, ASK 1 rider), then `parseAndValidateManifest`, then `assertFolderComplete`, emit ready/error. Copies precedent `watcher.ts` v3 lifecycle. Only flake-carrying layer; hard logic already proven deterministic beneath it. House 200ms-settle / 2.5s-timeout test pattern.
- **c4 — PostizScheduler port + dry-run stub + per-channel progress markers (4.f/4.g).** Interface; stub LOGS intended schedule for operator eyeball; per-channel progress file written before the atomic move so a crash mid-schedule resumes and skips done channels. Lets the full drop-schedule-redrop-refuses DoD RUN against the stub.

## §4 MERGE PLAN (ASK 2 — cleared on scoped-green; two foreign-condition caveats)
1. **PREREQ — type-producers (Rev-6 §10 step 5, D1 Rev 4/5).** Before the first `verify-full`, run `make prisma-generate content-gen build-brand`. A fresh worktree has unbuilt generated types; skipping this reds `verify-full` with hundreds of `no-unsafe-*`/`any` errors in packages D2 never touched — FOREIGN, not the merge.
2. rebase `feat/d2-watcher-voice` onto main, then `--no-ff` merge into main from the platform (main-holding) worktree.
3. `verify-full` at FULL DEPTH, **twice** (variance check).
4. **READ any red against the two known-foreign patterns before concluding:** (i) unbuilt-types → producers not run (step 1). (ii) the `typescript-eslint` projectService bulk-`eslint .` condition (D1 Rev 5 / F-c): files green individually, red whole-package, in `db`/`episode-visuals`. **If `@sa/studio` lint is green and only foreign packages red on this condition, surface to Master, cleared on scoped-green (Master's F-c ruling).** Real red anywhere in `@sa/studio` or `postiz/` BLOCKS — that is the merge's own code and is attributable.
5. No self-merge; clearance is granted for the scoped-green case above; a real `@sa/studio` red returns to Master.

## §5 DoD — the verdict is the re-drop refusal (already proven)
Drop a real day's folder, schedules on 2h cadence (stub logs; live confirms in Postiz), nothing else touched. Re-drop a PROCESSED folder, REFUSE loudly, zero double-schedule — DEMONSTRATED (proven in c2). Malformed/unversioned manifest, fail-closed. Crash-recovery: re-drop a partial folder, resumes, skips done channels. Manifest carries manifestVersion + brand.

## §6 D1-C OWED INTERFACE CONTRACT (gates LIVE scheduler only; issue-first holds)
5.a base URL · 5.b auth + .env key name · 5.c schedule endpoint + payload · 5.d channel identity + manifest mapping · 5.e idempotency-key support (decides whether c4 progress-markers are superseded) · 5.f 2h-cadence anchor. Absent by the issue-#2 evening, D2-B lands to the port boundary (stub), idempotency PROVEN; live wires later. Routed to D1-C + operator as D1-C's owed deliverable.
**Operator NOTE:** `.env` needs `SA_PIPELINE_INBOUND` + `SA_PIPELINE_PUBLISHED` (sibling paths, one volume, 4.e) before a LIVE drop; build/tests inject tmpdirs so this gates only the live run.

## §7 RESUME POINTER (for a fresh Claude, not Master)
Base @ 86ceb474, worktree sovereignagents-d2, branch feat/d2-watcher-voice, HEAD 35f5b71b. Landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests: tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. Master has RULED all asks (§1) — no open asks remain; cleared to build. Next actions in order: (1) MERGE the core per §4; (2) build c3b per §3 ruled spec; (3) c4. Gate = make test-studio + npm run typecheck -w @sa/studio, both green + file present in collected set. Stage explicit paths only (vault symlinks stay unstaged). No push beyond the cleared merge.
