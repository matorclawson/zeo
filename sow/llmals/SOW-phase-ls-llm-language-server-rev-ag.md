# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AG · closing)

**Status:** 🟢 **Merged, proven on integration, at a clean documented rest.** The LS notation engine is on `feat/54-arxiv` (`aaffb5cd`, 199 green on the integration tree). Every remaining LS task is gated on another lane returning recon — this rev names what's done, what's gated, on whom, and the exact trigger that resumes each. This is not "done forever"; it is "at rest with three named triggers."

**Supersedes:** Rev AF. Carries forward §F.2(a), §F.1/§N, the §Z lineage, §L, the gate-typecheck discipline, and the routed cross-lane asks.

---

## What's done and on integration (the foundation others build on)

Squash-merged to `feat/54-arxiv` at `aaffb5cd`. Anyone forking from current integration gets all of it:

- **The `SuggestionProvider` seam** — vocabulary-agnostic `buildRequest → StructuredRequest` + `runSuggestion`; **episode is its byte-identical first instance**. This is the engine the HUD-LS adapter will instantiate ("not a hud reimplementation," §0.c).
- **The re-derive** — `moments = f(labels)` as a named pure lowering (`deriveMoments`), proven byte-faithful against the real committed 923 artifacts (episode + sidecar round-trips). This is the lowering **LS-12c will extend**.
- **The typecheck gate** — `pretest → tsc --noEmit`, the structural fix to the unshipped-dependency class (missing exports now fail at build, not runtime, regardless of test coverage). Proven fails-closed and full-scope.
- Plus the full prior lineage: LS-12a/b selection contract, notation-speech table + coverage.

## What's gated, on whom, and the exact trigger that resumes it

This is what makes the hold legible. Three tasks, three lanes, three triggers:

| Gated task | Gated on | **Trigger that resumes it** | What it unblocks |
|---|---|---|---|
| **HUD-LS instance** (thin adapter: classify-1-of-9 + extract bounded fields → frozen `video:` frontmatter) | HUD freezing `DailyVideoSchema` (HUD-1 + HUD-8). Per HUD Rev G, **HUD-1 is landed** (render-verdict pending RH-4); **HUD-8** (the 9 formats) comes after HUD-RH → HUD-2. | **HUD confirms HUD-1 + HUD-8 landed and the schema frozen.** Then LS forks `feat/hud-ls` from **current integration tip** and builds the thin instance against the frozen schema + eval against HUD's gold pairs. | The HUD format authoring loop (prose → LS suggestion → frozen frontmatter → render). |
| **LS-12c** (visual-intent render) | The scene-engine returning its stage-able vocabulary recon. | **Scene-engine lane delivers the vocab.** Then LS designs the visual-intent staging on the now-verified `deriveMoments` lowering. | Rendering the `visualIntent` remainder (the boxes). |
| **Notation-narrator wiring** (materializer 05.4 + compiler audioSource) | The MS lane picking it up. LS's half (the deterministic table) is broadly covering and ready. | **MS lane takes the wiring.** | Spoken notation sourced through the deterministic table at materialize/compile. |

**Most likely to fire first:** HUD's schema freeze — HUD is actively working toward it through HUD-RH → HUD-2 → HUD-8 — so the HUD-LS instance is probably the next live LS work. But it is genuinely gated until HUD confirms; building it before the freeze is the moving-target trap LS correctly routed around.

## Standing note for whoever resumes (LS or another Claude)

- **Fork/build from the current integration tip, not `aaffb5cd`.** Integration has moved since (BR, WP, HUD all merged); `aaffb5cd` is the LS-merge point, not the current tip.
- **In-lane housekeeping** (§Y.15 toolchain reconciliation, the 922 hold fixture) is low-stakes work available for a genuinely idle moment — **explicitly not worth doing just to seem busy.**
- When a gate opens, the resuming work builds on a verified foundation: the lowering is byte-faithful, the seam is vocabulary-agnostic with episode as the frozen consumer, and the gate typechecks.

---

*Rev AG closes Phase LS at a clean, documented rest. The in-lane half that unblocks the cross-track work is built, merged, and proven on integration, ahead of the three gated halves that build on it. LS is not waiting on nothing — it is waiting on three specific signals from three specific lanes (HUD's schema freeze, the scene-engine vocab, the MS lane), and each is named here with what it unblocks. Productive-sequencing did its job: build the thing the gated work needs, then rest until the gates open. Hold cleanly.*
