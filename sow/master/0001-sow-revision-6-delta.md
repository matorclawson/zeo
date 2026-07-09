<!-- MOVED-FROM: sovereignagents-platform/docs/decisions/0001-sow-revision-6-delta.md
     last-code-commit: 8eade8fa2ab7270e91240144cfde18dc41e77565
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-23 · **Last-updated:** 2026-05-23 · **Status:** MOVED-FROM-CODE  (§13)

# SOW Revision 6 delta — folding in Decision 0001 (LaTeX engine, KaTeX 0.17.0)

**Status:** delta to Revision 5; ready to merge.
**Authored:** 2026-05-23.
**Resolves:** §10.9 — LaTeX engine choice and confining mechanics.
**Companion document:** Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2).
**Blocks nothing.** Phase A can now start; this delta makes the SOW implementation-ready for another Claude.

---

## What Revision 6 changes (at a glance)

Eight clarifying edits and one new pointer block. Nothing in the body of Revision 5 is repudiated; this is purely integration of Decision 0001 r2's resolutions back into the SOW so the two documents agree.

1. §10.9 (body) — replace the "decision needed" content with the resolved decision (KaTeX 0.17.0, `\term` macro, `viz/notation` subpath).
2. §0.5.1 — add KaTeX 0.17.0 to the new dependency that Phase A introduces into `@sa/render-remotion`.
3. §6 — append §6.5 documenting the `\term` macro expansion (the load-bearing contract).
4. §9.1 Phase A — expand the acceptance bullet to include the seven memo §8 checklist items.
5. §9.1 Phase D — reference memo §3.2 for the per-frame render pattern, memo §6 for bundle-isolation verification.
6. §9.3 — point the "Bundle-weight isolation" bullet at memo §6's implementation (the `@sa/render-diagnostics` check).
7. §10.9 in the open-questions list — relabel **RESOLVED** with a one-line pointer.
8. §11 — add Decision 0001 to the prerequisites list.
9. **New §11.2** — "Implementation pointers for `viz/notation`" — three-line index of what the implementing Claude reads, in what order, plus three loose ends specific to viz/notation that aren't worth promoting into the body.

Phasing, the primitive catalog, the SVG-asset-free rule, the §6A two-driver interface, the corpus/harness split, the §10.6 cadence estimate, and the still-open items (§10.1 TTS word-alignment, §10.2 Motion Canvas, §10.4 sticker policy, §10.5 voice prompts, §10.6 cadence, §10.7 furniture/diagram placement, §10.8 deferred items) are all carried forward unchanged.

---

## A. Replace §10.9 (body) entirely

