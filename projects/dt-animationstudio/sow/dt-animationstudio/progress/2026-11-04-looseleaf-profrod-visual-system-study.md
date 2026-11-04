---
created: "2026-11-04"
updated: "2026-11-04"
seat: ducktyper
project: dt-animationstudio
schema_rev: 17
n: 1
requested_by: Architect msg-architect-arch-ducktyper-looseleaf-visual-system-study-20261104
done_when: source-pinned adoption memo with complete dispositions and first vertical slice is filed and sent to Architect before implementation
restaufwand: 0
issue_first: true
sow: dt-animationstudio-SOW-01
status: FINDING
lifecycle: DESIGN-MEMO
work_repo: rodriveracom/dt-animationstudio-visuals
sow_repo: rodriveracom/org-zeroemployeeorg
---

# Looseleaf → one ProfRod chalk visual system: study and proposed first slice

**Recommendation:** adopt selected looseleaf drawing recipes and editorial components into **dt-animationstudio-visuals**, with one sourced `profrod-board` treatment, one Chart system and thin consumer adapters. Keep looseleaf as a pinned reference, not a maintained fork. Do not import its whole React/Tailwind/Radix application or its independent chart engine.

**Seat / evidence:** ducktyper generation1; Codex/OpenAI session 01a101c7-a342-7001-9465-c67760e0c933; evidence cutoff 2026-11-04 02:52Z. Active SOW: dt-animationstudio-SOW-01, with the Architect's 4 Nov direction supplied locally at `/Volumes/ZeoWorkCS/zeo-evidence/architect/threads/`. That local direction is the authoritative operator record. The study was requested for 07:00Z; owner committed 04:00Z. **No implementation/build/render before Architect reads this memo.** No product code, asset drawing, provider call, installation or product gate was run for this study.

Consumer outcome now: a source-pinned inventory with explicit keep/drop decisions, comparison of existing images, compatibility boundaries, cast custody and a reviewable delivery sequence. This is a study, not delivered new components or proof that a consumer workflow works.

## Ground and scope

Read exact maintained revisions, not nearby worktree names:

