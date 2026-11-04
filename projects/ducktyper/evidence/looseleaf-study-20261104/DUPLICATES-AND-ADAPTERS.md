# Drawing duplicates, adapters to retain, and retirement conditions

Every path was read or checked as a Git object at the pinned maintained main, not inferred from a filename or a dirty WIP. Retirement is proposed, not executed.

| Repository/path | Proposal | Condition / reason |
|---|---|---|
| profrod-site/src/components/content/blocks/Callout.tsx | REPLACE_PRESENTATION_KEEP_SEMANTICS | Use shared Note/EditorialAside variants; existing tip/warn/pitfall/info is not the same API as looseleaf arrow Callout. |
| profrod-site/src/components/astro/PaperNote.astro | THIN_HOST_ADAPTER | Keep Astro slot/content semantics; delegate note geometry, material and tokens to shared editorial layer. |
| profrod-site/src/widgets/chalkboard/chalk.tsx | CONSOLIDATE_DRAWING | Shared Board/ChalkDefs/stroke materials replace repeated wash/grain/filter code; retain RasterFigure publication boundary. |
| profrod-site/src/widgets/chalkboard/chalkTokens.ts | CONSOLIDATE_TOKENS | Map to sourced profrod-board roles; retain domain formatters where appropriate. |
| profrod-site/scripts/diagrams/chalkboard-v1.js | RETIRE_RENDERING_DUPLICATE_AFTER_PARITY | Replace brand background/stroke/watermark implementation via shared export; keep existing diagram parser, manifest, numeric semantics and publication checks until parity. |
| profrod-site/scripts/diagrams/chalkboard-v2.js | RETIRE_RENDERING_DUPLICATE_AFTER_PARITY | Same drawing retirement, with exact supported consumers and old outputs verified before removal. |
| profrod-site/scripts/diagrams/xychart-v1.js | ADAPT_TO_ONE_CHART | Translate its actual data and labels into shared Chart; retire local marks only after equivalent numbers/accessibility/geometry. |
| profrod-site/src/components/content/blocks/Diagram.tsx | KEEP_HOST_PUBLICATION_ADAPTER | This is WebP/caption/error/zoom wiring, not a duplicate pure Diagram; retain it while its generated payload adopts the shared renderer. |
| profrod-site/src/widgets/chalkboard/RasterFigure.tsx | KEEP_PUBLICATION_BOUNDARY | Keep reader-facing WebP, source recipe identity, no-JS failure guard and accessible figure; do not replace it with unreviewed live SVG just to consume the library. |
| profrod-site/src/components/lesson/ReceiptNote.tsx | SKIN_ONLY_KEEP_EVIDENCE | Shared Note appearance; retain genuine receipt counts, execution environment, dates and links. |
| profrod-site/src/components/notes/NoteComposition.tsx | KEEP_CONTENT_PIPELINE | Not a drawing duplicate: retain authored title/date and exact Markdown pipeline; opt in only the shared presentation components. |
| profrod-site/src/brand-local/motion/MarginRule.tsx | PRESERVE_OPERATOR_PRESET | Paper-only red ruled margin is an explicit operator preset, not a chalkboard default. Reuse its parameters through shared stroke core, do not erase its register. |
| profrod-site/src/components/ui/chart.tsx | HOST_UI_NOT_AUTO_RETIRE | App UI chart wrapper remains until its actual consumers have canonical data adapters; no global Recharts migration forced by the teaching slice. |
| dt-broadcastingstudio/src/components/overlay/Diagram.tsx | ALREADY_SHARED_KEEP_ADAPTER | Current main delegates to vendor Diagram with host clock; do not falsely report this as the old hand-built renderer. |
| dt-broadcastingstudio/src/lib/diagram-visual.ts | KEEP_SEMANTIC_ADAPTER | Cue-to-shared-spec converter; migrate lossily clipped labels only through explicit schema/content review, not silent truncation changes. |
| dt-broadcastingstudio/src/components/overlay/Chalkboard.tsx | CONSOLIDATE_DRAWING_KEEP_CLOCK | Reuse shared board/stroke/note material; keep studio transport/progress in host adapter. |
| dt-broadcastingstudio/src/components/overlay/Explain.tsx | CONSOLIDATE_CALLOUT_PRESENTATION | Use shared callout/arrow drawing while preserving code-line references, placement bounds and host measurement. |
| dt-broadcastingstudio/src/brand/motion/ChalkLine.tsx | EXTRACT_SHARED_PURE_MECHANIC | Current seeded stroke geometry/progress is useful; reconcile with ink core, do not keep two stroke implementations indefinitely. |
| dt-broadcastingstudio/src/brand/motion/ChalkWriteOn.tsx | CONSOLIDATE_CHALK_TEXT_MECHANIC | Preserve actual registered fonts and caller clock; no Kevin glyph atlas or parallel typography source. |
| dt-animationstudio/packages/episode-visuals/src/furniture/StickyNotes.tsx | REPLACE_DECORATION_AFTER_EQUIVALENCE | Hard-coded four-color notes and local RNG/frame fade duplicate material geometry. Preserve its documented decorative-only scribble policy; do not silently convert ambient notes into teaching text. |
| dt-animationstudio/packages/episode-visuals/src/infographics/primitives.tsx | EXTRACT_PRESENTATION_KEEP_WRAPPERS | PullQuote/QuotePull, Sidebar, labels and rules move to shared pure editorial layer; existing timing and public aliases remain wrappers. |
| dt-animationstudio/packages/episode-visuals/src/diagrams/diagramGrammar.tsx | RECONCILE_THEME_GRAMMAR | Retire duplicated hard-coded label plates and display font for Prof Rod; preserve term IDs and supplied relation labels. |
| dt-animationstudio/packages/episode-visuals/src/diagrams/MatrixDiagram.tsx | CONSOLIDATE_MATRIX_PAINT_ONLY | Retain normalization modes, domain helpers, multi-panel and term-binding features until shared TensorGrid/ingredients express and verify them; not a blind deletion. |
| dt-animationstudio/packages/episode-visuals/src/shared/SharedExplanation.tsx | KEEP_EXISTING_SHARED_ADAPTER | Already materializes canonical Diagram/relationship input; keep source/qualification/numeric guards. |
| dt-animationstudio/packages/image/src/renderer/TeachingFigureFrame.tsx | CONSOLIDATE_BRAND_FRAME | Reuse existing1120native/560CSS padding/footer/mark source contract; one library frame after measured parity, current exporter remains host-owned. |
