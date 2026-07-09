# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 3** (mid-build checkpoint; 3 commits landed)

> **SUPERSEDED by Rev-4** (`SOW-phase-d2b-watcher-Rev-4.md`) — same state; Rev-4 promotes the Master-facing items to explicit ASKS (§0). Read Rev-4. This kept for the diff.

**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474`
**Author:** D2 Claude · **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-4.md`
**Supersedes:** `SOW-phase-d2b-watcher-Rev-2.md` (the Master-ruled build plan; rulings still hold — this rev adds landed-state + findings). Rev-2 kept for the diff.
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B)

## CHANGES FROM REV-2
Adds mid-build landed state (commit hashes + what each proved), four residual findings surfaced during build, the remaining-commit plan, and one design decision (watcher trigger shape) proposed for Master. All Rev-2 rulings (4.a-4.g, §5 contract) still hold unchanged.

## 1. LANDED COMMITS (on feat/d2-watcher-voice, gate-green, NOT pushed)
- **857ec556 (c1)** — day-folder manifest contract + fail-closed validator. Versioned (manifestVersion) strict Zod schema `{ manifestVersion, date, brand, videos, channels:{<ch>:{text, videoRefs}} }`; `.strict()` rejects unknown keys; loud located errors. 16 tests.
- **bdccaba2 (c2)** — date-keyed idempotency gate + atomic publish. Re-drop of a date already under publishedRoot/<date>/ REFUSES loudly naming the date (the DoD core). fs.rename atomic move (same-volume sibling per 4.e); EXDEV surfaces loudly. Operates on a validated DayManifest (validate-before-idempotency is type-level). 7 tmpdir tests.
- **35f5b71b (c3a)** — completeness contract (PURE fs, no chokidar). Folder READY only when every enumerated file present AND size/mtime-stable across a settle window; broken drop (manifest names an absent file) throws naming the file (4.d). Deterministic churn detection via controlled settleMs. 10 tmpdir tests.
- Full studio suite: **85 green**, typecheck clean, at each commit.

## 2. REMAINING COMMITS
- **c3b — chokidar wrapper (thin plumbing).** Watches the inbound root, triggers on manifest appearing, runs validateManifest → assertFolderComplete → emits ready/error. Copies the precedent watcher.ts v3 lifecycle (start/stop/.close(), microtask initial, ignoreInitial). The only flake-carrying layer; kept thin because all hard logic is proven deterministic beneath it. Tested lightly with the house 200ms-settle / 2.5s-timeout pattern.
- **c4 — PostizScheduler port + dry-run stub + per-channel progress markers (4.f/4.g).** Interface; stub LOGS intended schedule (channel, time, media, text) for operator eyeball; per-channel progress file written before atomic move so a crash mid-schedule resumes and skips done channels. This is the commit that lets the full drop→schedule→re-drop-refuses DoD RUN against the stub.

## 3. DESIGN DECISION PROPOSED FOR MASTER (c3b trigger shape)
The watcher triggers on **(A) the manifest file appearing** (recursive watch, depth-limited), then runs completeness — NOT (B) watching for new subdirectories then polling. Rationale: Master 4.d ruled "manifest-written-last is the producer's contract," so the manifest's arrival IS the ready signal; completeness verifies it. (A) is simpler and directly consistent with 4.d. Building (A) unless Master corrects.

## 4. RESIDUAL FINDINGS (recorded during build; routed, not fixed in-stream)
- **chokidar v3/v4 skew.** Root node_modules has chokidar 4.0.3 (pulled transitively by typescript/tsup/csstype); studio has nested 3.6.0 (its explicit ^3.6.0, pulled by vite/rollup/prisma/etc). A file in packages/studio/src resolves the nested **v3** — same as the precedent watcher.ts — so c3b targets v3 and is consistent. The skew is inert for D2-B BUT latent: a future dedupe that bumps studio to v4 would break both the precedent and c3b's v3 idioms. Recommend: keep studio's ^3.6.0 explicit and intentional; do NOT "tidy" it. Master aware; not a blocker.
- **`.env` published/inbound root keys do not exist yet.** The idempotency + completeness modules take roots as INJECTED params (testable, no global). The watcher entrypoint (c3b/c4) needs `.env` keys — proposed `SA_PIPELINE_INBOUND` + `SA_PIPELINE_PUBLISHED`, sibling paths on one volume (4.e). `.env` is operator-owned → operator/Master declares these before live run. Stub/tests inject tmpdirs, so this does NOT block the build, only the live drop.
- **EXDEV path behaviorally unverified.** markPublished maps cross-device rename → loud refusal, but forcing a real second volume in a hermetic test is unreliable; not mock-faked (would be circular). PRESENT_BEHAVIOR_UNVERIFIED. Needs a real two-volume fixture if Master wants it exercised.
- **Vault-symlink username drift.** packages/assets/public/{anchors,compiled,music,recordings} are tracked symlinks with absolute targets baked to /Users/riverar/; regenerate to local home on provision → perpetually "modified". .gitignore ignores their dir-contents (trailing slash) but not the links. Repo-hygiene decision for Master. D2-B never stages them (explicit-path staging enforced every commit).

## 5. D1-C OWED INTERFACE CONTRACT (unchanged from Rev-2 §5; gates LIVE scheduler only)
5.a base URL · 5.b auth + .env key name · 5.c schedule endpoint + payload · 5.d channel identity + manifest mapping · 5.e idempotency-key support (decides whether c4's progress-marker logic is superseded) · 5.f 2h-cadence anchor. Issue-first: absent these by the issue-#2 evening, D2-B lands to the port boundary (stub), idempotency PROVEN; live wires later.

## 6. DoD (unchanged) — the verdict is the re-drop refusal
Drop a real day's folder → schedules on 2h cadence (stub logs; live confirms in Postiz), nothing else touched. Re-drop a PROCESSED folder → REFUSE loudly, zero double-schedule, DEMONSTRATED. Malformed/unversioned manifest → fail-closed. Crash-recovery: re-drop a partial (not-yet-published) folder → resumes, skips done channels. Manifest carries manifestVersion + brand.

## 7. RESUME POINTER
Fresh Claude resuming: base @ 86ceb474, worktree sovereignagents-d2, branch feat/d2-watcher-voice, HEAD 35f5b71b. Modules landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests in tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. Next: c3b chokidar wrapper (trigger on manifest-appearing, v3 API, thin), then c4 scheduler port+stub+progress markers. Gate = `make test-studio` + `npm run typecheck -w @sa/studio`, both must be green + file present in collected set. Stage explicit paths only (vault symlinks must stay unstaged). No push; merge on Master's clearance, certified twice at full depth.