| Repository | Revision used | Observation |
|---|---|---|
| [looseleaf](https://github.com/rodriveracom/looseleaf/tree/4bdb647940e2fefb3cebb394f3bad25c766a27d2) | 4bdb647940e2fefb3cebb394f3bad25c766a27d2 | Clean reference, React19/Tailwind4/Radix registry. |
| [dt-animationstudio-visuals](https://github.com/rodriveracom/dt-animationstudio-visuals/tree/d85d895eb4f75c5efb8e0bc86910338f5cc90116) | d85d895eb4f75c5efb8e0bc86910338f5cc90116 | Maintained main after Visuals16; rules1,2,7 govern the proposal. |
| [profrod-site](https://github.com/rodriveracom/profrod-site/tree/479f23002180e8d24d61c8448092005f308296bf) | 479f23002180e8d24d61c8448092005f308296bf | Read Git objects; another owner's dirty article/media work preserved. |
| [dt-broadcastingstudio](https://github.com/rodriveracom/dt-broadcastingstudio/tree/39ca5051703716c2c623e7bfe04d6a2d5e852d64) | 39ca5051703716c2c623e7bfe04d6a2d5e852d64 | Diagram already delegates to shared visuals. |
| [dt-animationstudio](https://github.com/rodriveracom/dt-animationstudio/tree/2cef6d0948b62de833fc3c07fded16d5bc60bd94) | 2cef6d0948b62de833fc3c07fded16d5bc60bd94 | Current main assets/contracts. Held c637 scene work is excluded from adoption claims. |

The older ZBS launch paragraph in visuals AGENTS predates the direct 3 Nov ownership transfer/4 Nov assignment; its pure/theme/vendor rules remain applicable. No ownership change is inferred from an old checkout. Detailed inventories below distinguish observed files, peer-reported acceptance and proposals.

## Inventory and disposition

The [complete component inventory](../../../../ducktyper/evidence/looseleaf-study-20261104/COMPONENT-INVENTORY.md) names **all 213 registry entries**, with rationale and intended home. There are 123 UI entries, 62 block entries (60 standalone examples, sidebar-shared helper and the looseleaf-blocks umbrella), 19 libraries, five hooks, two themes, one style and one font. This explains the difference from an informal “61 blocks” count.

Keep these **33 editorial components**: alert, annotate, arrow, asterisk, badge, bracket, callout, card, circled, clipboard, code-block, handwritten, highlight, icon, index-card, label-tag, page, paper, peel-corner, polaroid, quote, receipt, reveal, scribble, separator, squiggle, stamp, sticky-note, strike, table, tally, tape and underline. Each individual purpose and limitation is in the inventory. `handwritten` means a short annotation mechanic in the approved font, not Kevin Sans. `Note` is a composition of Paper/IndexCard; upstream has no Note component. `MarginNote` is responsive layout around Callout, not a second arrow renderer.

Keep 76 UI skins/mechanics as deferred host adapters, not a commitment to bulk implement them. Keep doodle/sticker/mascot placement mechanics but replace their art. Merge Chart ideas into the existing Chart. Exclude confetti, corkboard, desk, marquee, napkin, signature, signature-pad, sketchpad, lettering and typography from this teaching system. They add app/playground surfaces or alternate handwriting rather than solve this content need.

Keep only the reusable portions of six block patterns: faq-01, notes-app composition, newsletter-01 skin, testimonials-01 real-source quotation, sidebar-14 article navigation and sidebar-shared support. Preserve existing newsletter consent and article routing; do not ship a second notes app, authentication flow, dashboard or marketing shell. The appendix enumerates every excluded block rather than treating the umbrella as a component.

[Art inventory](../../../../ducktyper/evidence/looseleaf-study-20261104/ART-INVENTORY.md): **160 icons, 48 doodles, 96 sticker IDs (88 die cuts plus eight flat stamps), 15 Stubby poses =319 exported art IDs**. Retain useful utility icon and structural mark geometry; 16 structural doodles can serve arrows/brackets/emphasis. Illustrative doodles, die cuts and all Stubby art are replaced or omitted through canonical cast/prop assets. Stamp contours must not manufacture approval, payment or evidence claims.

Static AST inspection found **135 literal defineRecipe call sites/unique IDs across 111 recipe TypeScript files**, with 192 ink TS/TSX files overall. These are explicit counting units, not a claim of runtime-tested recipes; the Architect's initial 107 count was preliminary. The JSON inventories retain paths and hashes so the difference is inspectable.

## What ports cleanly and what must change

Seeded geometry and SVG recipe concepts fit. The entire `src/lib/ink` tree does not satisfy visuals purity unchanged. React hooks use layout effects, ResizeObserver and state; paper defs inject into the document; caches and mutable recipe registries record runs/revisions. `useInkSeed` can default to React useId. The heat-calendar module uses new Date/Date.UTC for supplied UTC data, not wall-clock time; do not misdiagnose it as a random clock.

Port pure parameter→geometry functions with explicit semantic seed and recipe version. SVG ID namespacing may use useId, but it must not determine geometry. Keep caches run-local or explicit, not mutable hidden state. The paint helper currently maps nonfinite coordinates to zero: preserve target finite-input rejection instead of silently adopting that coercion. Validate untrusted plain data, escape supplied text and admit only trusted recipe/asset sources; do not carry global font injection or arbitrary raw SVG across the boundary.

Components retain `(visual, step, progress, theme)`; measurements and clocks belong in host/clock adapters. Use explicit measured text ranges/line boxes when circling or underlining text, after actual fonts settle. Remotion gets the same precomputed layout and fonts. Avoid `preserveAspectRatio="none"` stretching a hand-drawn outline around reflowed text.

Separate teaching step, transition progress and explicit interaction state. A host hover/press can control focus/pressed state without becoming another lesson step. Video maps interaction to supplied frame/fps. No internal timer, CSS infinite animation, Date.now or RAF in pure components. Final SSR, no-JS, reduced-motion and stalled-clock presentations remain complete and readable. Looseleaf examples hide margin notes below medium widths; ours must stack important notes into reading order on phones.

Tailwind4 classes and aggregate radix-ui imports do not cross into the library or force site Tailwind3/Astro migration. Use scoped optional styles/semantic variables derived from explicit Theme, or SVG attributes. No global reset. Existing host Radix/native controls retain keyboard, focus and portal behavior; pure renderers have no Radix dependency. Astro islands hydrate only interactive adapters. These boundaries match [Astro React integration](https://docs.astro.build/en/guides/integrations-guide/react/), [Tailwind's migration requirements](https://tailwindcss.com/docs/upgrade-guide) and [Radix SSR guidance](https://www.radix-ui.com/primitives/docs/guides/server-side-rendering).

## One Chart, not two

Looseleaf includes Cartesian, polar, spark/tally and heat/calendar chart layout plus hit tests, cursor, tooltip/store, pattern, legend and table machinery. Importing that subsystem creates a second scale/layout/rendering contract alongside canonical Chart.

Keep canonical Chart schemas/builders/computed values. Port useful chalk marks into it and translate inputs explicitly. Add missing polar/heat kinds later to that same contract when a consumer needs them. Accessible tables and captions derive from the same computed data. Tooltip hit testing/state stays in host adapters. Do not introduce silent zero coercion or invent measured values. The first slice uses existing Diagram, so whole-chart parity and replacing all site app Recharts consumers are not prerequisites.

## Sourced chalk skin and existing comparison

[Side-by-side existing images](../../../../ducktyper/evidence/looseleaf-study-20261104/COMPARISON.md) compare the historical public ProfRod verifier figure, a historical shared responsive matrix and the existing BrandedImage 560 frame. These are unchanged existing images, not newly rendered proposals. Current live deployment is unknown: direct article fetch returned403; no bypass/retry. Design owner supplied the historical public binding, rehashed the exact WebP, and matched its source SVG to current site main. See comparison provenance and peer evidence.

The current `profrod-board` is close but not identical to canonical figure treatment. Reconcile its roles to sourced board #2F4A43, lit board #37534B, chalk #F4EFE2, warm yellow #F4DA9A, brass #DCB46A, sea glass #B1CCC4, clay #D79781 and sage #C1C497, using the site's palette and engine brand references. Cite sources in core/theme.ts; no literals in components. Existing Frame has two black SVG stops outside core/theme.ts; centralize those effect tokens too.

Use soft central wash/grain/vignette and chalk stroke texture from the existing reference, with clear text above filters. Add the genuine profrod.ai signature/watermark through the existing approved asset, not newly typed substitute art. Reconcile the engine TeachingFigureFrame padding/footer/native1120→560 contract with this one frame. Avoid stretching an old background bitmap to a new aspect ratio.

**Fraunces** is the teaching/display face; **Routed Gothic** short annotations. The actual reference SVG labels/watermark use Routed, so it does not itself prove Fraunces inside that image. Preserve existing article body Source Serif4 and KaTeX/math/code faces where needed. Site currently reserves Routed for short annotation, not body/headings; do not turn a whole article into handwriting. Kevin Sans and its atlas/lettering tiles are excluded.

Use existing `textColor`, `color`, `cellText` and `onFill`. Analytical source-color ratios: chalk/board8.385, yellow/board7.033, brass/board4.942, sea-glass/board5.640. Chalk/yellow is only1.192: use onFill's contrast-aware dark ink for filled yellow notes. These are static ratios, not rendered acceptance; gradients, opacity, filters, font size and actual backgrounds still require review. Text≥4.5:1; essential marks≥3:1.

## Cast custody, not invented stickers

[Cast inventory](../../../../ducktyper/evidence/looseleaf-study-20261104/CAST-ASSET-INVENTORY.md) binds current engine main paths/blob IDs: **139 semantic keys** (ProfRod71, Mator28, Quackster40). Keys are not unique approved poses. The ProfRod rope-jump key is a five-frame sequence. Native library sources expose18 poses: ProfRod relaxed/presenting/presenting-alt/presenting-wide; Mator rest/gesture-left/gesture-right/reach-left/knee-left/knee-right/knees; Quackster rest/tilt-right/gesture-left/arms-in/tap-right/tap-left/feet-out. Their comic-pose qualification remains explicitly UNKNOWN until the required review; file presence is not new approval.

Design owner also reports source-bound site default/teaching WebPs and three registry matches at479f. Quackster's many named site states alias the same default.webp; do not count them as finished art. BrandedImage holds two328×346 transparent ProfRod portrait exports, candidate header inputs, not approved full-body cutouts. It holds no newly accepted independent Mator/Quackster cutout batch. Exact peer paths/hashes are retained without font payloads.

Every reusable cutout needs source revision, canonical registry key, actual approved pose/expression/frame, viewBox/alpha/crop, rights, output digest and sidecar. The shared component places this immutable payload; it does not draw a new face, mouth or limb. A missing carry/typing/halt/unplug or other pose is an asset request to the canonical owner, not a hand-drawing task or implied provider budget. First slice requires no new pose; use only the already bound watermark, with cast placement deferred until exact reuse acceptance is established.

## Remove duplicate drawing; preserve useful adapters

[Exact 25-path plan](../../../../ducktyper/evidence/looseleaf-study-20261104/DUPLICATES-AND-ADAPTERS.md) and its JSON bind every path to maintained-main bytes. Site chalk.tsx/chalkTokens, chalkboard-v1/v2 and xychart-v1 are consolidation targets. PaperNote and semantic Callout become thin content adapters; looseleaf's arrow Callout is not a drop-in replacement for site's info/warn/pitfall box. ReceiptNote keeps genuine evidence links/counts. NoteComposition keeps content/date/Markdown flow. Paper-only MarginRule stays an explicit operator preset.

Site Diagram.tsx and RasterFigure retain publication, image/zoom, accessible caption and failure behavior. Preserve the explicit reader-consent live-SVG exception for judge-error-score, judge-results and interval-coverage in docs/figure-brand-gate.md: no forced rasterization, preload/hover activation or lost scrolling/keyboard behavior.

Current ZBS Diagram already calls SharedDiagram; keep its host clock/measurement and semantic converter. Consolidate overlay Chalkboard/Explain and ChalkLine/ChalkWriteOn drawing. Engine StickyNotes, infographics/primitives, diagramGrammar and TeachingFigureFrame duplicate materials/presentation. StickyNotes is documented decorative scribble; do not silently change it into instructional text. Preserve MatrixDiagram's normalization, multipanel and term-binding features until equivalents exist. SharedExplanation already consumes shared visuals and keeps numeric/provenance guards. Retire drawing only after parity; no blind deletions or edited vendored copies.

## Distribution, license and consumers

Existing materialize.sh copies only .ts/.tsx excluding tests. CSS, images and LICENSE are omitted; check-vendor only detects extra TS/TSX. Before adopting textures/styles, add a bounded explicit asset/style/notice allowlist, hash all shipped files, detect missing/extra/modified assets and retain stable paths. No ALLOW_DIRTY, hook bypass or external asset dereference. Update stale repository metadata to the canonical visuals name as part of that reviewed change.

Retain original MIT copyright/license text for all retained looseleaf code/art/texture. Root source license and README identify MIT; dependency licenses remain separate. IBM Plex Mono has SIL OFL, and the source contains other font notices. Excluding Kevin Sans avoids a theme conflict, not a license obligation waiver. Add THIRD_PARTY notices and propagate them through materialization. Do not label ProfRod proprietary/custodied assets MIT because the borrowed code is MIT.

Site uses materialized pure components through its existing Astro/React or static export boundary. Remotion supplies frame/fps-derived step/progress, never imports its clock into the core. Studio supplies transport/interaction and existing measurement. Each consumer records its chosen source revision/VENDOR.lock and runs its normal gate; a library pass does not prove site publication or video acceptance.

## First vertical slice and PR sequence

**First artifact:** one private article-section fixture, plus a Remotion still of the same pure component tree/spec. Recommend an unchanged passage from the existing [agent-tool article](https://www.profrod.ai/articles/make-a-tool-an-agent-can-operate), sourced at site479f. It teaches a bounded asynchronous job lifecycle; copy actual article terms and code outcomes during implementation, not invented performance numbers.

Include one MarginNote, one semantic callout, one sticky note, highlight/underline/circle/bracket marks, and one existing Diagram, all inside the sourced chalk frame. Notes are live readable text. Use explicit node IDs, seed, theme, dimensions and layout. Same specification and pure render tree in both hosts; only clock/export adapters differ. Desktop gutter becomes stacked mobile notes; important content never disappears. No new cast drawing or pending held-engine change is required.

Acceptance after Architect reads: screenshots at1120/560 and phone358/320, a Remotion still, and the existing ProfRod reference beside them. Verify each declared teaching step at progress0/.5/1, final complete labels/captions, text order, actual fonts, contrast/collision/clip, no-JS/reduced-motion/stalled-clock behavior, and deterministic geometry for the same spec/seed/fonts. Any raster antialias tolerance must be documented; geometry/data mismatch is not excused. Run exact-head make verify and inspect images, then independent source/visual review through each repository's normal path. Production rollout is a distinct acceptance.

Proposed sequence, scoped for review:

1. Visuals foundation PR: selected pure recipes, finite-input contract, explicit seeds; retained MIT notices; materializer/hash checks extended to exactly needed styles/assets/notices. No bulk UI/app import.
2. Visuals editorial slice PR: sourced frame/font roles/contrast + Note/MarginNote/Callout/StickyNote/marks; existing Diagram; fixtures. Preserve existing visuals and full normal gate.
3. Two bounded consumer PRs: private site fixture and existing Remotion harness consuming the same reviewed revision/spec; produce paired acceptance evidence. Keep production publishing unchanged until owner acceptance.
4. After accepted parity, materialize to actual site/studio/engine adapters and remove the enumerated duplicate drawing with each owning maintainer. Keep domain contracts and publication exceptions.
5. Expand the one Chart contract and optional host UI skins only for real consumers; request missing canonical cast artifacts with exact input/approval requirements.

## Choices for the operator

- First section: existing agent-tool article private fixture, or another owner-selected passage; recommend the existing fixture before choosing a production page.
- Note material: board-backed notes throughout, or sparse warm-yellow paper objects; recommend sparse yellow sticky notes with contrast-aware dark ink.
- Rollout breadth: editorial slice first, or all deferred UI skins; recommend editorial first, with existing host controls preserved.
- Cast: exact accepted static reuse first, or commission missing poses later; recommend reuse first and no new paid pose batch now.

Home, shared consumption, canonical fonts, cast source and purity are already decided; these options do not reopen them.

## Execution checkpoint and continuation

Action taken: static registry/AST/path analysis, current-main source checks, palette calculations, source-asset custody requests, unchanged existing-image comparison and this memo. No product gate/test/build/render was appropriate under the study-only direction. Source/record inventories are inspectable; no new product behavior is claimed.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Looseleaf adoption study | Study complete, record publication submitted separately | Memo; all213entries/319art IDs; exact25path plan | Architect reads memo and dispositions options | ducktyper / Architect |
| First shared editorial slice | Proposed, not implemented | Concrete same-spec two-host acceptance above | Start bounded foundation PR after read | ducktyper; consumer owners |
| Current public figure binding | Current source matched; historical public readback only | Design owner ans_827cf86e8f710ea8; comparison hashes | Actual deployment/readback when needed for rollout | profrod-site-design / property custodian |
| Cast cutouts | Existing registry inventoried; new treatment unaccepted | Engine139keys; peer outputs/limits | Bind exact accepted reusable artifacts or request missing pose | engine / BrandedImage / property owner |
| Returned engine scene closure | Held, separate existing case | c637 preserved; prior package checkpoint | Resume only under current priorities; resolve three existing findings | ducktyper / reviewers |

Dependency action: one existing-evidence ask `msg-ducktyper-ducktyper-looseleaf-study-existing-assets-20261104`; BrandedImage ans_1f7b5252b341b5d4 and Design ans_827cf86e8f710ea8 supplied bounded evidence. No new work was assigned to them. Previous detailed package checkpoint remains [64f2f3c8](https://github.com/matorclawson/org-zeroemployeeorg/blob/64f2f3c82941d241312230fe44d0a7ed386d8c44/projects/dt-animationstudio/sow/dt-animationstudio/progress/2026-11-03-merged-main-council-packages-delivered.md). Existing unresolved scene findings: RETURNED-SCENE-TYPE-SPEC-01, RETURNED-SCENE-LEGACY-SPEAKER-PREFLIGHT-02, STUDIO-RIG-PROVIDER-START-DURABILITY-01; this study neither closes nor borrows approval from them.

Continuation: Architect receives the immutable memo via existing Messenger. Implementation waits for the explicitly required read; no running build, scheduled wake or automatic continuation is claimed. Next concrete action after read is the bounded visuals foundation PR with pure seeded recipes and complete materialization/license handling. Product acceptance remains future work.