> ### 10.9 LaTeX rendering engine + term-addressability — RESOLVED
>
> **Resolution.** KaTeX 0.17.0, scoped to `@sa/render-remotion/viz/notation`. Bound terms are addressed through a single authored macro `\term{id}{glyphs}` that expands to KaTeX's `\htmlClass{sa-term sa-term-#1}{#2}`. KaTeX renders once per `latex` prop change (memoized); per-frame work is direct `element.style` mutation through `useLayoutEffect` against the resulting DOM tree. The §6A `termStates` interface is the only thing the primitive needs to drive emphasis — same primitive, two drivers.
>
> The full implementation specification is **Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2)**. That memo is normative for all viz/notation work; this SOW is the broader context. Specifically:
>
> - **§3** — `\term` macro contract and per-frame render mechanics (the implementation sketch).
> - **§4** — `viz/notation` directory layout and the `package.json` `exports` diff.
> - **§5** — webpack diffs for `comic-episodes` and `hud-sm-shorts` (the woff2 font rule).
> - **§6** — bundle-weight isolation verification (lives in `@sa/render-diagnostics`).
> - **§8** — Phase A acceptance checklist (seven items).
>
> The four axes — term-addressability, the `\term` macro, SVG-asset-free, and bundle-weight isolation — are all satisfied. Versions and conventions pinned: `katex@^0.17.0`, font filename template `static/fonts/[name].[hash:8][ext]` (matching the existing `[hash:8]` convention used by both products' SVG file-loader rules; verified against the live `comic-episodes/remotion.config.ts` and `hud-sm-shorts/remotion.config.ts`).

---

## B. Augment §0.5.1

In the paragraph listing what `@sa/render-remotion` already contains and what Phase A extends, append:

> Phase A adds one new runtime dependency to this package: `katex@^0.17.0`. The dependency is consumed only by the new `viz/notation` subpath (§4.3); webpack tree-shaking confines its bundle weight accordingly (§9.3, Decision 0001 §6). No `@types/katex` is required — KaTeX has shipped its own TypeScript types in-package since 0.16.16.

---

## C. Append §6.5

> ### 6.5 The `\term` macro contract
>
> Bound terms in any `latex` field use the authored macro `\term{id}{glyphs}`. The macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` and expands during KaTeX's parse phase to:
>
> ```latex
> \term{loss}{L}   →   \htmlClass{sa-term sa-term-loss}{L}
> ```
>
> …which KaTeX renders to:
>
> ```html
> <span class="sa-term sa-term-loss">L</span>
> ```
>
> `sa-term` is the universal hook (every term span in the document — `querySelectorAll('.sa-term')`). `sa-term-<id>` is the per-term hook (one term, queryable specifically). Repeated occurrences of the same term — `\term{query}{Q}` appearing twice in the attention equation — produce two spans with the same per-term class; both light up together via a single `querySelectorAll('.sa-term-query')` call. This is the load-bearing reason for using a macro rather than post-hoc string-matching against the `terms` map: see Decision 0001 §2.1.
>
> The `parse-latex-terms` compiler pass (§5.1) validates that every `\term` macro id has a matching `terms` map entry and vice versa, before the primitive ever mounts.

---

## D. Replace the §9.1 Phase A acceptance bullet

> - **Phase A:** spec doc + token additions checked into `render-remotion/src/tokens`; `easeOutQuint` (and any other missing curve) added to `@sa/motion` with the package staying React/Remotion-free and tsx-importable; the `--discovery` format pinned and the `viz-discovery` CLI working (`--list`, `--audit`); **both** test deliverables created per §8.4 — the moment-format corpus directory + `render-corpus` target + format README, and the viz harness directory + `render-harness` target + harness cases for the four existing `viz` primitives; one existing primitive (e.g. `frameCaption`) refactored to consume tokens with no render regression in any of the three consuming products (`comic-slides`, `comic-episodes`, `hud-sm-shorts`).
>
>   **§10.9 deliverables, per Decision 0001 §8 (seven items):**
>
>   1. Decision 0001 (r2) filed in the monorepo and approved by Rod.
>   2. `katex@^0.17.0` added to `@sa/render-remotion`'s `dependencies`. (No `@types/katex`.)
>   3. `packages/render-remotion/src/viz/notation/` stubbed: empty `index.ts`, `katexOptions.ts` exporting `KATEX_OPTIONS` with the `\term` macro defined, and a `README.md` explaining the subpath boundary.
>   4. `packages/render-remotion/package.json` `exports` map updated with explicit `"./viz"` and `"./viz/notation"` entries — more-specific patterns first, the existing `"./*"` glob last (Decision 0001 §4.2).
>   5. A new third `Config.overrideWebpackConfig` block added to `packages/comic-episodes/remotion.config.ts` registering the woff2/woff/ttf `asset/resource` rule (Decision 0001 §5.1).
>   6. The parallel rule added to `packages/hud-sm-shorts/remotion.config.ts` (Decision 0001 §5.2). Both webpack edits flagged for manual application per §11.1's "config edits are surgical and anchored" convention, not patched silently by `install.sh`.
>   7. Phase A `verify.sh` smoke-tests: (a) `import { KATEX_OPTIONS } from "@sa/render-remotion/viz/notation/katexOptions"` resolves under both webpack and tsx; (b) `katex.renderToString("\\term{x}{x}", KATEX_OPTIONS)` produces an HTML string containing the class `sa-term-x`.

---

## E. Augment the §9.1 Phase D acceptance bullet

After the existing Phase D bullet, append:

> The `equation` primitive implementation follows the sketch in Decision 0001 §3.2 — `useMemo(katex.renderToString)` for the once-per-`latex` HTML, `useLayoutEffect` with `querySelectorAll('[class*="sa-term-"]')` and direct `el.style` assignment for per-frame styling. No per-frame KaTeX re-renders. No React state churn on the term spans. The 800ms `term-rest-delay` named timing (§8.1) is read from the house-style tokens module, not hard-coded in the primitive.
>
> Bundle-weight isolation is verified per Decision 0001 §6 and lives in `@sa/render-diagnostics` as a permanent versioned verify-gate, not a one-shot grep. The diagnostics CLI builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state (a known commit before any notation primitive is mounted), asserts the strings `katex` and KaTeX's signature class names (`mord`, `mrel`) do not appear in the resulting bundles, and fails the build otherwise. The positive-side property (that bundles consuming `viz/notation` do pick up KaTeX correctly) is covered implicitly by the harness and corpus rendering notation correctly.

---

## F. Replace the §9.3 "Bundle-weight isolation" bullet

> - **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Implementation per Decision 0001 §6: a CLI check in `@sa/render-diagnostics` builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state and grep-asserts the negative-side property against the resulting bundles. Wired into the Phase D verify gate and the standing pre-push diagnostic suite — not a one-shot Phase-D-closure check.

---

## G. Replace the §10.9 entry in the open-questions list

> ### 10.9 LaTeX rendering engine — RESOLVED in Decision 0001 (r2)
>
> KaTeX 0.17.0, scoped to `viz/notation`, `\term` macro for term-addressability. The memo is normative for implementation; §10.9 (body, above) summarizes. No further input needed from Rod; Phase A proceeds.

---

## H. Augment §11's prerequisites bullet

In the bullet that already names the Shared Package Extraction and the Comic Package Split as hard prerequisites, append:

> - **Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2)** — normative for all viz/notation implementation work. Phase A cannot complete without applying its §8 checklist; Phase D cannot start with a different LaTeX engine. The memo is filed alongside this SOW and is co-versioned with it.

---

## I. New §11.2 — Implementation pointers for `viz/notation`

Append after the existing §11.1 ("Delivery conventions to reuse"):

> ### 11.2 Implementation pointers for `viz/notation`
>
> For the Claude assigned to implement the notation primitives, read in this order:
>
> 1. **Decision 0001 (r2) — the LaTeX engine memo.** Specifically §3 (macro + per-frame mechanics — the implementation sketch you will be expanding), §4 (subpath layout + `package.json` `exports` diff), §5 (webpack diffs for both consuming products), §6 (bundle isolation verification), §8 (Phase A acceptance checklist). This memo is normative; if it conflicts with anything in the SOW body, the memo wins on viz/notation matters.
> 2. **SOW §6A — the two-driver interface.** The `equation` primitive must accept either `termStates` (driver-supplied, per-frame, used by the `comic-episodes` adapter) or `termTimeline` (self-contained, used by `hud-sm-shorts`). Build and test against `termTimeline` first — in the viz harness (§8.4), with no `comic-episodes` dependency — then build the `comic-episodes` `termEvents` → `termStates` adapter and wire the speech driver. This ordering satisfies §9.3's render-identical bar naturally: the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.
> 3. **SOW §4.3 — the notation primitive catalog.** Seven shared primitives go in `viz/notation` (Equation, TheoremBox — which subsumes LemmaBox via its `kind` param, DefinitionBox, Algorithm, ProofStep, NotationGlossary, CitationPop) plus the one `comic-episodes`-only exception (`paper-spine`). Each ships a `.discovery.md` per §8.3 and ≥2 harness cases (plus, for notation primitives, one case per §6A driver) per §8.4.
>
> Three loose ends specific to viz/notation that don't merit promotion into the SOW body but should not be re-discovered mid-implementation:
>
> - **Hash length is `[hash:8]`.** Both consuming products' existing SVG file-loader rules use that hash length (verified live against `hud-sm-shorts/remotion.config.ts` and `comic-episodes/remotion.config.ts`). The new woff2 rules adopt the same. Do not normalize the existing SVG rules while you are in the file; just match.
> - **Webpack 5 `asset/resource` vs file-loader template syntax differ.** The existing SVG rules use file-loader and write `[name].[hash:8].[ext]` (a dot before `[ext]`). The new font rules use webpack 5's `asset/resource` type and write `[name].[hash:8][ext]` (no dot — `[ext]` already includes the leading dot in webpack 5's asset-module conventions). Both are correct for their respective loaders; the difference is not a typo.
> - **`viz/index.ts` must never re-export from `viz/notation`.** A casual `export * from "./notation"` in the `viz` barrel would silently break the bundle-weight isolation invariant by promoting KaTeX into every bundle that imports any `viz` primitive — including dialogue-only episodes and notation-free hud posts. The `@sa/render-diagnostics` check from Phase D's verify gate is the long-term enforcement; code review on `viz/index.ts` is the short-term. Treat any PR that touches `viz/index.ts` as bundle-impacting.
>
> Everything else — primitive catalog, two-driver interface, term-binding compiler passes, the corpus/harness split, the SVG-asset-free rule, the hash length, the version pin — is already specified in the SOW body or Decision 0001 (r2). If something looks unspecified, search both before assuming a gap; if it is genuinely unspecified, raise it as a question rather than inventing the answer.

---

## End of Revision 6 delta

Apply changes A–I above to the SOW Revision 5 body. Revision 6 is purely additive integration of Decision 0001 (r2) — no facts, phases, primitives, acceptance bars, or open questions from Revision 5 (other than §10.9) are altered. The result is implementation-ready for Phase A.
