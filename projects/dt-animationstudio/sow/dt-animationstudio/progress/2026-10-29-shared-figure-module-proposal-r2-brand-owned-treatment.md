# Shared figure module proposal r2 — brand-owned treatment

Created 2026-10-29. Status: PROPOSED_FOR_ARCHITECT_SIGNOFF; no extraction implementation or installation.

sow: dt-animationstudio-SOW-01

This is the complete revised decision surface for the existing extraction proposal, following Council design read 85beab78 and binding Architect msg-architect-arch-figure-module-ruling-20261029T184150Z. It supersedes the earlier proposal's placement of chalkboard appearance in shared mechanism. The historical proposal at commit 3b7b3cd9, integrated by PR1565 at55a22ccb, remains intact. Its producer inventory, existing readiness/phone contracts and F1–F6 evidence requirements remain applicable except where explicitly corrected here. Today's Issue1 and thought renders continue through existing selected routes independently.

## Concrete package, path, version and consumer decision requested

Propose ONE private package `@sa/figures`, initial version `0.1.0`, in owning work repository `rodriveracom/dt-animationstudio` at `packages/figures/`. This is the existing platform repository identified by the active SOW, not a new repository or service. Proposed package is private and exports only a typed generic figure request/receipt interface; no public site dependency. Proposed source allocation, package creation and consumer migrations need the Architect's signoff before extraction code. No installed package or source grant is inferred from this proposal.

Proposed finite file layout:

| Path | Responsibility |
|---|---|
| packages/figures/src/index.ts | Typed private request/receipt API; explicit destination brand required |
| packages/figures/src/contracts.ts | Strict finite source, output, treatment and layout receipt schemas |
| packages/figures/src/treatment.ts | Generic SVG primitives and deterministic interpretation of explicit treatment data; no branded defaults |
| packages/figures/src/layout.ts | Existing measured label/ink/transform/readiness checks, preserved during extraction |
| packages/figures/src/capture.ts | Existing local pinned browser capture and current encoder behavior |
| packages/figures/src/publicMedia.ts | Strict export allowlist and recursive embedded-asset validation |
| packages/figures/brands/profrod/profrod.brand.yaml | ProfRod identity, complete chalkboard/paper treatment, role maps, asset hashes and licences |
| packages/figures/brands/rasa/rasa.brand.yaml | Separately approved Rasa identity/treatment; no ProfRod treatment or assets |
| packages/figures/fixtures/ | Immutable private source, toolchain, font, seed and before/after parity manifests |

No new third-party dependency or general plugin language is proposed. Use existing repository tooling, renderer and encoder dependencies with their exact lock/native identities. The strict brand-file loader accepts data only, no executable snippets, eval, remote imports or arbitrary paths. If the current installed parser cannot represent this finite schema, resolve that exact implementation seam before adding dependencies.

Private producing callers (newsletter, comic/lesson, deck adapters) submit a request containing explicit brand ID/profile digest, immutable finite subject/source digest, target surface/native dimensions, final embed width floor, lettering floor, pinned asset/toolchain/engine identities, owned output root and layout-only or capture mode. API name `renderFigure` is proposed. The private module returns a layout receipt or final-media manifest; consumers receive only finished media plus public alt/caption/MIME/dimensions/srcset and intended publication identity. Site code keeps reader display/access, keyboard/focus/resize/print/error behavior and final-data validation; it imports no producing package/browser/private recipe or brand secrets.

Capture requires the exact successful layout receipt for the same input, subject key/count/phase, resolved brand, renderer, engine, loaded fonts and finished SVG digest. Await subject-specific async readiness, loaded fonts and actual final frame; immediate errors refuse. Actual composed transforms, ink, overflow and final embed width remain binding. Missing, null, unknown, stale or foreign receipt refuses. The existing responsive320/640/960/1520 WebP profile and canonical Comic PNG-before-WebP path remain unchanged until separately accepted.

## B1 — treatment itself belongs to the brand file

ProfRod's board surface, paper appearance, grain, wash, vignette, seeded chalk strokes, watermark, portrait/address placement, colours and role-specific fonts are the ProfRod treatment. Their complete treatment definition lives in the ProfRod brand file, with each referenced resource explicitly hashed and licensed. Shared code must not select chalkboard/paper by default, embed a ProfRod texture, choose a ProfRod face, or implement a hidden ProfRod-look fallback that merely accepts another brand's palette.

The engine interprets only generic explicitly supplied primitives: surfaces/fills, compositing masks, seeded generic noise, paths/strokes, text roles and image placement. Exact existing ProfRod geometry, seeds and rendering order become the explicit ProfRod treatment data and must preserve parity. No redesign, tolerance or rebaselining may disguise a failed extraction. Chalkboard and paper treatment IDs are restricted to ProfRod and refuse when selected by another brand. Rasa receives its own approved explicit treatment; missing treatment refuses rather than falling back to ProfRod.

Brand resource resolution is scoped before reading: a Rasa invocation cannot open ProfRod fonts, portrait, textures or treatment resources, and the reverse cannot read Rasa-only resources. The tests must attempt foreign asset/role/treatment references, unknown IDs and hash mismatches. Render the same representative figure under each brand and inspect actual output: Rasa contains no ProfRod board/paper/grain/wash/vignette/chalk treatment, portrait, watermark or lettering; reverse isolation checks the Rasa identity is absent from ProfRod. Palette or filename tests alone do not close B1. Independent brand owners and Architect judge actual comparisons.

