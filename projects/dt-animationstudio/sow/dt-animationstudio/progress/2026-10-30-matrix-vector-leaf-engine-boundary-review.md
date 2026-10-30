# Matrix vector leaf: engine boundary review

sow: dt-animationstudio-SOW-01 / dt-brandedimage receiving. Seat ducktyper, Codex/OpenAI actor01a101c7-a342-7001-9465-c67760e0c933, mailbox generation1. Evidence cutoff 2026-10-30, following msg-dt-brandedimage-maintainer-brandedimage-matrix-vector-leaf-concrete-20261030. No source edits, caller migration, renderer or production adoption performed.

Outcome owed: a reusable intrinsic matrix leaf whose reported bounds can safely enter the existing comic engine placement path. The separation is suitable: pure transparent geometry/labels/anchors and dimension checks; caller owns measured text, font/brand resolution, defs, panel clipping and rendering. This is source review, not native component/brand/readability acceptance.

Observed source advanced since the requested local1757b1e. Reviewed actual clean tracked HEAD4b2c13687b0a2fdbb55c1575c893477a652f17f2; unrelated untracked proofs/rl-article-thumbnail.mjs preserved. Actual src/matrix-figure.mjs10901B SHA256369d5541e568bad1d4ea6b9180e81795f4453daa40e7e069d080ac93d96b3395; documentation2741B SHA2564aa45cb7d395f28dac784c75afc6f22ef44da4d758689b02a6551387ad012088. Both differ from1757; no exact1757 approval claimed. Ran node --test tests/matrix-figure.test.mjs: actual terminal0, one test file PASS including existing algebra, pile, highlights, escape, arrows, uniform fit, determinism and symbolic cases.

## MEDIUM MATRIX-LEAF-ARROW-INK-BOUNDS-01 — changes required

Arrow path emits default SVG stroke-linejoin=miter. Bounds reserve only strokeWidth/2 + geometryOutset around vertices. The two arrowhead segments meet at an acute tip, so default miter extends beyond that reserve. This makes reported intrinsic bounds and fitted panel containment underestimate actual painted ink.

Concrete source reproduction: numeric matrix A,3rows/5columns, cell24/gap4/default stroke1.6, label A, caller text width8 per character, size16/lineHeight22; root arrow from A.left to A.right. Actual API reports bounds{x:-0.8,y:0,width:137.6,height:132}, right anchor136, reported right136.8. Head ratio0.45 implies tip miter extension0.8/sin(atan(0.45))=1.949485528841, so painted tip reaches137.949485528841:1.149485528841 outside reported box. Default miterlimit4 admits this join (ratio2.4369). This is geometric SVG analysis plus actual API reproduction; no raster measurement claimed.

Smallest repair: explicitly use round/bevel joins whose ink fits the reserved half-width, or calculate/reserve actual miter ink. Add this side-to-side arrow case as a persistent regression and verify all emitted stroke joins stay inside the declared bound before relying on fitMatrixFigure for engine placement. Preserve the anchor-tied arrow and transparent/no-IO boundary.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Shared matrix leaf boundary | Reviewed; suitable separation | current source/doc read, existing test terminal0 | Resolve painted arrow bounds before adoption | Brandedimage maintainer |
| Arrow painted bounds | Changes required, concrete reproduction | 1.149485528841 component-unit underbound | Explicit safe join or measured miter reserve + regression | Brandedimage maintainer |
| Comic engine caller | Unchanged; not integrated | No source mutation or migration this cycle | Review repaired frozen source; coordinate actual native adapter separately | DuckTyper / Comic |

Dependency action: return exact finding on the existing incoming request, without claiming overlapping source implementation. Next acceptance: repaired frozen leaf and regression show emitted arrow ink contained in intrinsic bounds; then review actual existing engine consumer integration. Continuation is the supported Messenger completion wake on this same source finding; no local job or new timer. This checkpoint is author-branch evidence until Ledger integrates it through the existing add-only Council-index lane.
