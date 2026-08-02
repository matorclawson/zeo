# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 4** (asks-to-Master surfaced; 3 commits landed)

**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474`
**Author:** D2 Claude · **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-5.md`
**Supersedes:** `SOW-phase-d2b-watcher-Rev-3.md` (same state + findings; Rev-3 recorded them as passive notes — Rev-4 promotes the Master-facing items to explicit ASKS so they are actionable, not merely on-disk). All Rev-2 rulings (4.a-4.g) still HOLD.
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B)

## §0 — ASKS TO MASTER (the actionable items; everything below is supporting state)
None of these BLOCK the three landed commits (already green). They gate what happens next.

- **ASK 1 — RULING: c3b watcher trigger shape.** I propose the watcher triggers on **(A) the manifest file appearing** (depth-limited recursive watch) → then runs completeness — NOT (B) watch-subdirs-then-poll. Rationale: your 4.d ruling ("manifest-written-last is the producer's contract") makes the manifest's arrival the ready-signal. **Blocks:** c3b build. **Default if you don't rule:** I build (A) — it is the low-risk reading of 4.d. Rule only if you want (B) or a variant.

- **ASK 2 — CLEARANCE: merge to main.** Three commits (857ec556, bdccaba2, 35f5b71b) are gate-green on feat/d2-watcher-voice, unpushed. Requesting clearance to rebase-then-`--no-ff` merge into main from the main-holding worktree, certified `verify-full` twice at full depth. **Blocks:** nothing downstream in D2-B (build continues on the branch); this is about banking the core. Your call whether to merge the core now or after c3b/c4.

- **ASK 3 — CHARTER CONFIRM: `fonts-restore` as a Wave-1 prerequisite.** The font-vault gap (this device's vault was unprovisioned; hand-restored from the sister device) means a fresh device / the Wave-1 server has NO font-restore path and `link-fonts` fails closed. Requesting you charter a `fonts-restore` task (verified fetcher: pinned sources, sha-gated writes vs fonts.manifest, refuses on mismatch) as a named Wave-1 prereq. **Blocks:** the Wave-1 server, not D2-B.

- **ASK 4 — DISPOSITION: three residual findings (§4).** Requesting a one-word disposition on each — ACCEPT (leave as recorded) / FIX-NOW / QUEUE: (a) chokidar v3/v4 skew, (b) EXDEV path behaviorally unverified, (c) vault-symlink username drift + .gitignore inconsistency. My recommendation on all three is ACCEPT/QUEUE (none blocks D2-B); surfacing them so the choice is yours, not mine by silence.

- **NOTE (operator, not Master):** `.env` needs `SA_PIPELINE_INBOUND` + `SA_PIPELINE_PUBLISHED` (sibling paths, one volume, per 4.e) before a LIVE drop. Build/tests inject tmpdirs, so this gates only the live run, not c3b/c4.

## 1. LANDED COMMITS (feat/d2-watcher-voice, gate-green, NOT pushed)
- **857ec556 (c1)** — manifest contract + fail-closed validator. Versioned strict Zod schema; `.strict()` rejects unknown keys; loud located errors. 16 tests.
- **bdccaba2 (c2)** — date-keyed idempotency + atomic publish. Re-drop of a published date REFUSES loudly naming the date (the DoD core). fs.rename atomic (same-volume per 4.e); EXDEV surfaces. Operates on validated DayManifest (type-level ordering). 7 tmpdir tests.
- **35f5b71b (c3a)** — completeness contract (pure fs). Folder READY only when every enumerated file present AND stable; broken drop throws naming the file (4.d). Deterministic churn via controlled settleMs. 10 tmpdir tests.
- Full studio suite **85 green**, typecheck clean, at each commit.

## 2. REMAINING COMMITS
- **c3b** — chokidar **v3** wrapper (thin). Trigger per ASK 1 → validateManifest → assertFolderComplete → emits ready/error. Copies precedent watcher.ts v3 lifecycle. Only flake-carrying layer; hard logic already proven deterministic. House 200ms/2.5s test pattern.
- **c4** — PostizScheduler port + dry-run stub (LOGS intended schedule for operator eyeball) + per-channel progress markers (4.g). Lets the full drop→schedule→re-drop-refuses DoD RUN against the stub.

## 3. RESIDUAL FINDINGS (detail behind ASK 4)
- **chokidar v3/v4 skew.** Root has 4.0.3 (transitive via typescript/tsup/csstype); studio has nested 3.6.0 (explicit ^3.6.0). A file in studio/src resolves v3 — same as the precedent — so c3b targets v3, consistent. Inert now, latent: a dedupe bumping studio to v4 breaks both. Recommend keep ^3.6.0 explicit; do NOT tidy.
- **EXDEV unverified.** markPublished maps cross-device rename → loud refusal, but a hermetic two-volume test is unreliable and a mock would be circular. PRESENT_BEHAVIOR_UNVERIFIED. Needs a real two-volume fixture if you want it exercised.
- **Vault-symlink drift.** packages/assets/public/{anchors,compiled,music,recordings} tracked symlinks baked to /Users/riverar/; regenerate to local home → perpetually modified. .gitignore ignores their dir-contents (trailing slash) not the links. D2-B never stages them (explicit-path staging every commit).

## 4. D1-C OWED INTERFACE CONTRACT (gates LIVE scheduler only)
5.a base URL · 5.b auth + .env key name · 5.c schedule endpoint + payload · 5.d channel identity + manifest mapping · 5.e idempotency-key support (decides whether c4 progress-markers are superseded) · 5.f 2h-cadence anchor. Issue-first: absent by the issue-#2 evening, D2-B lands to the port boundary (stub), idempotency PROVEN; live wires later.

## 5. DoD — the verdict is the re-drop refusal
Drop a real day's folder → schedules on 2h cadence (stub logs; live confirms in Postiz), nothing else touched. Re-drop a PROCESSED folder → REFUSE loudly, zero double-schedule, DEMONSTRATED. Malformed/unversioned manifest → fail-closed. Crash-recovery: re-drop a partial folder → resumes, skips done channels. Manifest carries manifestVersion + brand.

## 6. RESUME POINTER (for a fresh Claude, not Master)
Base @ 86ceb474, worktree sovereignagents-d2, branch feat/d2-watcher-voice, HEAD 35f5b71b. Landed in packages/studio/src/postiz/: schema.ts, validate.ts, idempotency.ts, completeness.ts (+ barrel index.ts). Tests: tests/unit/postiz-{manifest,idempotency,completeness}.test.ts. Next: c3b (per ASK 1 ruling), then c4. Gate = `make test-studio` + `npm run typecheck -w @sa/studio`, both green + file present in collected set. Stage explicit paths only. No push; merge on Master's clearance (ASK 2), certified twice at full depth.
