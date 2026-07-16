# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AD)

**Status:** 🟢 **Re-derive GREEN on-tree; verdict landed for real.** The `moments = f(labels)` re-derive shipped (`da9191aa`), landed RED (a missing cross-file export), was hotfixed (`3a91a115`), and is now green: **195 passed, 0 failed, 0 skipped** on `feat/ls-notation`. The sidecar round-trip RAN on-tree and passed — the committed `923` sidecar's persisted labels re-derive to the committed moments block byte-for-byte. `moments = f(labels)` is proven byte-faithful from both the in-code labels and the persisted sidecar; the lowering LS-12c extends is verified.

**Supersedes:** Rev AC. Carries forward §F.2(a), §F.1/§N, the §Z lineage, §L, and the two routed cross-lane asks.

---

## the red, the fix, the lesson

**What happened.** `da9191aa` (the re-derive) landed red. `rederive.ts` imports `FENCE_OPEN`/`FENCE_CLOSE` from `./emit` for `extractMomentsBlock`, but `emit.ts` on the branch defined them as internal `const` (no `export`). The import resolved to `undefined`, so the three round-trip tests failed at runtime with `episode has no "undefined" block`. The hotfix `3a91a115` exported the two constants from their single owner (`emit.ts`) — a two-keyword surgical edit, the correct design (rederive imports, doesn't duplicate). Green.

**Root cause — unshipped sandbox work masked a dependency.** The `export` keywords had been added to `emit.ts` in an earlier sandbox turn but never shipped. The re-derive was verified against that sandbox, where the import resolved fine — so the verification passed while the *shipped file set* was not self-contained: `rederive.ts` shipped without the `emit.ts` change it depends on. The sandbox being ahead of the branch hid the gap.

**Why it surfaced at runtime, not build.** `npm test` runs `vitest run` only — no `tsc`. A missing named export is a type error `tsc` would catch, but vitest's transform doesn't typecheck, so it became a runtime `undefined` instead of a failed build. The freeze/round-trip tests caught it because they actually exercise the import; a pure-`tsc` gate would have caught it earlier.

**The discipline going forward.** When shipping work that has been sitting in the sandbox across turns, verify the file set is self-contained against the **branch's** actual state, not the sandbox's: diff each new file's imports against what is actually `export`ed on the branch, not against what the sandbox happens to carry. Unshipped prior-turn edits (here, the `emit.ts` exports) are exactly the kind of masked dependency that passes in the sandbox and fails on-tree. Treat the sandbox as potentially ahead, and pin the dependency closure explicitly.

---

## as-built (unchanged from Rev AC, now green on-tree)

`deriveMoments(labels) = emitMoments ∘ stageBeats` — the named, single-owner, pure labels→moments lowering `briefToEpisode` embeds. `extractMomentsBlock` pulls the committed moments for byte-comparison. Round-trip proven two ways, both now running on-tree: the **episode** round-trip (`deriveMoments(CANNED_923)` ≡ the committed 923 moments block) and the **sidecar** round-trip (`readLabelsSidecar` → `deriveMoments` ≡ the committed moments — the persist→readback→derive chain LS-12c extends). Plus determinism, real-function, and `visualIntent`-ignored (the property LS-12c will extend by teaching `deriveMoments` to stage it).

Commits: `da9191aa` (re-derive) + `3a91a115` (fence-export hotfix). Tarballs `phase-ls-moments-rederive` (sha8 `1ff3d9ef`) + `phase-ls-rederive-hotfix-fence-export` (sha8 `9e6e4706`).

---

## Roadmap (Rev AD) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | re-derive `moments = f(labels)` | ✅ green on-tree (`da9191aa` + hotfix `3a91a115`); 195 passed, sidecar round-trip runs + passes. |
| LS·scene-engine | LS-12c — visual-intent render | ⏸ blocked on scene-engine stage-able vocab (recon routed). Builds on the now-verified lowering. |
| LS·MS | notation-narrator migration | Scoped cross-lane second piece; the deterministic table is broadly covering. |
| LS·op | §Y.15 / 922 hold | Carry forward (low-stakes). |

---

*Rev AD closes the re-derive at green and records the unshipped-dependency lesson. The verdict is proven-clean on the real frozen artifacts (episode + sidecar, byte-for-byte), so LS-12c will stage visual intent on a lowering proven byte-faithful — the same standing the spoken text has via the selection contract. Both big next things stay correctly routed to their lanes; this is a clean resting point. The cost was one red commit and a two-keyword hotfix, and the gain is a discipline made explicit: verify the shipped set against the branch, not the sandbox.*
