# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AF)

**Status:** 🟢 **The LS half of the HUD-LS seam is built and merged to integration.** A vocabulary-agnostic `SuggestionProvider` seam was factored out of the episode suggester (episode is now its first instance, byte-identical), shipped on `feat/ls-notation` (`da400878`), and the whole LS notation engine was squash-merged to `feat/54-arxiv` (`aaffb5cd`, 199 green on the integration tree). The branch problem is solved: `feat/hud-ls` can now fork from a tree that has both the LS engine and HUD.

**Supersedes:** Rev AE. Carries forward §F.2(a), §F.1/§N, the §Z lineage, §L, the gate-typecheck discipline, and the routed cross-lane asks.

---

## as-built: the SuggestionProvider seam (Master Claude Decision B)

*Tarball `phase-ls-suggestion-provider` (sha8 `e8665d19`), 2 ADD + 2 EDIT, floor = gate-typecheck cut. 199 green. Commit `da400878`.*

- **`SuggestionProvider<TInput, TResult>`** (`src/suggestion-provider.ts`): a `buildRequest(input) → StructuredRequest<TResult>` contract (pure request-construction) + `runSuggestion(provider, input, llm)` (the single validated model call). The one seam every LS authoring-time consumer plugs into: suggestion-only, validated against the vocabulary, never IR.
- **`episodeSuggestionProvider(opts)`** (`src/suggest.ts`): episode as a *clean instance* — it carries the exact per-beat select-and-label request construction; `suggestLabels` is now a thin call through `runSuggestion`.

**Acceptance, per Master Claude's two conditions — both met:**
1. **Episode byte-identical.** `suggest.test` (pins the model's user prompt, the output beats, every validation behavior), the `brief-to-episode` freeze round-trip, and the `rederive` 923 round-trip all pass *unchanged*. Episode is an instance of the seam, not a generalization that changed episode.
2. **Not over-fit to hud's unfrozen shape.** The seam is shaped by what episode needs (`buildRequest → StructuredRequest`). The only hud-facing artifact is a *test sketch* proving a non-episode shape (whole-input classify → one bounded object) can instantiate the same contract — explicitly **not** the hud instance, which waits on its schema freezing. If a later consumer needs the seam widened, that is a small grounded change at adoption, not a speculation now.

This is precisely what makes the eventual hud side "a thin adapter, not a reimplementation" (§0.c).

## the merge milestone (Master Claude Decision C)

`feat/ls-notation` → `feat/54-arxiv`, squash-merge (`aaffb5cd`): LS-12a → LS-12b → notation-speech (table + coverage) → re-derive → fence hotfix → gate-typecheck → SuggestionProvider, collapsed into one clean integration commit. The squash staged only `packages/narrative-author/**` (11 files); `content-collections.ts` was untouched, so the §0.c shared-region coordination point did not arise. `npm test` ran green **on the integration tree** (199) — LS proven clean alongside HUD's existing `feat/54-arxiv` work. `feat/ls-notation`'s own history keeps the honest red→green provenance; integration gets the clean milestone. Both true at their own level.

---

## roadmap (Rev AF) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | SuggestionProvider seam (episode = first instance) | ✅ shipped `da400878`; byte-identical; 199 green. |
| LS | squash-merge → `feat/54-arxiv` | ✅ `aaffb5cd`; LS engine now on integration. |
| HUD | HUD-1 (repatriation) + HUD-8 (the 9 formats) | ⏳ HUD track — **freezes `DailyVideoSchema`**, the gate the hud instance waits on. |
| LS·HUD | `feat/hud-ls` fork + thin hud `SuggestionProvider` instance + eval | ⏸ gated on the schema freeze; HUD owns the adapter, LS owns the engine. |
| LS·scene-engine | LS-12c — visual-intent render | ⏸ blocked on scene-engine stage-able vocab (recon routed). |
| LS·MS | notation-narrator migration | Scoped cross-lane second piece; the deterministic table is broadly covering. |

---

## the HUD-LS sequence (Master Claude Decision E, ratified) — where we are

1. ✅ LS provider refactor (`da400878`) — in-lane, episode byte-identical.
2. ✅ Merge `feat/ls-notation` → `feat/54-arxiv` (`aaffb5cd`) — branch problem solved.
3. ⏳ HUD lands HUD-1 + HUD-8 on arxiv — freezes `DailyVideoSchema` (HUD track).
4. ⏸ Fork `feat/hud-ls` from arxiv (now has both halves).
5. ⏸ Build the thin hud `SuggestionProvider` instance + eval against hud's gold pairs.

Steps 1–2 are done and LS-controlled. Steps 3–5 are gated on HUD's schema freeze — the routed recon (Decision D). Don't build the hud instance against a mid-repatriation schema.

---

*Rev AF closes the LS half of the HUD-LS seam: the engine §0.c named ("`@sa/narrative-author`'s `SuggestionProvider`, not a hud reimplementation") now exists as a real factored contract, with episode as the frozen consumer that shapes it, and it's on the integration branch where the hud fork can reach it. The hud half waits on its schema to stop moving — HUD-1 + HUD-8 — which is HUD's lane, not LS's to force. The merge solved the branch problem; the schema freeze is the separate gate the hud instance waits on. Both clear in different lanes at different times.*
