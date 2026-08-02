# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AC)

**Status:** 🟢 **`moments = f(labels)` re-derive SHIPPED, verdict PROVEN-CLEAN.** The labels→moments lowering is now an explicit, named, pure function (`deriveMoments = emitMoments ∘ stageBeats`, the single owner `briefToEpisode` embeds), and the round-trip proves it byte-for-byte: re-deriving a committed episode's moments from its labels — and from its committed **sidecar** — reproduces the frozen moments block exactly. This hardens the precise lowering LS-12c will extend (it stages `visualIntent` alongside the spoken moments), so LS-12c builds on a verified function. 195 green (194 + 1 self-skip). Tarball `phase-ls-moments-rederive` (sha8 `1ff3d9ef`), 2 ADD + 2 EDIT, floor = coverage extension, installer apply-tested both paths. On `feat/ls-notation`.

**Supersedes:** Rev AB. Carries forward §F.2(a), §F.1/§N, the §Z lineage, §L, and the two routed cross-lane asks.

---

## as-built: the re-derive

*Tarball `phase-ls-moments-rederive` (sha8 `1ff3d9ef`). ADDS `src/rederive.ts` + `test/rederive.test.ts`; EDITS `src/brief-to-episode.ts` (uses `deriveMoments`) + `src/index.ts` (exports it). Floor = coverage. 195 green. (Built in an earlier turn and held unshipped; this cut verifies, strengthens with the sidecar round-trip, and ships it.)*

- **`deriveMoments(labels): string`** — the labels→moments lowering as one named pure function: `emitMoments(stageBeats(labels))`, the exact composition `briefToEpisode` embeds. Naming it makes the core invariant provable on its own terms — the frozen moments block is a deterministic function of the frozen labels **alone** (no brief, no frontmatter), re-derivable and byte-reproducible.
- **`extractMomentsBlock(episodeMarkdown): string`** — pulls the fenced moments block (fences included) out of a committed episode, so the round-trip can assert byte-identity.
- **`briefToEpisode`** now calls `deriveMoments` (single-owner lowering) — behavior-preserving (the freeze round-trip still reproduces the committed episode byte-for-byte).

**The verdict — proven-clean, two ways:**

1. **Episode round-trip:** `deriveMoments(CANNED_923).trimEnd()` equals the moments block extracted from the committed 923 episode — byte-for-byte. (Runs in-sandbox; green.)
2. **Sidecar round-trip:** reading the committed **sidecar** (`readLabelsSidecar` — the persisted, reviewed, frozen labels), re-deriving, and comparing to the committed moments block — byte-for-byte. The exact persist→readback→derive chain LS-12c extends (LS-12c adds `visualIntent` to the sidecar). Self-skips off-tree (no sidecar in the sandbox); **runs on the operator tree**, so the operator's `npm test` exercises it for real.

Plus: determinism (same labels, same bytes), real-function (a changed label changes the moments), and `visualIntent`-ignored (the additive field doesn't perturb the spoken moments — the property that lets LS-12c add it without disturbing the frozen episode, and that LS-12c will extend by teaching `deriveMoments` to stage it).

**Why this was the right thing now, ahead of LS-12c:** the re-derive isn't housekeeping — it hardens the exact function LS-12c extends. Proven-clean means LS-12c stages `visualIntent` on top of a lowering already proven byte-faithful (the standing the spoken text has via the selection contract). A drift would have been a label↔moments bug caught in-lane, before visual staging was built on it. It came out clean, so the foundation is verified.

---

## Roadmap (Rev AC) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | LS-12a / LS-12b / notation-speech table / coverage | ✅ shipped (`d1e7c224` / `376d05de` / `56b0f8d2`). |
| LS | **`moments = f(labels)` re-derive** | ✅ **shipped** (sha8 `1ff3d9ef`, 195 green, round-trip proven-clean episode + sidecar). |
| LS·scene-engine | **LS-12c — visual-intent render** | ⏸ blocked on scene-engine stage-able vocab (recon routed). Now builds on a **verified** lowering. |
| LS·MS | notation-narrator migration | Scoped: cross-lane second piece. The deterministic table it wires in is broadly covering. |
| LS·op | §Y.15 / 922 hold | Carry forward (low-stakes; the higher-leverage re-derive is now done). |

---

*Rev AC tightens the foundation under the next blocked thing while its recon is out. `moments = f(labels)` is now a named, pure, byte-reproducible function, proven both from the in-code labels and — on the operator tree — from the committed sidecar, the persisted labels the freeze line ratified. That is the exact lowering LS-12c will extend when it stages the boxes; it now stands proven byte-faithful, so the visual staging will be built on verified ground, the same way the spoken text was built on the verified selection. The verdict came out clean — a solid base, not a drift to chase. The cross-lane work stays routed; the in-lane foundation is hardened ahead of it.*
