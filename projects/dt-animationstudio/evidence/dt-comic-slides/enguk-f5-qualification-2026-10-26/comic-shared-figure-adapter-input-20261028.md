# Comic adapter input to the shared figure-module proposal

sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-01 receiving

Evidence cutoff: 2026-10-28T21:00Z. Comic maintainer owns this adapter; DuckTyper owns the shared extraction proposal, due 29 Oct 12:00Z. This is a contract contribution, not approval of a new renderer implementation.

## Existing inputs and ownership

The current authored 42-path patch is d3c30ffab37947962025c5a909ad4679fd6862211bdfc856837217103ea237a5 on edca0103d6e14453f399edc54f929b2eca0b4b38. It is byte-verified, unqualified. `MatrixLessonSchema` exposes only `phase: intro|trace|predict|reveal`, strict; authored numeric arrays or arbitrary LaTeX are not panel input. `MATRIX_LESSON` in episode-visuals owns the shared X/W/Y/swappedY and trace. The Comic adapter must consume this same data; it must not fork the math.

`WordMixerSubject` currently draws its own board/cards/equations using theme constants and KaTeX. That parallel visual treatment is superseded by the operator's brand ruling. Migrate the subject to the extracted site figure renderer. Keep the finite phase/content adapter, replace its styling/rendering, and retire the current hardcoded CSS board/lines/font treatment. The proposed engine module must absorb the existing site renderer, not rewrite a similar one.

## Required module boundary

Accept a resolved destination-brand context and profile/assets/font hashes, a finite subject specification plus shared lesson data, an explicit allocated rectangle and output dimensions, and a minimum label size. Return a renderer-native embeddable subject or its source-pinned asset and measurable content bounds/readiness/refusal. An asset-returning API must expose actual label sizes at final 1200x750 output and must not scale a full site figure into a tiny panel silently. The engine owner and site owner choose the extraction interface; these are consumer constraints, not a competing API implementation.

Brand YAML owns both font faces, chalkboard green/texture, chalk strokes/accent and avatar/profrod.ai chalk watermark. No Comic hardcoded fallback palette/fonts or missing-brand default. Missing assets/font/brand mismatch must refuse. Pin the source profile, assets and reference figure provenance in the receipt. Site-design owns exact source assets and watermark placement rules. Rasa remains a separately resolved brand with no Prof Rod assets.

## Story, layout and output constraints

Preserve all ten exact operator speaker/text pairs, including all three speakers on S1/S4. Preserve the four matrix phases. No silent shortening, cast reassignment, dropped math, extra reveal on predict, or explanatory caption replacing dialogue. A failed fit returns the concrete constraint for operator choice.

The existing allocator gives 43% of the content width to cast/speech, then a 20px gutter and a separate subject rectangle. Its native minimum label is 36px (18px at a 600px email column). This is a current layout constraint to test, not evidence it fits. Any module integration must share the same allocation between planning and paint and avoid title/body/footer/frame overlap; the old explanation-versus-cast rejection remains intact outside this finite matrix adapter.

Use the existing Comic planner, `withRenderedPage`, captured-input routing and native readiness machinery. Measure all four original story slides at 1200x750. Persist title/body/footer/frame/subject/text rectangles, fonts, clipping and refusal with slide IDs. Require real font settlement. A planner result alone is not DOM evidence. A DOM metric pass is not brand or raster acceptance.

Canonical Comic receipts currently require PNG bytes. Keep native PNG receipts, then existing `encodeDelivery` for four 1200x750 WebP quality96. Covers/outro are not substitutes for S1-S4. No receipt-codec expansion needed for this delivery.

## Acceptance and migration

Before operator receiving, compare actual pixels side by side with the current site reference: board/texture/green, chalk strokes, both fonts, warm accent, avatar plus chalk watermark. Then inspect all four at desktop and 600px email scale; preserve readable exact dialogue, correct math and final accessibility/provenance handoff to Newsroom. Existing content math acceptance does not approve visual branding.

No shared renderer path edits are claimed by Comic. DuckTyper claims extraction design, site-design provides existing chain/assets/provenance; Comic owns integration and all4 observer. Independent council review remains required through the existing case. The exclusive ENG source-view lease remains with Comic until explicitly released; do not borrow it for the separate urgent three-figure rebuild.

## Current executable gap

Local cheap900 packet is NOT SELECTED and must not execute unchanged: profile25da predates the brand ruling; its old helper8ff2 is planner-only. I authored `observe-original-dialogue-dom.mts` against the existing `withRenderedPage` path, with explicit browser/profile pins, all4 metrics and no screenshot/encoding. It is not executed, typechecked or admitted, and still requires the current source-matched bundle/catalog and full clipping/overlap acceptance wiring. A bundle preparation step is necessary for browser DOM observation; it must be explicitly included inside the fresh cheap900 envelope, not hidden as pre-entry setup. Scheduler must receive the successor source/steps/profile before selecting. No new install/download, job, capture or old-grant reuse occurred.
