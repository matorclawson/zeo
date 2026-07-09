# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 2** (Master-ruled; CLEARED TO BUILD)

> **SUPERSEDED by Rev-3** (`SOW-phase-d2b-watcher-Rev-3.md`) — Rev-2 rulings (4.a-4.g) still HOLD; Rev-3 adds landed-commit state + residual findings. Build from Rev-3. This kept for the diff.

**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474` (verified)
**Author:** D2 Claude · **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-3.md`
**Supersedes:** `SOW-phase-d2b-watcher-Rev-1.md` (the design-for-ruling; now superseded — Rev-1 kept for the diff per §5, do not build from it).
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B)

## CHANGES FROM REV-1 (Master's ruling, folded)
- 4.b Node worker is now a RULING with doctrine reason: idempotency + fail-closed validation must be gate-covered TS, not n8n nodes escaping `verify-full`. n8n (if ever) lives behind the port as one `PostizScheduler` impl.
- 4.c Schema gains binding `manifestVersion` from v1 (contract-evolution safety). Canonical shape named (§3).
- 4.d Completeness hardened: manifest-written-LAST is the producer's CONTRACTUAL obligation; `stabilityThreshold` raised to SECONDS; fail-closed on an enumerated file that never appears within a timeout (broken drop, not wait-forever).
- 4.e Key on `date` from the MANIFEST (not folder name — folders rename, dates are identity). `published/` is an EXTERNAL sibling of the inbound root, path named in `.env` (not repo, not vault).
- 4.g Master pushed past Rev-1's "accept for v1": option (i) incremental per-channel progress markers, minimally scoped. Superseded by Postiz idempotency keys if 5.e delivers them.
- 4.f Stub must LOG what it would schedule (operator-eyeball-able before any real post).
- §5 The six surface items are now D1-C's OWED interface contract to D2-B (Master-routed). Issue #2 never held for them.
- §7 Font-vault gap PROMOTED to a chartered Wave-1 prerequisite (`fonts-restore`). `@sa/voice` CHANGES D2-A recon scope (recon both before the port; duration fork waits on it).

## 1. SCOPE (ruled)
A tested Node worker in `@sa/studio` (4.a/4.b): watches an inbound day-folders root, validates a versioned manifest fail-closed, schedules on the 2h cadence via a `PostizScheduler` PORT (stub now, live when D1-C's surface lands), moves processed folders to an external `published/`. Idempotent BY CONSTRUCTION — re-drop refuses, proven not designed. The watcher does NOT render (videos arrive pre-made).

## 2. PIPELINE (five stages; API isolated behind the port)
1. **Directory watch** — copy the SHAPE of `packages/studio/src/preview/watcher.ts` (chokidar `^3.6.0`, `ignoreInitial:true`, keep-last-good-on-error philosophy). Directory not single-file.
2. **Completeness contract (4.d)** — READY iff manifest present AND every enumerated file present AND write-stable. Producer contract: MANIFEST WRITTEN LAST. `stabilityThreshold` in seconds. Timeout on a missing enumerated file → fail-closed (broken drop).
3. **Manifest validate — FAIL CLOSED** — malformed/missing/unknown-`manifestVersion` → error, DO NOT schedule, leave in place.
4. **Idempotency gate (4.e)** — key on manifest `date`. `published/<date>/` exists → REFUSE loudly, zero schedule.
5. **Schedule via port (4.f)** — `PostizScheduler` iface; dry-run stub LOGS intended schedule (channel, time, media, text) so the operator eyeballs scheduling logic before any live post. Per-channel progress markers written before move (4.g).
6. **Atomic move to external `published/`** — rename is the record.

## 3. MANIFEST SCHEMA (4.c, ruled)
`{ manifestVersion, date, brand, videos: [ordered], channels: { <channel>: { text, videoRefs } } }`
- `manifestVersion` — from v1; unknown version fails closed.
- `date` — the identity (idempotency key).
- `brand` — seeded now (D3-A hook), SA-only today; Day-3 multi-brand additive.

## 4. CRASH-RECOVERY (4.g, ruled — option i, minimal)
As each channel is confirmed scheduled, write its key into a `progress` file in the folder BEFORE the atomic move. On re-drop of a folder NOT yet in `published/`: read `progress`, skip already-scheduled channels, resume the rest. Same public-embarrassment class as double-scheduling, so it's closed for Monday, not deferred. NOTE: if Postiz supports idempotency keys (5.e), that supersedes this — delete the marker logic then.

## 5. D1-C OWED INTERFACE CONTRACT (Master-routed; gates LIVE scheduler only)
5.a base URL · 5.b auth model + the `.env` key name (secrets from operator env, never hardcoded/echoed) · 5.c schedule endpoint + payload · 5.d channel identity + manifest mapping · 5.e idempotency-key support (decides 4.g) · 5.f 2h-cadence anchor (first slot, tz, scheduled-time vs wall-clock).
**Issue-first:** absent these by the issue-#2 evening, D2-B lands to the port boundary with idempotency PROVEN against the stub; live wires later. Issue #2 not held.

## 6. DoD (the verdict is the idempotency proof)
- Drop a real day's folder → schedules itself on 2h cadence (stub: logs intended schedule; live: confirmed in Postiz), nothing else touched.
- **Re-drop a PROCESSED folder → REFUSE loudly, zero double-schedule — DEMONSTRATED, not designed.**
- Malformed/unversioned manifest → fail-closed, no partial schedule.
- Crash-recovery: re-drop a partially-scheduled (not-yet-published) folder → resumes, skips done channels.
- Manifest carries `manifestVersion` + `brand`.

## 7. BUILD SEQUENCE
Stages 1-3+6 (watch → completeness → validate → idempotency gate → move) + stage 5 against the stub → PROVE idempotency + crash-recovery against the stub → then wire live impl on the §5 surface. Recon the studio package layout first (entrypoint wiring, tsconfig, test setup) before writing worker code. One concern per commit, embedded gates, `verify-full` at full depth. No push; merge rebase-then-`--no-ff` on Master's clearance, certified twice.

## 8. QUEUED (routed, not built here)
- `fonts-restore` — chartered Wave-1 prerequisite (verified fetcher: pinned sources, sha-gated writes vs `fonts.manifest`, refuses on mismatch). The server has no sister device.
- D2-A — its own SOW rev: recon BOTH `@sa/voice` (`packages/voice`) AND `episode-materializer` before proposing the port; duration-policy fork surfaced pre-build for Master's ruling. Yields to D2-B.