## D1 — fresh full parity baseline

Before extraction, run the unchanged CURRENT owner-approved site renderer on a freshly pinned source tree and installed toolchain. Historical reference1ca080a3092fff, Chrome151/Sharp0.33.5 and WebP995361c5 are anchors, not a replacement for current baseline. Bind fresh canonical source commit/tree, every moving renderer/helper, lock/native/browser/font/asset hash, seed and environment.

Cover every responsive width320/640/960/1520, every treatment that moves, and at least one fixture for each moving producer family: Mermaid/diagram, research/teaching figure, newsletter figure, interactive authoring-to-final-media adapter, comic/lesson and any deck/card producer that actually uses the module. Where a family does not yet call a figure module, state that and do not invent its parity result. Compare exact bytes, or exact decoded RGBA only where an identified encoder-container difference is documented; no visual tolerance. Side-by-side Design/Architect receiving remains separate from exit0.

## D2 — browser network blocked

The future module's headless browser must deny outbound requests for all source-controlled image hrefs, CSS imports/url(), fonts, scripts and redirects. Resolve only pinned local resources through an explicit immutable allowlist; data resources are validated before rendering. Browser routing denial and offline behavior must be tested with malicious external href, imported CSS/font, nested SVG and redirect fixtures, including attempted fetches after the initial frame. Failure to enforce the block refuses capture. Record zero external requests and exact local resources consumed. This future extraction requirement does not retrofit a new sandbox/controller into today's unchanged accepted native operations.

## D3 — public media allowlist

Publish only intended raster media and validated SVG plus public consumer metadata. Use a positive PNG chunk/WebP RIFF allowlist appropriate to the existing delivery format; drop EXIF/XMP, operation text, paths, hostnames and private recipe/provenance. Recursively decode EVERY embedded data URI in published SVG, verify declared MIME/decoded kind/hash/length against the finite public asset allowlist, and inspect decoded content before export. Reject unsupported or active content, external references, unapproved embedded assets and nested invalid metadata. Fonts/images required for portable output must be explicit approved public resources. Inspect decoded pixels/XML/chunks/RIFF, not only string-grep. Preserve complete private originals and provenance separately; never silently relabel sanitized output as the original.

## D4 — licences and permitted use per brand

Each brand file records every asset ID, original source and licence identifier/text reference plus digest, allowed use and redistribution scope, asset-byte digest, resolved relative resource and owning brand. This includes Routed Gothic, Fraunces, board texture, portrait and other embedded resources. Unknown licence or redistribution permission remains an explicit unresolved field and blocks future module adoption of that asset; no guessed open licence. Brand-private ProfRod fonts/portrait are unreadable by other brands. Public export may embed only resources whose recorded permission supports the specific public format. Licence and asset approval are reviewed independently of source parsing and visual acceptance.

## F3 deck source correction and migration boundary

zbs actual18:55 response ans_97b65301da41b242 names current seat-local `build_v3g.py` at `/Volumes/ZeoWorkCS/zbs/class-1029-v3g/build_v3g.py`, copied with outputs to `/Volumes/ZeoWorkCS/zbs/evidence/itam-1029-v3g/`. It is not in a repository; canonical repository/entry remains UNKNOWN. Earlier build_v2.py and Ops build_v3.py are not the current canonical entry. zbs owns this builder; Ops owns copied script/editorial words. It emits episode JSON and references flat pre-rendered PNGs; it calls no figure module. Host/brand/channels/youtube furniture is copied from prior ep-26-v6s.json, not a canonical brand file. Therefore no deck producer/module or canonical-brand migration is claimed complete.

Existing real deck boundaries stay distinct: engine scripts/quality/layout-gate.mjs at1920x1080 and1280x720, proofreader verdict bound to episode text SHA, guarded engine POST/api/episode. Resolve canonical source ownership and the actual figure-producing caller before any deck extraction/migration. Preserve live class priority.

## Acceptance and sequence

F1–F6 remain OPEN. First approve this concrete package/path/version/consumer contract and finite source allocation. Then seal fresh baseline and licences, extract generic mechanism plus complete ProfRod treatment data together without appearance drift, and run exact parity and cross-brand isolation. Then migrate one actual producer/consumer at a time with installed replacement, dependency graph, source/receipt/media/readiness and final embed evidence. Keep rollback source/version; retire old producer only after its consumer works. Neither Council's adequate design read nor this proposal closes implementation, native parity, migration, distribution, operator visual acceptance or publication.

Today's source gate outcomes are separate: Comic57R3 FAILED/SPENT at18:58:28 on one remaining unnecessary assertion, with source restored and lock/process release verified. Thought9R5 ran native nine-DOM successfully but FAILED/SPENT at18:59:54 because the phone helper wrongly required Routed Gothic for an approved Fraunces teaching role. Exact role-aware helper successor is authored and awaiting scoped receiving/fresh native selection; no images or page acceptance are claimed. These content jobs continue independently of future extraction signoff.
