---
created: "2026-09-23"
done_when: 'Recon filed with file:line evidence for every #730 §3 DuckTyper inventory item and a gap list mapping §7 needs to exists/partial/absent'
genre: sow
lifecycle: RECON
"n": 1
project: ducktyper
requested_by: org#730 operator directive 2026-09-23
restaufwand: Phase 1 build list (PRC) and site integration PRs (PRS)
schema_rev: 17
sow: profrod-comic-prc
sow_repo: rodriveracom/org-zeroemployeeorg
status: FINDING
updated: "2026-09-23"
work_repo: rodriveracom/ducktyper
---

# SOW-01: profrod.ai comic layer Phase 0 recon: DuckTyper inventory and build list

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `FINDING` · **Lifecycle:** RECON

## Scope and evidence boundary

This is Phase 0 of org#730, the DuckTyper half (PRC chain, work_repo ducktyper). It is **read-only**,
and nothing was rendered or modified. Citations are against the `codex/raster-observer-coverage`
worktree (`main` plus PR188). PR188 has since merged, as `e2648a9a`. Site-side census and findings:
[PRS SOW-01](../../../profrod-site/sow/profrod-comic-prs/profrod-comic-prs-SOW-01-profrod-ai-comic-layer-phase.md).

## §3 DuckTyper inventory

1. **Entry points.**
   - `dt comic-slides-render` (`packages/cli/src/commands/render.ts:668-712`, handler `:154-254`):
     content-gen, then the brand bundle, then `generate-comic-carousel`
     (`packages/covers/src/protocolCarousel/render.ts:473-844`), written to
     `$SA_MEDIA_ROOT/renders/comic-slides/<slug>/<ts>/`.
   - `dt comic-slides-observe` and `dt comic-slides-autonomy-decide`
     (`packages/cli/src/commands/comicSlideAutonomy.ts:36-125`).
   - `dt comic-slides-raster-observe` (`packages/cli/src/commands/comicRasterObserve.ts:17-114`).
   - Lint: `content-lint*`. Protocols are `protocol-legacy` (`packages/content-lint/src/detect.ts:106-112`),
     checked with Zod plus variant registry Z032/Z034. **Lint does not check anchor files**, so a
     missing anchor fails only at render.
   - The Makefile has no wrapper for observe, raster-observe or decide.
2. **Skill.** `.claude/skills/comic-slides-authoring/SKILL.md` (126 lines, **no doctrine-Rev
   header**). It defers to `docs/COMIC_SCRIPTING_GUIDE.md` (dated, Rev 2). **Drift:** the guide
   documents the retired `position:` field (`:364`, `:429-455`), while the schema is `lane`/`x` and
   `.strict()` (`packages/comic-slides/src/schemas/index.ts:20-40`), so authoring from the guide fails
   validation. Bubble types differ between content-collections (which has `ambient`) and the
   comic-slides schema.
3. **Layouts and archetypes.**
   - 6 panel layouts: `single|split-h|split-v|trio|quad|feature` (`schemas/index.ts:113-120`).
   - 4 slide types: `hook|intro|explainer|cta` (`:232`); 1-8 slides, plus a synthesized S0 cover and
     an outro.
   - Panel content is strict: characters, dialogue, background, sfxText ≤ 20, sfx (`:401-416`).
   - 6 solver archetypes, computed rather than authored (`packages/comic-primitives/src/layout/archetypes.ts:65-71`).
   - `contracts/comicDeck.ts` defines 10 page roles and 9 visual-explanation kinds (`:22-48`), but
     **nothing compiles or renders them**.
   - **Diagram, terminal/editor, big-type, chat, timeline and map panels are absent** from comic
     slides. Episodes have `code-snippet`/`terminalLabel`, `tagline` and the `matrix`/`point-cloud`
     diagrams (`content-collections.ts:892-1030`).
4. **Cast.** `mator, profrod, quackster, humanrod, spike1placeholder, hudclip`
   (`packages/episode-ir/src/constants.ts:308-315`). Renderable anchors:

   | Character | Anchor files | Registry variants |
   |---|---|---|
   | profrod | 16 | 66 |
   | mator | 8 | 24 |
   | quackster | 9 | 37 |

   humanrod and hudclip have no variants dir. **Referenced but missing:** `mator/working` and
   `profrod/pointing` (protocol 001), `profrod/rope-jump` (972). A missing anchor is a hard render
   failure (`render.ts:275-299`).
