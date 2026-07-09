# SOW · D2-B · Postiz Stage-1 Watcher — **Rev 1** (recon-grounded build plan for Master ruling)

> **SUPERSEDED by Rev-2** (`SOW-phase-d2b-watcher-Rev-2.md`, 2026-07-09) — Master ruled all seven points; Rev-2 is the build source. This Rev-1 is retained only for the diff (pre-ruling design). DO NOT build from this file.

**Stream:** D2 (`feat/d2-watcher-voice`, worktree `sovereignagents-d2`) · **Base:** main @ `86ceb474` (verified)
**Author:** D2 Claude · **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-2.md`
**Parent pack:** `next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md` (Rev 2, §D2-B)
**Priority:** D2-B is the Day-2 PRIORITY (Monday's autopilot); D2-A (voice) yields to it. This SOW covers D2-B only; D2-A recon + duration-fork ships as a separate rev.

---

## 1. SPAWN + PROVISIONING (done, verified)
- Spawn gate: issue #1 shipped — confirmed by operator. D2 unlocked.
- Worktree ritual (5 steps) discharged: worktree cut from `origin/main` @ `86ceb474`; `.env` copied deduped (144 lines, `SA_MEDIA_ROOT` count=1 → `/Users/rodrivera/Documents/SA_Media`); `npm ci` clean (1740 pkgs); fonts restored from sister device + **71 faces sha-verified against `fonts.manifest`** (vault was unprovisioned on this device — see §7 residual); `make doctor` green.
- Engine question settled by repo bytes: engines pin is a floor (`node >=22`), no `.nvmrc`/volta/CI pin exists, `make doctor` passes node v24.14.1. Node 24 is the certified line. `npm 10.2.3 < 10.9` floor is unenforced by the gate — recorded, non-blocking.

## 2. RECON FINDINGS (bytes, cited)
**2.1 The chokidar precedent — `packages/studio/src/preview/watcher.ts` (224 lines).**
- It watches a SINGLE FILE (`filePath`), not a directory (`chokidar.watch(this.filePath, …)`, L47). D2-B watches a DIRECTORY. **We copy its SHAPE, not its structure.**
- Options: `ignoreInitial: true`, `awaitWriteFinish: { stabilityThreshold: 50, pollInterval: 20 }` (L48-49). The 50ms threshold is tuned for a human saving a YAML edit — **too short for a day-folder drop** (several large videos landing over seconds; 50ms fires on a half-copied file).
- Error philosophy worth copying verbatim (L10-14, `refresh()`): a parse error emits an `error` event and KEEPS last-good state — never wipes, never emits a phantom "everything changed" burst. The watcher's fail-closed-on-malformed-manifest requirement is the same instinct.
- chokidar `^3.6.0` already declared in `@sa/studio` package.json (L89). Dependency exists; no new-dependency checkpoint for chokidar.

**2.2 Render entry — `packages/hud-sm-shorts/src/render/render.mjs` (context, not hot path).**
- `--brand` threads via `process.env.SA_ACTIVE_BRAND` (L26); `--post` via `extract-post.mjs` (L29-32). Make targets: `make hud-sm-shorts-render post=YYYY-MM-DD [format=...] [quality=...]` (Makefile L1261-1263).
- **Implication for D2-B: the watcher does NOT render.** The day-folder arrives with videos ALREADY produced + per-channel text + manifest. D2-B's job is to SCHEDULE pre-made artifacts. Render-entry knowledge belongs to D2-A/the pipeline, and its absence from D2-B's hot path shrinks this build.

**2.3 Postiz surface — ZERO in-repo (greenfield, as §0.4 predicted).**
- No postiz reference in any `.ts/.mjs/.json/.md/.yaml/Makefile` (grep empty). No postiz/schedule/coolify env keys in `.env` (grep empty). No `published/`/day-folder/manifest CONVENTION in code (the `manifest` grep hits are course CONTENT about agent design, not our pipeline).
- **This is the load-bearing dependency (see §5).** D1-C stood up the Coolify Postiz instance but has exposed NOTHING to this repo: no client, no config, no endpoint contract. The watcher's scheduling leg cannot be built against a known API surface because there is no known API surface in-repo yet.

## 3. BUILD PLAN (proposed — for Master ruling, not yet built)
The watcher is a pipeline of five stages; the API boundary is isolated behind a port so everything before it builds and PROVES now.

1. **Directory watch (copy `watcher.ts` shape).** chokidar on the inbound day-folders root, `ignoreInitial: true`. **Completeness contract, not bare write-finish:** a day-folder is READY only when its `manifest` is present AND every file the manifest enumerates exists on disk AND is write-stable. (Proposed: watch for the manifest as the last-written sentinel + verify enumerated files present + a longer `stabilityThreshold`. Exact strategy is ruling 4.d.)
2. **Manifest parse + validate — FAIL CLOSED.** Malformed/missing manifest → emit error, DO NOT schedule, leave folder in place (copy `watcher.ts`'s keep-last-good instinct). Schema seeded with a **`brand` field NOW** (D3-A forward hook — even though only SA uses it today, so Day-3 multi-brand is additive not rework).
3. **Idempotency gate — REFUSE, don't double-schedule.** Key on folder-name/date. A day already represented in `published/` REFUSES re-scheduling with a loud message. This is the most publicly embarrassing failure this pipeline can produce (double-posting every channel), so it is IN THE DoD, proven by re-dropping a processed folder and confirming refusal — not merely designed.
4. **Schedule via server-side Postiz API (behind a PORT).** `PostizScheduler` interface: schedule N posts on the 2h cadence across channels. Real implementation wired when D1-C's surface lands (§5); a stub/dry-run implementation lets stages 1-3 + 5 build and the idempotency proof RUN now.
5. **Atomic move to `published/`.** On confirmed schedule, move the folder via atomic rename (rename is the idempotency RECORD — presence in `published/` is what stage 3 keys on; crash-safety per ruling 4.g).

**Infra form (n8n vs small Node worker):** operator's infra preference — ruling 4.b. Recommendation: a small Node worker in `@sa/studio` (reuses the chokidar precedent + existing dep + TS toolchain; keeps idempotency logic in tested code rather than n8n nodes). Stated as recommendation, not decision.

## 4. RULINGS REQUESTED (Master, with operator taste where noted)
- **4.a Package location.** New `@sa/studio` watcher entry (reuses chokidar dep + precedent), or a new package? (Recommend: extend `@sa/studio`.)
- **4.b Infra form.** Node worker vs n8n (operator infra preference).
- **4.c Manifest schema.** Approve the seeded field set: per-channel text mapping, ordered video list, `date`, and `brand` (D3-A hook). What is the canonical set?
- **4.d Completeness detection.** Manifest-as-last-sentinel + enumerated-file check + longer `stabilityThreshold` — approve or specify. (This is the single biggest correctness risk: schedule on a half-copied folder = broken post.)
- **4.e Idempotency key + `published/` location.** Folder-name/date as key; where does `published/` live (inbound root sibling? vault? repo-external)?
- **4.f Port-with-stub decomposition.** Approve building stages 1-3+5 against a `PostizScheduler` stub now (so the idempotency DoD runs) with the live impl gated on §5. This is the proposed way to make progress WITHOUT the API surface.
- **4.g Crash-mid-schedule edge.** If the process dies AFTER some channels are scheduled but BEFORE the folder moves to `published/`, a re-drop would re-schedule the already-done channels. Options: (i) manifest gets a per-channel scheduled-marker written incrementally; (ii) accept + document as a known manual-recovery case for v1; (iii) require Postiz-side idempotency keys (depends on 5). Ruling shapes stage 4/5.

## 5. EXTERNAL DEPENDENCY — the D1-C Postiz API surface (BLOCKS stage 4 live impl only)
The watcher cannot schedule against a real instance until D1-C / operator provides. Named explicitly so it doesn't ambush the issue-#2 evening:
- **5.a** Instance base URL (the Coolify server-side Postiz endpoint).
- **5.b** Auth model + secret handling — API key/OAuth? Secrets come from operator env, NEVER hardcoded/echoed (§8-2). What env key name should the watcher read?
- **5.c** Schedule endpoint + payload shape — the actual call to schedule a post at a time, with media + text.
- **5.d** Channel identity — how a channel is addressed in the API (id? name?) and how the manifest's per-channel text maps to it.
- **5.e** Does Postiz support an idempotency key on schedule? (Directly decides 4.g.)
- **5.f** 2h-cadence anchor — first-slot time + timezone; does the cadence anchor to a scheduled time or wall-clock-now?

**Per §0.1 (issue-first):** if 5.a-5.f are not available before the issue-#2 evening, D2-B lands to the port boundary (stages 1-3+5 built + idempotency PROVEN against the stub) and the live scheduler wires when the surface arrives. Issue #2 is NOT held for the Postiz API.

## 6. DoD (D2-B)
- Operator drops a real day's folder → the day schedules itself on the 2h cadence, confirmed in Postiz, nothing else touched (the render/live-post is the verdict, not green logs).
- **Idempotency proof:** re-drop a PROCESSED folder → watcher REFUSES loudly, zero double-schedule. In the DoD, not just design.
- Malformed manifest → fail-closed, no partial schedule.
- Manifest carries `brand` (D3-A additive).

## 7. RESIDUAL FINDINGS (recorded, not fixed — outside D2-B scope)
- **Font vault gap:** this device's vault was unprovisioned (had 4 unrelated JetBrains woff2, needed 71 sha-pinned faces). Restored from sister device this session. The GENERAL gap — a fresh device/the Wave-1 server has no font-restore path and `link-fonts` fails closed — is real and will bite the server charter (which names the vault a "THIRD `SA_MEDIA_ROOT`"). Recommend a separate `fonts-restore` task (verified fetcher: pinned sources, sha-gated writes, refuses on mismatch). NOT built here — routed to Master as a queue item.
- **`@sa/voice` package exists** (`packages/voice`, `@sa/voice`) — noted for D2-A recon; the pack says voice is episode-only in `episode-materializer`, but a dedicated voice package exists too. D2-A recon resolves whether the minimal port lives there. Recorded, not chased (D2-B priority).
- **`npm 10.2.3 < 10.9` engine floor** — unenforced by doctor, non-blocking.
- **docker daemon not running** — School/Supabase only; D2-B/D2-A don't touch it.

## 8. NEXT
On Master's rulings (§4) + the D1-C surface (§5): build stages 1-3+5 + `PostizScheduler` stub, prove idempotency, then wire live. SEPARATELY: D2-A recon (materializer voice stages + `@sa/voice`) + the duration-policy fork ships as its own SOW rev for Master's pre-build ruling — NOT fabricated here.
