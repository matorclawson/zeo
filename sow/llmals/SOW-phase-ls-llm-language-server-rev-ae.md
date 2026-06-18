# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AE)

**Status:** 🟢 **Gate hardened against the failure-class that produced the red.** `npm test` now typechecks before vitest (`pretest → tsc --noEmit`), shipped `a3caf4c6`, tsc clean (no latent errors surfaced), 195 passed on `feat/ls-notation`. The re-derive (`da9191aa` + hotfix `3a91a115`) remains green; this rev records the *structural* fix to the gate gap that let the re-derive's missing export reach runtime, plus the sharpened lesson.

**Supersedes:** Rev AD. Carries forward §F.2(a), §F.1/§N, the §Z lineage, §L, and the two routed cross-lane asks.

---

## the lesson, sharpened — and made structural

Rev AD banked "verify the shipped set against the branch, not the sandbox." Correct, but two refinements make it durable.

**1. It's the verify-against-the-real-thing-not-a-proxy family.** The re-derive verified green in the sandbox, but the sandbox was a *proxy* for the branch and had drifted *ahead* of it (the `emit.ts` `export` keywords existed in the sandbox, not on the branch). The check passed against the proxy while the real thing was broken. This is the same failure-class the program keeps hitting in new locations: the harness that cropped the screenshot, the metric green while the render was wrong, the printed-comment gate, the self-skipping test that proved nothing until it ran against the real committed 923 (the §F.2 keystone). Every one is *the thing I verified against wasn't the thing that ships.* The durable form: **the verification ground truth must be the shipped artifact, not a convenient proxy that can drift ahead of it.** That is why the sidecar round-trip running *on-tree against the committed artifact* is the verdict that counts, and the sandbox run was only a hint.

**2. The structural cause was a gate that doesn't typecheck — and the fix is structural, not behavioral.** A missing named export is a type error `tsc` catches at build. But `npm test` ran `vitest run` only, and vitest's transform doesn't typecheck, so the error surfaced as a runtime `undefined` ("episode has no 'undefined' block") — and *only because* a round-trip test happened to exercise the import. Uncovered code importing the same missing export would have shipped green. AD's discipline-fix ("diff each new file's imports against the branch's exports by hand") is behavioral — it asks you to remember. The structural fix is the move the program keeps converging on (the commit-gate that aborts vs the printed comment; the enclosure-probe committed to the harness): **make the gate itself check, so it can't be bypassed.**

**The fix, shipped (`a3caf4c6`):** a `pretest` hook so `npm test` runs `tsc -p tsconfig.json --noEmit` before vitest. The whole class — missing exports, bad imports, type mismatches — now fails loud at build regardless of test coverage. Proven against the exact bug: injecting a fake missing export fails `pretest` with `error TS2305: ... has no exported member`, and vitest never runs. Had this been in place, `da9191aa` would have failed `npm test` before commit instead of landing red. The operator's existing pre-commit command now *is* a typechecking gate — no new muscle memory, nothing to remember.

---

## roadmap (Rev AE) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | re-derive `moments = f(labels)` | ✅ green on-tree (`da9191aa` + `3a91a115`); episode + sidecar round-trips pass byte-for-byte. |
| LS | **gate typecheck** (`pretest → tsc --noEmit`) | ✅ **shipped** (`a3caf4c6`); `npm test` fails missing-export/bad-import at build, not runtime. |
| LS·scene-engine | LS-12c — visual-intent render | ⏸ blocked on scene-engine stage-able vocab (recon routed). Builds on the verified lowering, behind a typechecking gate. |
| LS·MS | notation-narrator migration | Scoped cross-lane second piece; the deterministic table is broadly covering. |
| LS·op | §Y.15 / 922 hold | Carry forward (pure housekeeping; the high-leverage carry-forwards — re-derive, gate — are done). |

---

## the red→green provenance (left intact, by ruling)

`da9191aa` (red) → `3a91a115` (hotfix) → `a3caf4c6` (gate). The red→green pair stays — no force-push on a dedicated branch for cosmetics; the milestone merge to `feat/54-arxiv` is the natural squash point if anyone wants one. On an isolated worktree, honest provenance costs nothing.

---

*Rev AE closes the loop the re-derive opened. The in-lane work tightened the exact lowering LS-12c extends (proven byte-faithful against the real frozen artifacts), and then hardened the gate against the exact failure that tightening produced — so the next cross-file import can't ship a runtime-only failure. Productive-sequencing twice over: do the in-lane thing that strengthens the foundation the blocked work builds on, then close the structural gap the work exposed. Both big next things stay correctly routed — LS-12c on the scene-engine recon, the narrator-wiring on the MS lane — neither built blind. This is the resting point: the foundation is verified, the gate typechecks, the cross-lane asks are out. Hold for the recon to surface.*