5. **Props.** Comic slides have **no props field**; scene dressing comes only from `background.variant`
   (`NarrativeStage.tsx:103-200`). The 11-SVG prop registry is episode-only (`PropDispatcher.tsx`).
6. **Brand.** `brands/profrod/profrod.brand.yaml` has palette, fonts (Fraunces / Space Grotesk /
   Routed Gothic), links, outro and a comic slice (`:193-203`). Its chrome (`:86-142`) is **HUD-only**,
   so the carousel frame does not use it. There is no `coverTradeDress` and no `series`. `build-brand`
   is a Makefile target only (`Makefile:870-871`).
7. **Raster observer.** Schema `ducktyper-comic-raster-measurements/1` (PR188): D1, D2, D4
   contrast/x-height (delivery px), D5, D11; per-pass layout refusal; not-observed slides.
   Uncalibrated, unqualified.
8. **Receipt.** `ducktyper-comic-slide-receipt/1` (`packages/run-contract/src/comicSlideReceipt.ts:100-117`)
   with manifest, inputs, output and painted digests. `readComicSlideReceipt` (`:288-404`) re-decodes
   the PNGs; coverage is `render-requests-only`.
9. **Formats.** linkedin-carousel 1080×1080, instagram-post **1080×1350 (4:5)**, twitter-carousel
   800×800, and others (`packages/image/src/formats/data.ts:27-101`). The encoder supports webp
   (`playwrightRenderer.ts:136-141`), **but the carousel never selects it**: `.png` is hardcoded
   (`render.ts:677,738`) and the receipt refuses non-PNG (`comicSlideReceipt.ts:53,131`).
10. **Protocols.** 973, 975 and 999 render. **001, 972 and 974 do not**: missing anchors (001, 972)
    and a bubble-layout `no-legal-layout` refusal (974).
11. **Autonomy.** `autonomous-episode-contract.v0.json` is `draft-unqualified`, with every
    `qualification: null`. Nothing produces `packet.autonomy`. Even a byte-perfect deck cannot PUBLISH
    (`docs/autonomy/COMIC_SLIDE_ADMISSION.md:83-87`).

## Gap list (Phase 1 build list)

| #730 need | Status | Build item |
|---|---|---|
| Diagram panel | absent (comic) | B1: panel kind rendered from a small spec (port the episode diagram primitives) |
| Terminal/editor panel | absent (comic) | B2: verbatim code panel with key-line highlight (port `code-snippet`) |
| Big-type statement | absent | B3: big-type slide/panel kind |
| ≥ 10 layout archetypes | partial (6 layouts, 6 solver archetypes; 10 roles and 9 kinds contract-only) | B4: authored archetype library over layouts plus B1-B3 |
| ≥ 8 tone frames | absent (`story/frames.yaml` has 3) | B5: tone-frame library |
| profrod comic skin | partial (comic slice ok; no trade dress; ZEO series hardcoded in 4 of 6 protocols) | B6: profrod carousel chrome and cover |
| Text/spell checker | absent | B7 |
| Grounding checker | absent (claim-ledger types only) | B8 |
| Variety ledger/director | partial (per-carousel variant DPP only) | B9: cross-deck ledger |
| Scorer | partial (`@sa/quality-scorecard` is a text heuristic, not wired) | B10: `profrod-comic-score v0` |
| Seeded bad-comic corpus | absent | B11 (highest value: qualifies the judges) |
| Blind-reader judge | absent | B12 |
| webp export | partial (encoder yes, carousel/receipt no) | B13: webp site-cut export bound in the receipt |
| Missing anchors / 974 solver refusal | defect | B14: fix before any pilot touches those poses |
| Skill/guide drift (`position` vs `lane`/`x`) | defect | B15: correct the guide and skill, and add a doctrine-Rev header |
| Observer defects on real decks (D2 0.96, D4 contrast 1.90, D5 0.36) | known | B16: #730 §12 Phase 1 item 6 |

## Next (PRC)

Per #730 §12, Phase 1 starts after this recon is filed. Proposed order:
1. B15, and B14 where it blocks the pilot.
2. B1-B3, the fallback archetypes.
3. B13 webp in the receipt.
4. B11 and B12, the corpus and judges.
5. B7-B10.
6. B4-B6 and B16.

Each item is its own PR.
