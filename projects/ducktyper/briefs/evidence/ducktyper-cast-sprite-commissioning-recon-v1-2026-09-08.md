# DuckTyper canonical cast to sprite parts — commissioning recon v1

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Prepared by Principal DuckTyper DTP3 under the operator's standing implementation and
integration delegation. This is the next commissioning addendum to IR Bible v4. It records
recon and prepared inputs, not generated or admitted cast parts. **Zero provider calls were
made in this recon.** No elders verdict is requested; the next step is the bounded image pilot.
If a later review is needed, distribute ONE flat Markdown file with its immutable download
link in issue 612. The prior two-file review request is superseded as a distribution instruction.

## Decision and immediate deliverable

Use the existing canonical **ProfRod, Mator and Quackster** SVGs as immutable source references,
convert them deterministically to PNG, and commission a body-parts sheet for each. Start with
Mator's mechanically explicit anatomy, then ProfRod, then Quackster's asymmetric costume and
staff. Evaluate one returned candidate before dispatching its next attempt. Use corrected
candidate plus canonical reference for narrowly described edits, retaining both hashes.

Three 1024-square transparent PNGs, a cast contact sheet, complete source/variant inventory,
and three concrete prompts/request plans have been materialized in:

`/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/cast-commissioning-v1/`

The source SVG canvases are resized with contain and transparent padding; no foreground trim,
recoloring, background removal or generation is applied. These are transport images, not a
new canonical revision. The complete manifests and prompts are embedded below so this document
can be transferred as a single flat file. Media stays in the existing media vault. The PNG
bytes can be reproduced from the named source commit using the embedded preparation script.

**Commissioned representation:** separated raster attachments with stable identities and
explicit registration. A sheet is an authoring/export container. Crop it into individually
hashed PNG attachments before using today's `rigid-raster` runtime contract. Do not introduce
an unimplemented atlas rectangle into strict authored IR, and do not vectorize merely to make
a raster asset look like a limb rig.

## Evidence and freshness

| Repository | Exact inspected revision | Evidence used |
|---|---|---|
| DuckTyper | `9530b25ecabc66b2dd68e6a1f8ab9b8aadadd6bc` | Merged PR147; canonical registries, character metadata, Nano Banana pilots, rig schema, preparer and actual episode consumer |
| Sprite H3 | `9e0567e32f748c4327c9d5f45fe8268146c9c62c` | Clean local checkout; prompt composer and earlier pinned processing/curation recon |
| Modular Character Studio | `6d10bb9168380448baf723463d67a3c40abcf4e6` | Clean local checkout; retained head, expression and boot correction prompts |
| ZeoCore | `ccedd94ac729e52758eaba43d771e3b6458f9fb9` | Freshly fetched origin/main equals inspected checkout; EffectOrchestrator and Notion operation precedent |
| ZEOconnect | `fc82b60c0d22c1e0cf4702142e4459f3ac28e198` | Freshly fetched origin/main; read with git show/git grep, without modifying the older local checkout |

PR147 and org evidence PR627 both report MERGED through the GitHub API. Their prior approval
barriers are closed. The program remains open for actual cast commissioning and qualification.

**Correction to the prior continuation:** ZEOconnect is no longer README-only. Its current
main has a hosted broker, tenant-scoped credential custody, persistence, and Google Workspace
and Bluesky connectors. `git grep` over fetched `origin/main` app/README/tests found no Gemini,
Nano Banana or generativelanguage operation. Its README explicitly limits the alpha to selected
Drive downloads, Docs reads and browser-confirmed Bluesky posts. This is a source observation,
not a claim to have tested deployment or searched every possible external service.

## Canonical cast and migration coverage

The canonical paths are corroborated by the actual imports in `ProfRodRegistry.ts:12`,
`MatorRegistry.ts:20`, `QuacksterRegistry.ts:13`, the metadata projection in
`CharacterMetadata.ts:36–107`, and the successful August 24 Nano Banana pilot manifests.
All three current source hashes equal those historical pilot source hashes.

| Character | Canonical path beneath packages/assets/src/assets | SVG canvas | Catalog entries checked | Prepared PNG |
|---|---|---:|---:|---|
| ProfRod | `profrod/default.svg` | 800 × 800 | 66 | `profrod-canonical.png` |
| Mator | `mator/default.svg` | 1024 × 1024 | 27 | `mator-canonical.png` |
| Quackster | `quackster/quackster-default.svg` | 2048 × 2048 | 39 | `quackster-canonical.png` |

All **132 metadata entries** resolve to readable source files. This is not a claim of 132
distinct animations or complete inventory of registry-internal aliases. ProfRod rope-jump's
metadata thumbnail is frame 00 of an animation; internal `*-right` keys are intentionally
excluded by the projection. Preserve those additional frame and mirror-safety semantics in
the later migration audit. HumanRod is video in this registry. Spike1placeholder is explicitly
non-canonical placeholder art. Neither belongs in these three illustrated-source requests.

The legacy dispatcher still consumes variant ids through the character path; it does not
magically consume prepared PNG sheets. The intended migration has two connected outputs:

1. **Whole-pose compatibility:** retain the public `(character, variant)` vocabulary and bind
   each supported variant to an admitted sprite pose or to a deterministic render of its new
   rig. Existing SVG poses can be rasterized and packed without a provider. A complete mapping
   must cover aliases, animation sequences, anchoring, mirroring, blink and mouth behavior before
   replacing that character's legacy catalog. Do not silently replace all 132 with one default.
2. **Articulated source:** commission the anatomical parts once, register them, and author the
   relevant variant poses/performances as rich rig IR. Their rendered pose/cel sheets are a
   reproducible projection of that IR. Nano Banana is used for art generation and edits; the
   rig and renderer control joint motion and exact timing.

If independently generated complete pose sheets are needed for a specific action, use a
separate action/facing run and curate them through the existing preparer. Unrelated expressions
or actions in atlas cells are not one animation, and grid order does not establish time.
The existing prepared-cel CLI can verify/sample frames; the newly merged episode consumer
consumes articulated productions. A generic prepared-cel or static-atlas variant selector in
the legacy dispatcher is still work to implement, not a delivered consequence of PR147.

## What the blueprint actually supplies

MCS `prompts/records/head-layers.md:1` separates reference assembly from a precisely ordered
breakout grid and requests common scale, omitted features on base layers and hidden overlap.
Its 6-by-3 square grid has equal column widths and equal row heights, not square cells; do not
copy its prose claim of identical cell sizes into a square-cell assumption. The prepared
DuckTyper request uses a 2048-square 4-by-4 grid with exact 512-square cells instead.

MCS `prompts/records/facial-expressions.md` records real failures: eyebrows were baked into eye
pieces, and purported transparent outputs contained an opaque checkerboard. Its corrected
outputs use deterministic cleanup. `boot-corrections.md` records a separate correction for
hollow/open joint construction. Therefore alpha, semantic separation and closed overlap are
observed acceptance requirements, never inferred from the prompt saying so. These records
name built-in ImageGen as their generator; they are prompt-design evidence, not proof that
Nano Banana will reproduce the same outcome.

Sprite H3 `src/sprite_h3/prompting.py` separates identity/style/motion from derived framing,
facing and contact constraints. Preserve that composition pattern, plus pinned selection and
immutable builds from its processing pipeline. Its H3-specific video grammar, sound fields,
frame-count/seed assumptions and ComfyUI execution are not sent to Nano Banana. No ComfyUI UI
or GPU deployment is needed for this image commissioning path.

## Cast-specific parts and prompt decisions

The concrete requests below propose 15 body attachments each for ProfRod and Mator, and 10
for Quackster. They are initial morphology proposals to test against the returned art, not a
claim that obscured knees, hips or neck surfaces were present in the original pixels.

ProfRod preserves the exact sweater text `Rod`, curly hair, glasses and proportions. The
no-labels instruction explicitly exempts canonical garment lettering. Mator preserves its
unequal chest controls, hoses and joint details. Quackster's canonical picture visibly uses
cartoon hands, including the staff grip and raised hand; the older bible's generic example
word “wings” must not override the actual source design.

All part side identifiers are **picture-side at the canonical reference view**. Anatomical
side and additional facing mapping remain separate authored facts; no automatic mirroring is
admitted. Quackster's staff has a 512 × 1024 merged rectangle so it can retain the same scale
as the shorter body parts. Empty cells are declared and must remain empty. No assembled body
is requested inside the part atlas, to avoid another scale/identity competing with Image 1.

The body pass keeps each head complete, with its current face. This is the body commissioning
stage of the full program, not a scope cut: eyes, brows, mouth/visemes, head/hood overlap and
expression substitutions need their own later sheets and channels. A returned head cannot be
declared facially separable. Dynamic garment deformation and order changes also remain open.

## Provider route and the Runtime boundary

`packages/cast-art-pipeline/src/scripts/runNanoBananaBlinkCharacterPilotV2.ts:79–137` is a real
direct invocation precedent: `.env` credential, canonical SVG rendered through Sharp, base64
PNG reference, `POST https://generativelanguage.googleapis.com/v1beta/interactions`, model
`gemini-3.1-flash-image`, and a recorded response. The ProfRod pilot uses the same route.
Historical successful outputs are 1024-square JPEGs with hashes; the pilot manifests record
null usage, so no dollar cost or complete usage accounting can be reconstructed from them.

Current credential presence was checked as a boolean only. Its value was never printed or
copied. No live authentication, quota or model availability test was made during this recon.
The preparation scripts do not use the credential or make any request.

Google's current image documentation confirms the same model and Interactions image-editing
route and documents image MIME/size/aspect configuration. Request PNG at 2K, 1:1 for this
pilot; validate actual MIME, decode and 2048-square dimensions before fixed slicing. PNG
does not guarantee transparent alpha. Retain returned JPEG bytes if a provider returns them,
record the mismatch and any later lossless container conversion rather than renaming it PNG.
[Official image-generation documentation](https://ai.google.dev/gemini-api/docs/image-generation),
[Interactions overview](https://ai.google.dev/gemini-api/docs/interactions-overview), read 2026-09-08.

The existing recursive first-image extractor is a pilot shortcut, not the new adapter
contract. Select the documented final output, never an input echo or intermediate image;
retain the raw response, final artifact, requested and observed model, request hash, input
hashes, MIME, dimensions, provider id, usage when present, and error/finish disposition. A
timeout after send is ambiguous, not proof of no charge. Persist a dispatch marker before
sending; do not replay blindly. A retry or corrective edit gets a distinct attempt identity
and a link to the prior disposition. Authentication failure stops without blind retry.

For the next operator-directed local image pilot, clearly label provenance as a direct pilot.
Standing operator authorization permits that experiment, but it cannot fabricate a Runtime
authorization or effect receipt. The production path needs an admitted image-generation
operation using ZeoCore's existing `EffectOrchestrator`, exact request authorization and
credential-scoped dispatcher, with artifacts and receipts stored through the actual broker.
Re-use those protocols; do not introduce keys, arbitrary provider URLs or synthetic approvals
into authored creative IR. ZEOconnect's current selected-resource Google OAuth connector is
not a Gemini API-key connector. Its implementation/deployment need their own concrete scope.

## Admission and wiring: evidence before swapping the cast

1. Freeze the source PNG/SVG and prompt hashes, request model/settings and predeclared slot
   inventory before the first call. Compare returned dimensions against the requested grid.
2. Preserve original response bytes. Verify cell occupancy and count, empty slots, padding,
   isolated semantics, correct sides and scale before slicing. Connected-component count alone
   cannot establish part count: one valid part may contain disconnected paint.
3. Generate a real alpha matte and inspect it over white, black and checker backgrounds. Exact
   green and magenta, each within max-channel distance 24, collided with zero nonzero-alpha
   pixels in the three prepared canonical PNGs. This limited measurement does not establish
   generated-color safety or accept any threshold. Start with green because it avoids copying
   ProfRod's visible purple fringe into the background family; inspect every candidate anew.
4. Current `prepare.ts:89–137` removes only border-connected key pixels. It intentionally does
   not solve enclosed background holes, decontamination, soft matte or despill. Glasses, grips
   and curled fingers expose this boundary. Use explicit reviewed masks/foreground semantics
   for enclosed regions; never remove all green globally or erase white eyes/teeth to mimic
   transparency. Preserve alpha convention, transparent RGB policy and processing revision.
5. Slice by the fixed half-open rectangles, retain source rectangle and any trim translation,
   and hash each output. Do not independently normalize each anatomical part's height or feet
   baseline with the cel preparer: that destroys their shared anatomical scale. The preparer's
   one-reference registration remains appropriate for a full-character clip.
6. Author landmark/joint positions in the cropped PNG coordinates and a registration back to
   the assembled rest pose. Bind each raster to its bone using the existing attachment affine.
   `schema.ts:108–120` already supports assetRef, assetDigest, width, height, bone and attachment;
   `resolve.ts:330–343` composes attachment through the bone and delivery transform. The current
   renderer has no atlas source-rectangle field. Extracted per-part PNGs fit the actual contract.
7. Reassemble the neutral pose next to the exact canonical reference. Score and inspect identity,
   readable lettering, silhouette, facing, palette, scale, contact, overlap and exposed holes.
   Hash identity proves bytes, not cast fidelity. Source-inferred hidden geometry stays marked
   inferred even when the recomposition looks plausible.
8. Exercise neck, shoulders, elbows, hips and knees at declared extrema; check forearm-hand and
   leg-foot seams, cross-body occlusion, staff grip and robe/tail order. Require a missing-part,
   duplicate-id, crossed-cell, wrong-dimension, swapped-side, changed-source and raster-tamper
   refusal case. Do not pretend an opaque pixel box proves a contact or hidden geometry.
9. Drive an experimental authored production through the shared resolver and existing episode
   raster loader. The loader verifies raw image hashes; it still labels qualification UNKNOWN.
   A still, joint-extreme contact sheet and short moving render are required evidence for the
   operator. A generated atlas alone is not an end-to-end rigging demonstration.
10. After visual acceptance, provide the explicit legacy variant-to-sprite/rig-pose mapping and
    all affected consumer tests. Freeze a cast revision and its whole dependency inventory.
    Preserve the old canonical revision until replacement evidence covers its advertised uses.

## IR Bible commissioning addendum

Separate three records: a **generation request/attempt**, an immutable **candidate PartSet**,
and an **admitted cast revision**. They cannot be promoted into one another by a file existing.
The following are design requirements, not new fields accepted by the current strict schema:

| Record | Required creative/evidence information |
|---|---|
| Commission | Character/source revision; reference byte pins; intended facing; explicit morphology; required and empty slots; permitted inference; identity constraints; prompt revision; output geometry; observed/requested provider parameters |
| Attempt | Prior attempt/edit target; dispatch/finish disposition; original outputs and provider id; input/prompt/output hashes; processing recipe and artifact inventory; Runtime receipt when genuinely issued, otherwise explicit direct-pilot provenance |
| Candidate PartSet | Stable semantic id and picture/anatomical-side mapping; crop and trim transform; native pixel size; shared units; matte/alpha policy; named landmarks; rest placement; bone/attachment binding; draw order; hidden overlap regions and provided/inferred/unknown status; optional versus required |
| Admission | Exact source/candidate/rig/delivery pins; completeness and integrity results; seams/extrema/contact/identity evidence; reviewer/operator disposition; unresolved capability boundaries; promotion scope and superseded cast revision |

Optimize bounded authored parameters against named diagnostics and replayable renders. Keep
generated proposals separate from evaluator results, and keep perceptual UNKNOWN visible to
Codex through ZEO Runtime. No score threshold self-authorizes canonical identity or painted
quality. This addendum continues Bible v4 section 4; it does not redefine its time/transform
contracts or waive the remaining painter, facial, source-time and Runtime obligations.

## Executed checks and next act

Executed: three canonical SVGs decoded and rendered to PNG; 132 metadata paths read and
hashed; no missing entries; canonical hashes match August pilot records; PNG alpha bounds
measured; 3 request layouts cover every sheet cell exactly once with no duplicate required
part ids; exact green/magenta collision probe; remote freshness and merged-PR checks. The
canonical contact image was inspected for input preparation and morphology, not approved as
new generated art. No product code changed, so no new full product test run is claimed.

Next act is to execute **Mator parts v1** as one recorded Nano Banana image attempt using the
prepared request, preserve and inspect its output, and make a targeted correction if needed.
Then repeat the method for ProfRod and Quackster. No elders review or new Master permission
is a prerequisite. Successful commissioning must proceed into parts registration, rigging,
variant compatibility and render evidence; this recon is not the program's completion.


## Embedded preparation records

These are prepared records, not provider execution receipts. File hashes below refer to the
original UTF-8 bytes; the fenced contents preserve those bytes except the enclosing fence.

### inputs-manifest.json

<!-- CAST_RECON_FILE {"name": "inputs-manifest.json", "bytes": 38213, "sha256": "2f80557822fd131c6432eb19c446710e08866792dceda4ff3cc646e01b0449f6"} -->
~~~~~~~~text
{
  "schemaVersion": "ducktyper-cast-commissioning-recon/1",
  "qualification": "UNKNOWN",
  "providerCalls": 0,
  "rendererVersions": {
    "aom": "3.9.1",
    "archive": "3.7.4",
    "cairo": "1.18.0",
    "cgif": "0.4.1",
    "exif": "0.6.24",
    "expat": "2.6.2",
    "ffi": "3.4.6",
    "fontconfig": "2.15.0",
    "freetype": "2.13.2",
    "fribidi": "1.0.15",
    "glib": "2.81.1",
    "harfbuzz": "9.0.0",
    "heif": "1.18.2",
    "highway": "1.2.0",
    "imagequant": "2.4.1",
    "lcms": "2.16",
    "mozjpeg": "4.1.5",
    "pango": "1.54.0",
    "pixman": "0.43.4",
    "png": "1.6.43",
    "proxy-libintl": "0.4",
    "rsvg": "2.58.93",
    "spng": "0.7.4",
    "tiff": "4.6.0",
    "vips": "8.15.3",
    "webp": "1.4.0",
    "xml": "2.13.3",
    "zlib-ng": "2.2.1",
    "sharp": "0.33.5"
  },
  "normalization": "Full canonical SVG canvas to 1024 square with contain and transparent padding; no foreground trim, no recoloring",
  "records": [
    {
      "id": "profrod",
      "sourcePath": "packages/assets/src/assets/profrod/default.svg",
      "sourceDigest": "sha256:10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c",
      "sourceSize": [
        800,
        800
      ],
      "sourceBytes": 100835,
      "png": "profrod-canonical.png",
      "pngDigest": "sha256:319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070",
      "pngBytes": 148193,
      "pngSize": [
        1024,
        1024
      ],
      "alphaBoundsHalfOpen": [
        256,
        28,
        758,
        999
      ],
      "transparentPixels": 645514,
      "opaquePixels": 399975,
      "variants": [
        {
          "id": "default",
          "path": "profrod/default.svg",
          "mediaKind": "image",
          "digest": "sha256:10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c",
          "exists": true
        },
        {
          "id": "pointing",
          "path": "profrod/profrod-pointing.svg",
          "mediaKind": "image",
          "digest": "sha256:6513774aba9d650f9af1436234aa09ed6e5dd5196b0661ec860f90d093c82472",
          "exists": true
        },
        {
          "id": "typing",
          "path": "profrod/profrod-typing.svg",
          "mediaKind": "image",
          "digest": "sha256:2904b1393e09102307bb9d46117b528675445d20f6da71862cf3f51e0a6e2b70",
          "exists": true
        },
        {
          "id": "thumbs-up",
          "path": "profrod/profrod-thumbs-up.svg",
          "mediaKind": "image",
          "digest": "sha256:19c032f55062b11d24ed8d2a8742cac06e33793c37879beddc57d1464e6ad8da",
          "exists": true
        },
        {
          "id": "poking",
          "path": "profrod/profrod-poking.svg",
          "mediaKind": "image",
          "digest": "sha256:be4da0d9213afda71fd0e891eeede3b6fdd76caa7018f8feb97892f82d1e779a",
          "exists": true
        },
        {
          "id": "mouth-closed",
          "path": "profrod/profrod-mouth-closed.svg",
          "mediaKind": "image",
          "digest": "sha256:5adfe9d9d86cddad54a82496b74eba431d43edbfbef9a1c0867c902e8ed0d14c",
          "exists": true
        },
        {
          "id": "mouth-mid",
          "path": "profrod/profrod-mouth-mid.svg",
          "mediaKind": "image",
          "digest": "sha256:79390e5ac7ff3f4fbc39c65dab8a0e521796e8f356346a9c62b9889668ced819",
          "exists": true
        },
        {
          "id": "mouth-wide",
          "path": "profrod/profrod-mouth-wide.svg",
          "mediaKind": "image",
          "digest": "sha256:9fd87f4be83142d21075035d727f0ca09cf940a340a02c89f0eb07029afe9fd1",
          "exists": true
        },
        {
          "id": "rope-jump",
          "path": "profrod/profrod-rope-jump-00.svg",
          "mediaKind": "animation",
          "digest": "sha256:b058485bd004ad4f97756962b6733ad2911612c8d34fda18127289674205e5f7",
          "exists": true
        },
        {
          "id": "act-analyzing-data-atomic",
          "path": "profrod/profrod-act-analyzing-data-atomic.svg",
          "mediaKind": "image",
          "digest": "sha256:b153b2d86aa1427e1dea49a1a9867df4a61db5f6c79827a56850bcc647b707a1",
          "exists": true
        },
        {
          "id": "act-analyzing-data-midcentury-wo-background",
          "path": "profrod/profrod-act-analyzing-data-midcentury-wo-background.svg",
          "mediaKind": "image",
          "digest": "sha256:434057b7480dbaa9c65bd9ef0f843593070e79f679ba5febd1a2f5a415c7554d",
          "exists": true
        },
        {
          "id": "act-analyzing-data-midcentury",
          "path": "profrod/profrod-act-analyzing-data-midcentury.svg",
          "mediaKind": "image",
          "digest": "sha256:a4eb490ed00b0b1444f03d017e5edfacc3d2dbaca2a2cae189e3390ad1eb1f90",
          "exists": true
        },
        {
          "id": "act-analyzing-data",
          "path": "profrod/profrod-act-analyzing-data.svg",
          "mediaKind": "image",
          "digest": "sha256:42815885ee9d26da7c044d871e7a387762c5c3131974d70532741d77c054d24b",
          "exists": true
        },
        {
          "id": "act-atomic-jetpack-leap",
          "path": "profrod/profrod-act-atomic-jetpack-leap.svg",
          "mediaKind": "image",
          "digest": "sha256:332934340f21d4131847fabe9e402c1cbdce74d987e73351a6978bfc0bfa3ce3",
          "exists": true
        },
        {
          "id": "act-building-midcentury-tools",
          "path": "profrod/profrod-act-building-midcentury-tools.svg",
          "mediaKind": "image",
          "digest": "sha256:147cc7b4fa81a8118a1dfa8366384964b44c26c3204f7912898c66a4389468d8",
          "exists": true
        },
        {
          "id": "act-building-with-tools",
          "path": "profrod/profrod-act-building-with-tools.svg",
          "mediaKind": "image",
          "digest": "sha256:cbd7275639048fd0734590fc003f81eae9a52e27d3b6e4cc6c412de2cf47a02c",
          "exists": true
        },
        {
          "id": "act-building",
          "path": "profrod/profrod-act-building.svg",
          "mediaKind": "image",
          "digest": "sha256:fcb85c0229232e9a3c70d685faf900af96954efffd013f923fe1ad1f775efc38",
          "exists": true
        },
        {
          "id": "act-business-briefcase",
          "path": "profrod/profrod-act-business-briefcase.svg",
          "mediaKind": "image",
          "digest": "sha256:04f78c178218ec5eb69610e27efd1f994195b95541a24eb4eecf6f308450e38f",
          "exists": true
        },
        {
          "id": "act-celebrating",
          "path": "profrod/profrod-act-celebrating.svg",
          "mediaKind": "image",
          "digest": "sha256:b0e818465a8efad7d6d2bceeff7900f913ce53dd1344084dd8e7ad356c1df768",
          "exists": true
        },
        {
          "id": "act-connecting-atomic-systems",
          "path": "profrod/profrod-act-connecting-atomic-systems.svg",
          "mediaKind": "image",
          "digest": "sha256:080dae147dd563e42a7dfcafdb38c1d056ca57e1c5540bfbc2a22ed2a3a3e2a0",
          "exists": true
        },
        {
          "id": "act-connecting-enterprise-systems",
          "path": "profrod/profrod-act-connecting-enterprise-systems.svg",
          "mediaKind": "image",
          "digest": "sha256:058ff46347f3da1aaf718704c20ad587225a0cbfe512a823aca14d6c1cf45ad6",
          "exists": true
        },
        {
          "id": "act-crafting-prompt",
          "path": "profrod/profrod-act-crafting-prompt.svg",
          "mediaKind": "image",
          "digest": "sha256:fcee71c4537a584990cdf740bbe52bcc5dfc481a2d69c341ca49f97d2109afab",
          "exists": true
        },
        {
          "id": "act-headed-to-ai-class",
          "path": "profrod/profrod-act-headed-to-ai-class.svg",
          "mediaKind": "image",
          "digest": "sha256:243c0dc0aaf43ffc88b5d28cd1c935996450d146faf52154db332129698ca0ca",
          "exists": true
        },
        {
          "id": "act-headset-ready-to-help",
          "path": "profrod/profrod-act-headset-ready-to-help.svg",
          "mediaKind": "image",
          "digest": "sha256:c73850bacb45707bec3af05ef839f9b1d5223c54f8ed9f861b101132a51bb17a",
          "exists": true
        },
        {
          "id": "act-helicopter-hat-flying",
          "path": "profrod/profrod-act-helicopter-hat-flying.svg",
          "mediaKind": "image",
          "digest": "sha256:d9d0ea4f3c5807db5542f0ee1e2bcb7e64d4e8e360feb5e7fb06d3bb9521ea0d",
          "exists": true
        },
        {
          "id": "act-helicopter-hat-hover",
          "path": "profrod/profrod-act-helicopter-hat-hover.svg",
          "mediaKind": "image",
          "digest": "sha256:8ee0f7e0a43b4cd70986fd4ad0f6d175bb22e1fc7e569dde11eb0f7639b1366b",
          "exists": true
        },
        {
          "id": "act-holding-trophy",
          "path": "profrod/profrod-act-holding-trophy.svg",
          "mediaKind": "image",
          "digest": "sha256:e78069560562bf1291878e3f636e4e3dbb1224ea9d4a9e0eb86472761f5633dd",
          "exists": true
        },
        {
          "id": "act-jetpack-hover",
          "path": "profrod/profrod-act-jetpack-hover.svg",
          "mediaKind": "image",
          "digest": "sha256:75a9fc67af4d0283019edd04e04f562da834d36c5e255bf43b7e18e380ef2928",
          "exists": true
        },
        {
          "id": "act-jetpack-leap",
          "path": "profrod/profrod-act-jetpack-leap.svg",
          "mediaKind": "image",
          "digest": "sha256:cb0af43bdee8235a6b85f3d761250ffe66e2c1c4b2a1f3acd0120d5471a24e8c",
          "exists": true
        },
        {
          "id": "act-lifting-trophy",
          "path": "profrod/profrod-act-lifting-trophy.svg",
          "mediaKind": "image",
          "digest": "sha256:b40f11594a174388f9e5de3c94ec4c49cd1ce8a1333c1d6885f2768ee12e9ea2",
          "exists": true
        },
        {
          "id": "act-nurturing-seedling",
          "path": "profrod/profrod-act-nurturing-seedling.svg",
          "mediaKind": "image",
          "digest": "sha256:b0229c386a9243d2ce8479c3219c41265cdf5f6176f9f3cabb6438062960ae76",
          "exists": true
        },
        {
          "id": "act-orchestrating-workflows-atomic-optimistic",
          "path": "profrod/profrod-act-orchestrating-workflows-atomic-optimistic.svg",
          "mediaKind": "image",
          "digest": "sha256:f2f8c80d4d8562e07e4a08c51103cf6e23f9845003ae7e90b5529587853e02d5",
          "exists": true
        },
        {
          "id": "act-orchestrating-workflows-atomic",
          "path": "profrod/profrod-act-orchestrating-workflows-atomic.svg",
          "mediaKind": "image",
          "digest": "sha256:2da8f07e8dddd111871417b3db9388dd90b54f2ea65e5af0444d139ca814d3c6",
          "exists": true
        },
        {
          "id": "act-orchestrating-workflows",
          "path": "profrod/profrod-act-orchestrating-workflows.svg",
          "mediaKind": "image",
          "digest": "sha256:e10e65baf2b92b6675e8ba0488cf99eff85c2fa367947d0a685b7b6600608eb4",
          "exists": true
        },
        {
          "id": "act-presenting",
          "path": "profrod/profrod-act-presenting.svg",
          "mediaKind": "image",
          "digest": "sha256:a5a5055baf80995f5a1509e086abee599cfcafdbf328b70cd5369c1b6cd90701",
          "exists": true
        },
        {
          "id": "act-puzzled",
          "path": "profrod/profrod-act-puzzled.svg",
          "mediaKind": "image",
          "digest": "sha256:c21d39f89a35c613072729c017bd8dc0c92ac7baecc36c0fcd127c32131e420b",
          "exists": true
        },
        {
          "id": "act-reading-couch",
          "path": "profrod/profrod-act-reading-couch.svg",
          "mediaKind": "image",
          "digest": "sha256:763df0ef2bf71b8f95e61f9f908ab201c7139ae7833384f311ec3883a9d886da",
          "exists": true
        },
        {
          "id": "act-reading-midcentury",
          "path": "profrod/profrod-act-reading-midcentury.svg",
          "mediaKind": "image",
          "digest": "sha256:2ae606597b2cfeb844c84dda1aa93ecdf4560fa602d5812100c052b96a0eef06",
          "exists": true
        },
        {
          "id": "act-reading",
          "path": "profrod/profrod-act-reading.svg",
          "mediaKind": "image",
          "digest": "sha256:df0278ba80d6a891a862e9db5a837ebd0f8be273fd5c46d93a725c7bf957df3a",
          "exists": true
        },
        {
          "id": "act-ready-to-teach",
          "path": "profrod/profrod-act-ready-to-teach.svg",
          "mediaKind": "image",
          "digest": "sha256:90b4ed5ded8f85e95c15211ef688e7e2d3316de62645976dd3526efa8fb2c501",
          "exists": true
        },
        {
          "id": "act-ready-to-work",
          "path": "profrod/profrod-act-ready-to-work.svg",
          "mediaKind": "image",
          "digest": "sha256:63f3cd0539b9162763ebe28bd82e4c96f689fc6619d0919e96eda7a12bda4086",
          "exists": true
        },
        {
          "id": "act-scaling-automations-atomic-optimistic",
          "path": "profrod/profrod-act-scaling-automations-atomic-optimistic.svg",
          "mediaKind": "image",
          "digest": "sha256:54fb478ea1c4d8cceb1da144f4067c962b5a295e414d5346f10a6a3950ced5be",
          "exists": true
        },
        {
          "id": "act-scaling-automations",
          "path": "profrod/profrod-act-scaling-automations.svg",
          "mediaKind": "image",
          "digest": "sha256:f8856859f13ea759df506a59e835cab4254b4227040712a5c4570befe5684a46",
          "exists": true
        },
        {
          "id": "act-strategic-chess-piece",
          "path": "profrod/profrod-act-strategic-chess-piece.svg",
          "mediaKind": "image",
          "digest": "sha256:37236c79ab9dd5f88eb994baaf2b1808232989a895f487b7236351cd7e641f00",
          "exists": true
        },
        {
          "id": "act-strategic-thinking",
          "path": "profrod/profrod-act-strategic-thinking.svg",
          "mediaKind": "image",
          "digest": "sha256:f9e065050058bfbafe87774fc7315211de310db401552dbd111476cb60d5be51",
          "exists": true
        },
        {
          "id": "act-studying-midcentury",
          "path": "profrod/profrod-act-studying-midcentury.svg",
          "mediaKind": "image",
          "digest": "sha256:d7a5374db410fc1b1c4da477f50e8f1b9c4e9a77d0a5859588749a0cbca94dcd",
          "exists": true
        },
        {
          "id": "act-studying-notebook",
          "path": "profrod/profrod-act-studying-notebook.svg",
          "mediaKind": "image",
          "digest": "sha256:16af402fc6c6bbc945f70fcdcbcddcfc30b5506b10163f2dd75d54c8827f3a14",
          "exists": true
        },
        {
          "id": "act-talking",
          "path": "profrod/profrod-act-talking.svg",
          "mediaKind": "image",
          "digest": "sha256:86e00a6a084393afff89684a99ee5197c8cf8963d93bb038013b2634a9800626",
          "exists": true
        },
        {
          "id": "act-teaching",
          "path": "profrod/profrod-act-teaching.svg",
          "mediaKind": "image",
          "digest": "sha256:4526d9478e5ce03e2e80420a583040f875bd22df3836c9d9944367736c3fb80f",
          "exists": true
        },
        {
          "id": "act-coffee-mug",
          "path": "profrod/profrod-act-coffee-mug.svg",
          "mediaKind": "image",
          "digest": "sha256:ab44d3380aee178232d930b0953d9f39e0f6f5040edad2d7cca76275a526723a",
          "exists": true
        },
        {
          "id": "act-desk-bell",
          "path": "profrod/profrod-act-desk-bell.svg",
          "mediaKind": "image",
          "digest": "sha256:8e1b688bc943cd6a732927b6e1f2a72ddb1f30a9e614c7473658f990a71008b0",
          "exists": true
        },
        {
          "id": "act-empty-box",
          "path": "profrod/profrod-act-empty-box.svg",
          "mediaKind": "image",
          "digest": "sha256:9bd15a4c0a154de36b5653c0b1e6242fdf086e716895057b24353fe3f9b63e1c",
          "exists": true
        },
        {
          "id": "act-erasing-blank-board",
          "path": "profrod/profrod-act-erasing-blank-board.svg",
          "mediaKind": "image",
          "digest": "sha256:a5a70ea3e187eac8ad2cbdad5d93f3305e8c7547fd01e091f7f5240de5eb2438",
          "exists": true
        },
        {
          "id": "act-explaining-desk-edge",
          "path": "profrod/profrod-act-explaining-desk-edge.svg",
          "mediaKind": "image",
          "digest": "sha256:386193a2245dce059021d84262e25159de6639551614441fffe86eda5473987f",
          "exists": true
        },
        {
          "id": "act-gold-star",
          "path": "profrod/profrod-act-gold-star.svg",
          "mediaKind": "image",
          "digest": "sha256:c003a8d149706a7991f4320d99ecfb387ada0a25ad16c4a5c8371ca72b314b76",
          "exists": true
        },
        {
          "id": "act-pointing-at-50s-atom-chalkboard",
          "path": "profrod/profrod-act-pointing-at-50s-atom-chalkboard.svg",
          "mediaKind": "image",
          "digest": "sha256:65c6349797b541551adc4675bae16dca313d0f837c0907b1eb08130d64e63178",
          "exists": true
        },
        {
          "id": "act-pointing-at-data-insights-chalkboard",
          "path": "profrod/profrod-act-pointing-at-data-insights-chalkboard.svg",
          "mediaKind": "image",
          "digest": "sha256:bdc35133ce53a2694bdee2df8f4da75a630ae15664429cf37200ab6432e6f2c9",
          "exists": true
        },
        {
          "id": "act-reading-aloud",
          "path": "profrod/profrod-act-reading-aloud.svg",
          "mediaKind": "image",
          "digest": "sha256:1d22f3f31af5e6e1cdc20f638590dec9fed168d55376cb7a304161669d91714d",
          "exists": true
        },
        {
          "id": "act-searching-magnifier",
          "path": "profrod/profrod-act-searching-magnifier.svg",
          "mediaKind": "image",
          "digest": "sha256:b0c09661eca47ee07372b185be1e098ce294aea8011dc897817b76bcb7560f92",
          "exists": true
        },
        {
          "id": "act-shrugging",
          "path": "profrod/profrod-act-shrugging.svg",
          "mediaKind": "image",
          "digest": "sha256:4d1183db8ac5f2111f8ceb6d7e6c67add1b869a96a9908ee60b3bd15ad813c13",
          "exists": true
        },
        {
          "id": "act-tipping-hat",
          "path": "profrod/profrod-act-tipping-hat.svg",
          "mediaKind": "image",
          "digest": "sha256:409ebb4d249eb775c67bbd72c26a964af9c1656f4959e105e8dc0edfadcfe934",
          "exists": true
        },
        {
          "id": "act-watching-video-retrofuturistic",
          "path": "profrod/profrod-act-watching-video-retrofuturistic.svg",
          "mediaKind": "image",
          "digest": "sha256:ae6a893ad2b2b4e7581ba05ee9cea3de58e5f4467e09545d940e4a5476aa82fd",
          "exists": true
        },
        {
          "id": "act-wielding-atomic-power",
          "path": "profrod/profrod-act-wielding-atomic-power.svg",
          "mediaKind": "image",
          "digest": "sha256:8c4d7ec98277a903abc366c8fe54bcde2bf9283b18b8b6a37383e303689c0c95",
          "exists": true
        },
        {
          "id": "act-wielding-lightning-power",
          "path": "profrod/profrod-act-wielding-lightning-power.svg",
          "mediaKind": "image",
          "digest": "sha256:0ce084641a9a1ef94ea55bfcb4b4069c063466d0adbbe12a80d157eb2a80adae",
          "exists": true
        },
        {
          "id": "face-excited",
          "path": "profrod/profrod-face-excited.svg",
          "mediaKind": "image",
          "digest": "sha256:0cc307121136e4dad80c700ee207d181bace6fdf76eba78eca86c1a12a3b7f30",
          "exists": true
        },
        {
          "id": "face-happy-grin",
          "path": "profrod/profrod-face-happy-grin.svg",
          "mediaKind": "image",
          "digest": "sha256:0661564fd6b3b014700a88d66df1d24b2574bb28a709d849aa2524bf647d2a1d",
          "exists": true
        }
      ]
    },
    {
      "id": "mator",
      "sourcePath": "packages/assets/src/assets/mator/default.svg",
      "sourceDigest": "sha256:92b14570a84f4644b7f740799c8487627e4ba5bfd9a741571d28bee4e4489806",
      "sourceSize": [
        1024,
        1024
      ],
      "sourceBytes": 322576,
      "png": "mator-canonical.png",
      "pngDigest": "sha256:8e56f30409493e01ceda8fb0ba9314ddac7d8d564e5a534e83eeccd4cb84dcc8",
      "pngBytes": 343473,
      "pngSize": [
        1024,
        1024
      ],
      "alphaBoundsHalfOpen": [
        60,
        44,
        968,
        951
      ],
      "transparentPixels": 452850,
      "opaquePixels": 591400,
      "variants": [
        {
          "id": "default",
          "path": "mator/default.svg",
          "mediaKind": "image",
          "digest": "sha256:92b14570a84f4644b7f740799c8487627e4ba5bfd9a741571d28bee4e4489806",
          "exists": true
        },
        {
          "id": "greeting",
          "path": "mator/mator-greeting-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:a45ec658182af25670e4a533433336e089020862de7dc3a6d29d35c840f41a72",
          "exists": true
        },
        {
          "id": "celebrating",
          "path": "mator/mator-celebrating-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:cb6055309f359866596466e65f5f9da2bd450803d924f3d33b8726c6a5880821",
          "exists": true
        },
        {
          "id": "confused",
          "path": "mator/mator-confused-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:6c3d3f9c641be287311a104c0b92a8b0f2c06f02918a28991a5d9597b349b2e0",
          "exists": true
        },
        {
          "id": "teaching",
          "path": "mator/mator-teaching-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:fa48c34611723d7d82a242c31c9eeda795610cab8e2dbbd8271f12d0f0fb0d79",
          "exists": true
        },
        {
          "id": "reading",
          "path": "mator/mator-reading-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:29baeec9e797bd9e63e397943b14cc5c62c3420fbc5b2697c1a598e723321efd",
          "exists": true
        },
        {
          "id": "searching",
          "path": "mator/mator-searching-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:a0e4f9ccd1fcaf384b87c143348ffdb6b42018e2709ba171c6c70ca722fa593b",
          "exists": true
        },
        {
          "id": "working",
          "path": "mator/mator-working-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:372d756612e5c8d07728489b7c9b0048ac7643fbff87c7f417a5e26563db0357",
          "exists": true
        },
        {
          "id": "studying",
          "path": "mator/mator-studying-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:08773a04146ddbe119a160529c3dc1875731202a8df1ed0879e7452079b8c70b",
          "exists": true
        },
        {
          "id": "watching",
          "path": "mator/mator-watching-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:1c59f14b6eb8b3f729db7ce19bc9682c9019bdc63036a27a659ce54b1b18f299",
          "exists": true
        },
        {
          "id": "building",
          "path": "mator/mator-building-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:d0461718efa3cc9aadacee60c38b0aae015f36d06ba39e203885f6dc41c33c53",
          "exists": true
        },
        {
          "id": "seedling",
          "path": "mator/mator-seedling-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:9630b9dd3cee57b3e860e46f3ad05133f38451c74e2bcda7fb15e52efd13b2af",
          "exists": true
        },
        {
          "id": "rocket",
          "path": "mator/mator-rocket-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:2a9ef0478da1b2a08a5584ae0072ac859613dcdd5ce8e33a1a8d4065c893c688",
          "exists": true
        },
        {
          "id": "trophy",
          "path": "mator/mator-trophy-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:0ec06fed499890d7e872b7d2461e843f2afd6df1f1bfd301237dddd620ccbca3",
          "exists": true
        },
        {
          "id": "automation",
          "path": "mator/mator-automation-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:d098e2c8eb482d06de9953d5e4803c09bde9ac0a304a26da2e043fda2c68d337",
          "exists": true
        },
        {
          "id": "lightning",
          "path": "mator/mator-lightning-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:48f3654255af7600cea869118bf19b764b52c31b8da75515b1600f2d1db62127",
          "exists": true
        },
        {
          "id": "chatting",
          "path": "mator/mator-chatting-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:1a4fbaee455cec9499293cd1426c5df43265bee54e422f6498b71790bf46e5fe",
          "exists": true
        },
        {
          "id": "analytics",
          "path": "mator/mator-analytics-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:366c7b59990b85b37f0f51e0620c7c00e0d366657a39a6b9cd900ca53b5dbca8",
          "exists": true
        },
        {
          "id": "prompting",
          "path": "mator/mator-prompting-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:5cb610fbbc308241518eac399a69530134cfd96cbacf3863c51a47f399924f96",
          "exists": true
        },
        {
          "id": "integrating",
          "path": "mator/mator-integrating-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:7ff4787eb144134377da23871c6efceffe392da4ed424e26974b0a7aa568f24c",
          "exists": true
        },
        {
          "id": "scaling",
          "path": "mator/mator-scaling-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:0297c38eb5c178b3432fd23b6390e77006712f75440c795be2bd73e78102b12b",
          "exists": true
        },
        {
          "id": "support",
          "path": "mator/mator-support-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:c17bb3e231716eaa9e51ab5be583d5efd8992e0780cf051d730040e23c726153",
          "exists": true
        },
        {
          "id": "sales",
          "path": "mator/mator-sales-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:d8995c1b08fa7b7b5af039b16507a08a2acd60ee2946adb490c360fef73be59a",
          "exists": true
        },
        {
          "id": "strategy",
          "path": "mator/mator-strategy-1024x1024.svg",
          "mediaKind": "image",
          "digest": "sha256:5db2af19a2d09ed43c5f759f754506329db1e7b8cbbb0c2215d3f7eec52dc8cd",
          "exists": true
        },
        {
          "id": "mouth-closed",
          "path": "mator/mator-mouth-closed.svg",
          "mediaKind": "image",
          "digest": "sha256:a9242b7d809d5f213e9cd34ab66dca5d8f4403de0a8b0db8a91be457324a1086",
          "exists": true
        },
        {
          "id": "mouth-mid",
          "path": "mator/mator-mouth-mid.svg",
          "mediaKind": "image",
          "digest": "sha256:057ab034830ef1c1d781bfa1bd2d829fac4b1c6801f11de2a15c47fc2d037f78",
          "exists": true
        },
        {
          "id": "mouth-wide",
          "path": "mator/mator-mouth-wide.svg",
          "mediaKind": "image",
          "digest": "sha256:2b051f61c10456902aa62eb58120014eee4cd7e4351321d98d5f1030046e3c7a",
          "exists": true
        }
      ]
    },
    {
      "id": "quackster",
      "sourcePath": "packages/assets/src/assets/quackster/quackster-default.svg",
      "sourceDigest": "sha256:4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d",
      "sourceSize": [
        2048,
        2048
      ],
      "sourceBytes": 778818,
      "png": "quackster-canonical.png",
      "pngDigest": "sha256:a6161dbe7caf9ede05962d333b2cbe0dd6bd5d899396e24ec58ffbff7c9fdd25",
      "pngBytes": 300008,
      "pngSize": [
        1024,
        1024
      ],
      "alphaBoundsHalfOpen": [
        128,
        32,
        896,
        1003
      ],
      "transparentPixels": 496820,
      "opaquePixels": 534970,
      "variants": [
        {
          "id": "scheming",
          "path": "quackster/quackster-scheming.svg",
          "mediaKind": "image",
          "digest": "sha256:662670136c084e8fec4b619c0eb2936a55e7d5339fe4827aa22dbba4972ed1fb",
          "exists": true
        },
        {
          "id": "joyful",
          "path": "quackster/quackster-joyful.svg",
          "mediaKind": "image",
          "digest": "sha256:59af507f8f75528b03c8deb45c82c65b890eeb6663f4d57c57c6395a2f2e5992",
          "exists": true
        },
        {
          "id": "casting",
          "path": "quackster/quackster-casting.svg",
          "mediaKind": "image",
          "digest": "sha256:88402595524a6e92ed03b2d625906285507ec1a81dc8bc515bf1e118f32dba24",
          "exists": true
        },
        {
          "id": "flying",
          "path": "quackster/quackster-flying.svg",
          "mediaKind": "image",
          "digest": "sha256:b9a51f8b6c1f9b4fe56213ec6f1ed8081e9f08d71e43458320502a1607b7075a",
          "exists": true
        },
        {
          "id": "listening",
          "path": "quackster/quackster-listening.svg",
          "mediaKind": "image",
          "digest": "sha256:f3f76bee44dd15a112f645ae7a12de2e121b444c5f9b9bde4f2f5161423353dd",
          "exists": true
        },
        {
          "id": "conducting",
          "path": "quackster/quackster-conducting.svg",
          "mediaKind": "image",
          "digest": "sha256:f18bc3a5a73b78d484f3e9bbe17c73ea26745aaefce411b3813784c2e912f744",
          "exists": true
        },
        {
          "id": "explaining",
          "path": "quackster/quackster-explaining.svg",
          "mediaKind": "image",
          "digest": "sha256:dde9eca469e05fa954e7338dc957cf9bf4b6a9a0ab80cd2a5a656957460a16da",
          "exists": true
        },
        {
          "id": "gardening",
          "path": "quackster/quackster-gardening.svg",
          "mediaKind": "image",
          "digest": "sha256:acec638d740af3996fe327d9c3f1ae33e6265c16b2480f79c9e9fda6d9ab82fb",
          "exists": true
        },
        {
          "id": "portal-casting",
          "path": "quackster/quackster-portal-casting.svg",
          "mediaKind": "image",
          "digest": "sha256:a5a918515f40643ccbf111ed3b6f582399cdb33cdf153123ea7f7783405094c9",
          "exists": true
        },
        {
          "id": "excited",
          "path": "quackster/quackster-excited.svg",
          "mediaKind": "image",
          "digest": "sha256:d1905664d8f7f4358ec91b9af85c3bfb549a539a7adeb8908731950c0df826cc",
          "exists": true
        },
        {
          "id": "authoring",
          "path": "quackster/quackster-authoring.svg",
          "mediaKind": "image",
          "digest": "sha256:7bb9b3e13f5b3b68a5a170483b824b42634f3688596add96ad42575072ac053e",
          "exists": true
        },
        {
          "id": "tool-boundaries",
          "path": "quackster/quackster-tool-boundaries.svg",
          "mediaKind": "image",
          "digest": "sha256:8a80033f35d681ac59f55c9aa11308035fcb98d13e75097d2a621f9094b25ad2",
          "exists": true
        },
        {
          "id": "reading",
          "path": "quackster/quackster-reading.svg",
          "mediaKind": "image",
          "digest": "sha256:d6a9477c16f5b582ae6d4062da31e026e227c5cf0047e8e5cdb4ad39c409202d",
          "exists": true
        },
        {
          "id": "teaching",
          "path": "quackster/quackster-teaching.svg",
          "mediaKind": "image",
          "digest": "sha256:fdba80a45207a4a7f1685d899c5a02a5555647b6331c4d57214600f53ef9a443",
          "exists": true
        },
        {
          "id": "business",
          "path": "quackster/quackster-business.svg",
          "mediaKind": "image",
          "digest": "sha256:2e00ebdbfd0cdb7ee68768339679907a6ff88e67df3b89393f130ac3de2a4fd7",
          "exists": true
        },
        {
          "id": "workflow-engineering",
          "path": "quackster/quackster-workflow-engineering.svg",
          "mediaKind": "image",
          "digest": "sha256:5ebfa43f0efd206b9473307858050088fe879c08058eccfab117d0995ac542c8",
          "exists": true
        },
        {
          "id": "determined",
          "path": "quackster/quackster-determined.svg",
          "mediaKind": "image",
          "digest": "sha256:7a114d220683f1478413d17f28f594deff1b7fecbd0f02088b43c023750caf04",
          "exists": true
        },
        {
          "id": "teleporting",
          "path": "quackster/quackster-teleporting.svg",
          "mediaKind": "image",
          "digest": "sha256:7b01d4bb0e3a63dadfdf45de3cdd1f5bcf18d837573196999d1ae975c8c2f2b0",
          "exists": true
        },
        {
          "id": "scroll-writing",
          "path": "quackster/quackster-scroll-writing.svg",
          "mediaKind": "image",
          "digest": "sha256:30e847882018ff04ceb692ae8fec83d74062d3a4d3bcde58dd7cb3a8fdb91ec2",
          "exists": true
        },
        {
          "id": "mentoring",
          "path": "quackster/quackster-mentoring.svg",
          "mediaKind": "image",
          "digest": "sha256:77c9bf3a82077e1776fd13ce7fc6798fe1bf313f3ff4ad9e0e6aef2cabd6714e",
          "exists": true
        },
        {
          "id": "triumphant",
          "path": "quackster/quackster-triumphant.svg",
          "mediaKind": "image",
          "digest": "sha256:ecfa172c3ff910b4191bc940ba68f5c177b97d30f3b71587cbd8f16de2766ec2",
          "exists": true
        },
        {
          "id": "smug",
          "path": "quackster/quackster-smug.svg",
          "mediaKind": "image",
          "digest": "sha256:210cc5f0f6edcb658236659d75a2f9d9decbfffd35a082c79ac46e0d4ec15fa5",
          "exists": true
        },
        {
          "id": "automation",
          "path": "quackster/quackster-automation.svg",
          "mediaKind": "image",
          "digest": "sha256:a5438bc287415f0ffde0d8f4e1dcb87b029d0c7d52374f4855fbb30a28c1b0c6",
          "exists": true
        },
        {
          "id": "alchemy",
          "path": "quackster/quackster-alchemy.svg",
          "mediaKind": "image",
          "digest": "sha256:1b041c1eb3505fd00ea32397ee2b80c1da60a6ab5c619d6c950cd264899b223c",
          "exists": true
        },
        {
          "id": "timekeeping",
          "path": "quackster/quackster-timekeeping.svg",
          "mediaKind": "image",
          "digest": "sha256:4676107b35d57a65b033624f2b3b33cf2ee5f835103ffb54a4cc9216331c37a9",
          "exists": true
        },
        {
          "id": "thinking",
          "path": "quackster/quackster-thinking.svg",
          "mediaKind": "image",
          "digest": "sha256:87562503d3907fc3e6404f3763a658ad7ed645481d64b27b0fc9086b6cc5bcb2",
          "exists": true
        },
        {
          "id": "confused",
          "path": "quackster/quackster-confused.svg",
          "mediaKind": "image",
          "digest": "sha256:0b838f843451fff5eb155b0f1f043b501218be2cf9eb0d72139899aa41cf8b3c",
          "exists": true
        },
        {
          "id": "shocked",
          "path": "quackster/quackster-shocked.svg",
          "mediaKind": "image",
          "digest": "sha256:314ba56af1898396e88b40e965cc7a5c2d15ef46d29c573a1f5c520d47794705",
          "exists": true
        },
        {
          "id": "tired",
          "path": "quackster/quackster-tired.svg",
          "mediaKind": "image",
          "digest": "sha256:bd501c76ab1de261b2b52bfbac2b362ae95be14dcbef2811e74e02858817603d",
          "exists": true
        },
        {
          "id": "storm-casting",
          "path": "quackster/quackster-storm-casting.svg",
          "mediaKind": "image",
          "digest": "sha256:75474d8159a07a78317c9f11b7bc1944655a51b9918d8bccd7e48aa9c3fe4fe1",
          "exists": true
        },
        {
          "id": "presenting-ticket",
          "path": "quackster/quackster-presenting-ticket.svg",
          "mediaKind": "image",
          "digest": "sha256:c98f2a52d164291826aa5cf95914a83efe24aa6f5fc1030e94d7fa81299ac62c",
          "exists": true
        },
        {
          "id": "astronomy",
          "path": "quackster/quackster-astronomy.svg",
          "mediaKind": "image",
          "digest": "sha256:5647cd61f94658384092f8b81e2d9e589f90086f28d64180285558c7b0a1bdf3",
          "exists": true
        },
        {
          "id": "research-writing",
          "path": "quackster/quackster-research-writing.svg",
          "mediaKind": "image",
          "digest": "sha256:08b4b6770dd99abca8790295c2d94c8f668dd4c6302cc7145f6d0acc8988a4c8",
          "exists": true
        },
        {
          "id": "investigating",
          "path": "quackster/quackster-investigating.svg",
          "mediaKind": "image",
          "digest": "sha256:5c6eb40bc70b0472e5481761430f7a0d4f989957f50373bc84f9ffea9351c4a5",
          "exists": true
        },
        {
          "id": "default",
          "path": "quackster/quackster-default.svg",
          "mediaKind": "image",
          "digest": "sha256:4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d",
          "exists": true
        },
        {
          "id": "data-orchestration",
          "path": "quackster/quackster-data-orchestration.svg",
          "mediaKind": "image",
          "digest": "sha256:046dfa8decfdf4e57db873189ba538f2e2edf04b6c8c8a77276e39518b9ee102",
          "exists": true
        },
        {
          "id": "mouth-closed",
          "path": "quackster/quackster-mouth-closed.svg",
          "mediaKind": "image",
          "digest": "sha256:f5ff4f5e555a18847de049378eee7f5e96ffd6f2a8ee47407a11971f5aaad3bb",
          "exists": true
        },
        {
          "id": "mouth-mid",
          "path": "quackster/quackster-mouth-mid.svg",
          "mediaKind": "image",
          "digest": "sha256:e03001a93522630689328607ed3467d19d643b33ece76d530f33117d58a2fd6a",
          "exists": true
        },
        {
          "id": "mouth-wide",
          "path": "quackster/quackster-mouth-wide.svg",
          "mediaKind": "image",
          "digest": "sha256:8192643232328a4419e8f0c99051d3623f252115456c7e6dd3fed98821e4f304",
          "exists": true
        }
      ]
    }
  ]
}
~~~~~~~~
<!-- CAST_RECON_END -->

### prepared-requests-v1.json

<!-- CAST_RECON_FILE {"name": "prepared-requests-v1.json", "bytes": 13389, "sha256": "3334e51df64ab1f888b4f6485e04d063ec50c82251577104ac486e7994abfa10"} -->
~~~~~~~~text
{
  "providerCalls": 0,
  "requests": [
    {
      "requestId": "profrod-parts-v1",
      "status": "PREPARED_NOT_DISPATCHED",
      "intent": "EXPERIMENTAL",
      "qualification": "UNKNOWN",
      "endpoint": "https://generativelanguage.googleapis.com/v1beta/interactions",
      "model": "gemini-3.1-flash-image",
      "sourceSvgDigest": "sha256:10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c",
      "inputImage": {
        "path": "profrod-canonical.png",
        "digest": "sha256:319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070",
        "mime_type": "image/png"
      },
      "promptFile": "profrod-parts-prompt-v1.txt",
      "promptDigest": "sha256:12ad33c24f179c1c56064c7a6beda384eb1451c4e67ea36a700a6e252c0e47c6",
      "response_format": {
        "type": "image",
        "mime_type": "image/png",
        "aspect_ratio": "1:1",
        "image_size": "2K"
      },
      "expectedImageSize": [
        2048,
        2048
      ],
      "coordinateConvention": "integer pixels, half-open rectangles",
      "slots": [
        {
          "partId": "head.complete",
          "rect": [
            0,
            0,
            512,
            512
          ],
          "required": true
        },
        {
          "partId": "torso",
          "rect": [
            512,
            0,
            1024,
            512
          ],
          "required": true
        },
        {
          "partId": "upper-arm.picture-left",
          "rect": [
            1024,
            0,
            1536,
            512
          ],
          "required": true
        },
        {
          "partId": "upper-arm.picture-right",
          "rect": [
            1536,
            0,
            2048,
            512
          ],
          "required": true
        },
        {
          "partId": "forearm.picture-left",
          "rect": [
            0,
            512,
            512,
            1024
          ],
          "required": true
        },
        {
          "partId": "forearm.picture-right",
          "rect": [
            512,
            512,
            1024,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-left",
          "rect": [
            1024,
            512,
            1536,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-right",
          "rect": [
            1536,
            512,
            2048,
            1024
          ],
          "required": true
        },
        {
          "partId": "pelvis",
          "rect": [
            0,
            1024,
            512,
            1536
          ],
          "required": true
        },
        {
          "partId": "thigh.picture-left",
          "rect": [
            512,
            1024,
            1024,
            1536
          ],
          "required": true
        },
        {
          "partId": "thigh.picture-right",
          "rect": [
            1024,
            1024,
            1536,
            1536
          ],
          "required": true
        },
        {
          "partId": "shin.picture-left",
          "rect": [
            1536,
            1024,
            2048,
            1536
          ],
          "required": true
        },
        {
          "partId": "shin.picture-right",
          "rect": [
            0,
            1536,
            512,
            2048
          ],
          "required": true
        },
        {
          "partId": "shoe.picture-left",
          "rect": [
            512,
            1536,
            1024,
            2048
          ],
          "required": true
        },
        {
          "partId": "shoe.picture-right",
          "rect": [
            1024,
            1536,
            1536,
            2048
          ],
          "required": true
        },
        {
          "partId": null,
          "rect": [
            1536,
            1536,
            2048,
            2048
          ],
          "required": false
        }
      ],
      "sourceFacing": "reference-view",
      "partSideConvention": "picture-side in canonical reference, not anatomical",
      "authentication": "Existing GEMINI_API_KEY binding at dispatch only; secret absent from request artifact",
      "retryPolicy": "No automatic retry after dispatch ambiguity; new attempt requires a new run id and recorded disposition",
      "provenanceClass": "operator-directed pilot if executed locally; never claim Runtime receipt"
    },
    {
      "requestId": "mator-parts-v1",
      "status": "PREPARED_NOT_DISPATCHED",
      "intent": "EXPERIMENTAL",
      "qualification": "UNKNOWN",
      "endpoint": "https://generativelanguage.googleapis.com/v1beta/interactions",
      "model": "gemini-3.1-flash-image",
      "sourceSvgDigest": "sha256:92b14570a84f4644b7f740799c8487627e4ba5bfd9a741571d28bee4e4489806",
      "inputImage": {
        "path": "mator-canonical.png",
        "digest": "sha256:8e56f30409493e01ceda8fb0ba9314ddac7d8d564e5a534e83eeccd4cb84dcc8",
        "mime_type": "image/png"
      },
      "promptFile": "mator-parts-prompt-v1.txt",
      "promptDigest": "sha256:c77c2556d145d7892bc4fb83da889c4eee4403bfeafb31059d73c7234664f760",
      "response_format": {
        "type": "image",
        "mime_type": "image/png",
        "aspect_ratio": "1:1",
        "image_size": "2K"
      },
      "expectedImageSize": [
        2048,
        2048
      ],
      "coordinateConvention": "integer pixels, half-open rectangles",
      "slots": [
        {
          "partId": "head.complete",
          "rect": [
            0,
            0,
            512,
            512
          ],
          "required": true
        },
        {
          "partId": "torso",
          "rect": [
            512,
            0,
            1024,
            512
          ],
          "required": true
        },
        {
          "partId": "upper-arm.picture-left",
          "rect": [
            1024,
            0,
            1536,
            512
          ],
          "required": true
        },
        {
          "partId": "upper-arm.picture-right",
          "rect": [
            1536,
            0,
            2048,
            512
          ],
          "required": true
        },
        {
          "partId": "forearm.picture-left",
          "rect": [
            0,
            512,
            512,
            1024
          ],
          "required": true
        },
        {
          "partId": "forearm.picture-right",
          "rect": [
            512,
            512,
            1024,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-left",
          "rect": [
            1024,
            512,
            1536,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-right",
          "rect": [
            1536,
            512,
            2048,
            1024
          ],
          "required": true
        },
        {
          "partId": "pelvis",
          "rect": [
            0,
            1024,
            512,
            1536
          ],
          "required": true
        },
        {
          "partId": "thigh.picture-left",
          "rect": [
            512,
            1024,
            1024,
            1536
          ],
          "required": true
        },
        {
          "partId": "thigh.picture-right",
          "rect": [
            1024,
            1024,
            1536,
            1536
          ],
          "required": true
        },
        {
          "partId": "shin.picture-left",
          "rect": [
            1536,
            1024,
            2048,
            1536
          ],
          "required": true
        },
        {
          "partId": "shin.picture-right",
          "rect": [
            0,
            1536,
            512,
            2048
          ],
          "required": true
        },
        {
          "partId": "shoe.picture-left",
          "rect": [
            512,
            1536,
            1024,
            2048
          ],
          "required": true
        },
        {
          "partId": "shoe.picture-right",
          "rect": [
            1024,
            1536,
            1536,
            2048
          ],
          "required": true
        },
        {
          "partId": null,
          "rect": [
            1536,
            1536,
            2048,
            2048
          ],
          "required": false
        }
      ],
      "sourceFacing": "reference-view",
      "partSideConvention": "picture-side in canonical reference, not anatomical",
      "authentication": "Existing GEMINI_API_KEY binding at dispatch only; secret absent from request artifact",
      "retryPolicy": "No automatic retry after dispatch ambiguity; new attempt requires a new run id and recorded disposition",
      "provenanceClass": "operator-directed pilot if executed locally; never claim Runtime receipt"
    },
    {
      "requestId": "quackster-parts-v1",
      "status": "PREPARED_NOT_DISPATCHED",
      "intent": "EXPERIMENTAL",
      "qualification": "UNKNOWN",
      "endpoint": "https://generativelanguage.googleapis.com/v1beta/interactions",
      "model": "gemini-3.1-flash-image",
      "sourceSvgDigest": "sha256:4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d",
      "inputImage": {
        "path": "quackster-canonical.png",
        "digest": "sha256:a6161dbe7caf9ede05962d333b2cbe0dd6bd5d899396e24ec58ffbff7c9fdd25",
        "mime_type": "image/png"
      },
      "promptFile": "quackster-parts-prompt-v1.txt",
      "promptDigest": "sha256:034eb78327e899bcdf99a412473a1dddd4a4ed1d5af5fc7ad8f40550074de635",
      "response_format": {
        "type": "image",
        "mime_type": "image/png",
        "aspect_ratio": "1:1",
        "image_size": "2K"
      },
      "expectedImageSize": [
        2048,
        2048
      ],
      "coordinateConvention": "integer pixels, half-open rectangles",
      "slots": [
        {
          "partId": "head-with-hood",
          "rect": [
            0,
            0,
            512,
            512
          ],
          "required": true
        },
        {
          "partId": "robe-body",
          "rect": [
            512,
            0,
            1024,
            512
          ],
          "required": true
        },
        {
          "partId": "sleeve.picture-left",
          "rect": [
            1024,
            0,
            1536,
            512
          ],
          "required": true
        },
        {
          "partId": "sleeve.picture-right",
          "rect": [
            0,
            512,
            512,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-left",
          "rect": [
            512,
            512,
            1024,
            1024
          ],
          "required": true
        },
        {
          "partId": "hand.picture-right",
          "rect": [
            1024,
            512,
            1536,
            1024
          ],
          "required": true
        },
        {
          "partId": "foot.picture-left",
          "rect": [
            0,
            1024,
            512,
            1536
          ],
          "required": true
        },
        {
          "partId": "foot.picture-right",
          "rect": [
            512,
            1024,
            1024,
            1536
          ],
          "required": true
        },
        {
          "partId": "tail",
          "rect": [
            1024,
            1024,
            1536,
            1536
          ],
          "required": true
        },
        {
          "partId": null,
          "rect": [
            1536,
            1024,
            2048,
            1536
          ],
          "required": false
        },
        {
          "partId": null,
          "rect": [
            0,
            1536,
            512,
            2048
          ],
          "required": false
        },
        {
          "partId": null,
          "rect": [
            512,
            1536,
            1024,
            2048
          ],
          "required": false
        },
        {
          "partId": null,
          "rect": [
            1024,
            1536,
            1536,
            2048
          ],
          "required": false
        },
        {
          "partId": null,
          "rect": [
            1536,
            1536,
            2048,
            2048
          ],
          "required": false
        },
        {
          "partId": "staff",
          "rect": [
            1536,
            0,
            2048,
            1024
          ],
          "required": true
        }
      ],
      "sourceFacing": "reference-view",
      "partSideConvention": "picture-side in canonical reference, not anatomical",
      "authentication": "Existing GEMINI_API_KEY binding at dispatch only; secret absent from request artifact",
      "retryPolicy": "No automatic retry after dispatch ambiguity; new attempt requires a new run id and recorded disposition",
      "provenanceClass": "operator-directed pilot if executed locally; never claim Runtime receipt"
    }
  ]
}
~~~~~~~~
<!-- CAST_RECON_END -->

### profrod-parts-prompt-v1.txt

<!-- CAST_RECON_FILE {"name": "profrod-parts-prompt-v1.txt", "bytes": 3666, "sha256": "12ad33c24f179c1c56064c7a6beda384eb1451c4e67ea36a700a6e252c0e47c6"} -->
~~~~~~~~text
Create a character-specific cutout parts atlas from Image 1, the canonical character reference. The reference decides identity, colors, line style, scale proportions, pose and orientation. This is a technical decomposition, not a redesign.
Output one 2048 by 2048 square image on a perfectly flat #00FF00 green background. Use an invisible 4-column by 4-row grid of 512 by 512 cells. Keep at least 32 pixels of empty green padding around each piece within its assigned rectangle. Do not draw grid lines, guides, labels, arrows, shadows, a floor, a checkerboard or an assembled character.
Use one shared scale for every part: imagine the entire 1024 by 1024 reference canvas uniformly scaled to 640 by 640 pixels, then separate those parts without independently enlarging them. Center each piece within its assigned cell by translation only. Preserve its reference orientation and relative dimensions. No mirroring or reposing. Picture-left and picture-right name the side visible in Image 1, not inferred anatomical handedness.
Each listed piece must be a complete isolated attachment. Remove that attachment from its neighboring base: no extra arm or hand baked into a torso, no shoe baked into a shin. Continue the same painted material for a 24-pixel overlap beneath each joint. Ends are solid closed painted surfaces, not black holes, sockets, open rings or cap discs. Reconstruct the modest areas hidden by neighboring parts in the same design; these are proposed hidden geometry. Keep the original outer black line style but do not add a heavy seam line across hidden joint overlap. Keep the original outer sticker edging only where it belongs to the visible silhouette, never as a new halo around every internal joint.
The head is a complete head with its current face for this body pass; facial decomposition is a separate later pass. Exactly the named pieces; blank cells remain pure green. Do not invent optional accessories or extra body parts.

Identity: ProfRod: curly brown hair, round black glasses, warm skin, red sweater with the exact existing cream word Rod, brown trousers and shoes. Preserve the face, glasses geometry and readable garment lettering. Garment lettering is the sole exception to the no-labels rule. Preserve the sweater word Rod only on the torso. Head includes hair, glasses and face, with a short hidden neck overlap. Pelvis carries the trousers waistband; thighs, shins and shoes are separate. Do not duplicate trousers or footwear across cells.

Fixed inventory and half-open crop rectangles, never printed as labels:
Rectangle [0, 0, 512, 512] in output pixels: head.complete.
Rectangle [512, 0, 1024, 512] in output pixels: torso.
Rectangle [1024, 0, 1536, 512] in output pixels: upper-arm.picture-left.
Rectangle [1536, 0, 2048, 512] in output pixels: upper-arm.picture-right.
Rectangle [0, 512, 512, 1024] in output pixels: forearm.picture-left.
Rectangle [512, 512, 1024, 1024] in output pixels: forearm.picture-right.
Rectangle [1024, 512, 1536, 1024] in output pixels: hand.picture-left.
Rectangle [1536, 512, 2048, 1024] in output pixels: hand.picture-right.
Rectangle [0, 1024, 512, 1536] in output pixels: pelvis.
Rectangle [512, 1024, 1024, 1536] in output pixels: thigh.picture-left.
Rectangle [1024, 1024, 1536, 1536] in output pixels: thigh.picture-right.
Rectangle [1536, 1024, 2048, 1536] in output pixels: shin.picture-left.
Rectangle [0, 1536, 512, 2048] in output pixels: shin.picture-right.
Rectangle [512, 1536, 1024, 2048] in output pixels: shoe.picture-left.
Rectangle [1024, 1536, 1536, 2048] in output pixels: shoe.picture-right.
Rectangle [1536, 1536, 2048, 2048] in output pixels: EMPTY green only.
~~~~~~~~
<!-- CAST_RECON_END -->

### mator-parts-prompt-v1.txt

<!-- CAST_RECON_FILE {"name": "mator-parts-prompt-v1.txt", "bytes": 3792, "sha256": "c77c2556d145d7892bc4fb83da889c4eee4403bfeafb31059d73c7234664f760"} -->
~~~~~~~~text
Create a character-specific cutout parts atlas from Image 1, the canonical character reference. The reference decides identity, colors, line style, scale proportions, pose and orientation. This is a technical decomposition, not a redesign.
Output one 2048 by 2048 square image on a perfectly flat #00FF00 green background. Use an invisible 4-column by 4-row grid of 512 by 512 cells. Keep at least 32 pixels of empty green padding around each piece within its assigned rectangle. Do not draw grid lines, guides, labels, arrows, shadows, a floor, a checkerboard or an assembled character.
Use one shared scale for every part: imagine the entire 1024 by 1024 reference canvas uniformly scaled to 640 by 640 pixels, then separate those parts without independently enlarging them. Center each piece within its assigned cell by translation only. Preserve its reference orientation and relative dimensions. No mirroring or reposing. Picture-left and picture-right name the side visible in Image 1, not inferred anatomical handedness.
Each listed piece must be a complete isolated attachment. Remove that attachment from its neighboring base: no extra arm or hand baked into a torso, no shoe baked into a shin. Continue the same painted material for a 24-pixel overlap beneath each joint. Ends are solid closed painted surfaces, not black holes, sockets, open rings or cap discs. Reconstruct the modest areas hidden by neighboring parts in the same design; these are proposed hidden geometry. Keep the original outer black line style but do not add a heavy seam line across hidden joint overlap. Keep the original outer sticker edging only where it belongs to the visible silhouette, never as a new halo around every internal joint.
The head is a complete head with its current face for this body pass; facial decomposition is a separate later pass. Exactly the named pieces; blank cells remain pure green. Do not invent optional accessories or extra body parts.

Identity: Mator: rounded cream and turquoise robot, orange trim and hoses, circular mechanical joints, yellow eyes, smiling face, atom emblem and asymmetric chest panel. Preserve all visible mechanical asymmetry and the reference perspective. Keep each chest panel and emblem on the torso; do not transfer details between sides. Head includes its face and rim; keep upper-arm, forearm, hand, pelvis, thigh, shin and foot modules distinct. Preserve the mechanical details on the correct side. Infer obscured joint overlap conservatively; do not invent new visible mechanisms. The shoe slot means the corresponding existing robot foot, not human footwear.

Fixed inventory and half-open crop rectangles, never printed as labels:
Rectangle [0, 0, 512, 512] in output pixels: head.complete.
Rectangle [512, 0, 1024, 512] in output pixels: torso.
Rectangle [1024, 0, 1536, 512] in output pixels: upper-arm.picture-left.
Rectangle [1536, 0, 2048, 512] in output pixels: upper-arm.picture-right.
Rectangle [0, 512, 512, 1024] in output pixels: forearm.picture-left.
Rectangle [512, 512, 1024, 1024] in output pixels: forearm.picture-right.
Rectangle [1024, 512, 1536, 1024] in output pixels: hand.picture-left.
Rectangle [1536, 512, 2048, 1024] in output pixels: hand.picture-right.
Rectangle [0, 1024, 512, 1536] in output pixels: pelvis.
Rectangle [512, 1024, 1024, 1536] in output pixels: thigh.picture-left.
Rectangle [1024, 1024, 1536, 1536] in output pixels: thigh.picture-right.
Rectangle [1536, 1024, 2048, 1536] in output pixels: shin.picture-left.
Rectangle [0, 1536, 512, 2048] in output pixels: shin.picture-right.
Rectangle [512, 1536, 1024, 2048] in output pixels: shoe.picture-left.
Rectangle [1024, 1536, 1536, 2048] in output pixels: shoe.picture-right.
Rectangle [1536, 1536, 2048, 2048] in output pixels: EMPTY green only.
~~~~~~~~
<!-- CAST_RECON_END -->

### quackster-parts-prompt-v1.txt

<!-- CAST_RECON_FILE {"name": "quackster-parts-prompt-v1.txt", "bytes": 3864, "sha256": "034eb78327e899bcdf99a412473a1dddd4a4ed1d5af5fc7ad8f40550074de635"} -->
~~~~~~~~text
Create a character-specific cutout parts atlas from Image 1, the canonical character reference. The reference decides identity, colors, line style, scale proportions, pose and orientation. This is a technical decomposition, not a redesign.
Output one 2048 by 2048 square image on a perfectly flat #00FF00 green background. Use an invisible 4-column by 4-row grid of 512 by 512 cells. Keep at least 32 pixels of empty green padding around each piece within its assigned rectangle. Do not draw grid lines, guides, labels, arrows, shadows, a floor, a checkerboard or an assembled character.
Use one shared scale for every part: imagine the entire 1024 by 1024 reference canvas uniformly scaled to 640 by 640 pixels, then separate those parts without independently enlarging them. Center each piece within its assigned cell by translation only. Preserve its reference orientation and relative dimensions. No mirroring or reposing. Picture-left and picture-right name the side visible in Image 1, not inferred anatomical handedness.
Each listed piece must be a complete isolated attachment. Remove that attachment from its neighboring base: no extra arm or hand baked into a torso, no shoe baked into a shin. Continue the same painted material for a 24-pixel overlap beneath each joint. Ends are solid closed painted surfaces, not black holes, sockets, open rings or cap discs. Reconstruct the modest areas hidden by neighboring parts in the same design; these are proposed hidden geometry. Keep the original outer black line style but do not add a heavy seam line across hidden joint overlap. Keep the original outer sticker edging only where it belongs to the visible silhouette, never as a new halo around every internal joint.
The head is a complete head with its current face for this body pass; facial decomposition is a separate later pass. Exactly the named pieces; blank cells remain pure green. Do not invent optional accessories or extra body parts.

Identity: Quackster: white duck mage with yellow beak and feet, blue-gray hooded robe, gold fastener, golden staff held on picture-left, raised open hand on picture-right, and visible white tail. Preserve the drawn cartoon hands as shown; do not replace them with generic bird wings. Keep the staff, robe hardware and tail asymmetry faithful to the reference. The head-with-hood contains face, beak and the complete hood, without robe torso. The robe-body contains the chest fastener and full robe body with no arms, hands, head, feet, staff or tail baked in. The staff is a single complete piece with no gripping hand, in the tall merged upper-right rectangle. The gripping hand is a separate closed shape. Feet include enough hidden attachment material to tuck under the robe. No invented human thighs beneath this costume.

Fixed inventory and half-open crop rectangles, never printed as labels:
Rectangle [0, 0, 512, 512] in output pixels: head-with-hood.
Rectangle [512, 0, 1024, 512] in output pixels: robe-body.
Rectangle [1024, 0, 1536, 512] in output pixels: sleeve.picture-left.
Rectangle [0, 512, 512, 1024] in output pixels: sleeve.picture-right.
Rectangle [512, 512, 1024, 1024] in output pixels: hand.picture-left.
Rectangle [1024, 512, 1536, 1024] in output pixels: hand.picture-right.
Rectangle [0, 1024, 512, 1536] in output pixels: foot.picture-left.
Rectangle [512, 1024, 1024, 1536] in output pixels: foot.picture-right.
Rectangle [1024, 1024, 1536, 1536] in output pixels: tail.
Rectangle [1536, 1024, 2048, 1536] in output pixels: EMPTY green only.
Rectangle [0, 1536, 512, 2048] in output pixels: EMPTY green only.
Rectangle [512, 1536, 1024, 2048] in output pixels: EMPTY green only.
Rectangle [1024, 1536, 1536, 2048] in output pixels: EMPTY green only.
Rectangle [1536, 1536, 2048, 2048] in output pixels: EMPTY green only.
Rectangle [1536, 0, 2048, 1024] in output pixels: staff.
~~~~~~~~
<!-- CAST_RECON_END -->

### recon-cast-inputs-v1.ts

<!-- CAST_RECON_FILE {"name": "recon-cast-inputs-v1.ts", "bytes": 4115, "sha256": "8175f5b16ff879dbac8d7e0771f1476870725b749e2360373bc0358ae210b7f4"} -->
~~~~~~~~text
import { createHash } from 'node:crypto';
import { mkdir, readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { createRequire } from 'node:module';
import { CHARACTER_ASSET_METADATA } from '../../packages/assets/src/characters/CharacterMetadata.ts';

const repo = process.cwd();
const require = createRequire(path.join(repo, 'packages/cast-art-pipeline/package.json'));
const sharp = require('sharp');
const out = '/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/cast-commissioning-v1';
const digest = (b: Buffer) => 'sha256:' + createHash('sha256').update(b).digest('hex');
await mkdir(out, { recursive: false });
const records = [];
const panels = [];
for (const id of ['profrod', 'mator', 'quackster']) {
  const metadata = CHARACTER_ASSET_METADATA[id];
  const canonical = metadata.variants.find(v => v.id === 'default')!;
  const sourcePath = 'packages/assets/src/assets/' + canonical.thumbnailPath;
  const svg = await readFile(path.join(repo, sourcePath));
  if (/<image\b|<foreignObject\b|(?:href|xlink:href)\s*=\s*["'](?:https?:|data:)/i.test(svg.toString())) throw new Error('Unsupported external/raster source ' + id);
  const sourceMeta = await sharp(svg).metadata();
  const png = await sharp(svg).resize(1024, 1024, { fit: 'contain', background: { r: 0, g: 0, b: 0, alpha: 0 } }).png().toBuffer();
  await writeFile(path.join(out, id + '-canonical.png'), png, { flag: 'wx' });
  const { data, info } = await sharp(png).ensureAlpha().raw().toBuffer({ resolveWithObject: true });
  let left = info.width, top = info.height, right = 0, bottom = 0, transparent = 0, opaque = 0;
  for (let y = 0; y < info.height; y++) for (let x = 0; x < info.width; x++) {
    const a = data[(y * info.width + x) * 4 + 3];
    if (!a) transparent++; else { left = Math.min(left, x); top = Math.min(top, y); right = Math.max(right, x + 1); bottom = Math.max(bottom, y + 1); if (a === 255) opaque++; }
  }
  const variants = [];
  for (const v of metadata.variants) {
    const file = v.thumbnailPath && path.join(repo, 'packages/assets/src/assets', v.thumbnailPath);
    try { const bytes = file && await readFile(file); variants.push({ id: v.id, path: v.thumbnailPath, mediaKind: v.mediaKind, digest: bytes ? digest(bytes) : null, exists: !!bytes }); }
    catch (error: any) { if (error.code !== 'ENOENT') throw error; variants.push({ id: v.id, path: v.thumbnailPath, exists: false }); }
  }
  records.push({ id, sourcePath, sourceDigest: digest(svg), sourceSize: [sourceMeta.width, sourceMeta.height], sourceBytes: svg.length, png: id + '-canonical.png', pngDigest: digest(png), pngBytes: png.length, pngSize: [info.width, info.height], alphaBoundsHalfOpen: [left, top, right, bottom], transparentPixels: transparent, opaquePixels: opaque, variants });
  const panel = await sharp(png).resize(640, 640).flatten({ background: '#d8d5ce' }).png().toBuffer();
  panels.push({ input: panel, left: (records.length - 1) * 640, top: 64 });
}
const label = Buffer.from('<svg width="1920" height="64" xmlns="http://www.w3.org/2000/svg"><rect width="1920" height="64" fill="#201d2a"/><g fill="white" font-size="28" font-family="sans-serif"><text x="20" y="42">ProfRod canonical</text><text x="660" y="42">Mator canonical</text><text x="1300" y="42">Quackster canonical</text></g></svg>');
await sharp({ create: { width: 1920, height: 704, channels: 4, background: '#d8d5ce' } }).composite([{ input: label, left: 0, top: 0 }, ...panels]).png().toFile(path.join(out, 'canonical-cast-contact.png'));
const manifest = { schemaVersion: 'ducktyper-cast-commissioning-recon/1', qualification: 'UNKNOWN', providerCalls: 0, rendererVersions: sharp.versions, normalization: 'Full canonical SVG canvas to 1024 square with contain and transparent padding; no foreground trim, no recoloring', records };
await writeFile(path.join(out, 'inputs-manifest.json'), JSON.stringify(manifest, null, 2) + '\n', { flag: 'wx' });
console.log(JSON.stringify({ out, characters: records.map(({variants, ...r}) => ({...r, variantCount: variants.length, missingVariants: variants.filter(v => !v.exists)})) }, null, 2));
~~~~~~~~
<!-- CAST_RECON_END -->

### prepare-cast-prompts-v1.py

<!-- CAST_RECON_FILE {"name": "prepare-cast-prompts-v1.py", "bytes": 7830, "sha256": "fa8171c7723e14daab5d2294c015408401cc5e1662665c289eb486ea20c1306a"} -->
~~~~~~~~text
import hashlib
import json
from pathlib import Path

root = Path('/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/cast-commissioning-v1')
inputs = json.loads((root / 'inputs-manifest.json').read_text())
identities = {
    'profrod': 'ProfRod: curly brown hair, round black glasses, warm skin, red sweater with the exact existing cream word Rod, brown trousers and shoes. Preserve the face, glasses geometry and readable garment lettering. Garment lettering is the sole exception to the no-labels rule.',
    'mator': 'Mator: rounded cream and turquoise robot, orange trim and hoses, circular mechanical joints, yellow eyes, smiling face, atom emblem and asymmetric chest panel. Preserve all visible mechanical asymmetry and the reference perspective. Keep each chest panel and emblem on the torso; do not transfer details between sides.',
    'quackster': 'Quackster: white duck mage with yellow beak and feet, blue-gray hooded robe, gold fastener, golden staff held on picture-left, raised open hand on picture-right, and visible white tail. Preserve the drawn cartoon hands as shown; do not replace them with generic bird wings. Keep the staff, robe hardware and tail asymmetry faithful to the reference.',
}
humanoid = [
    'head.complete', 'torso', 'upper-arm.picture-left', 'upper-arm.picture-right',
    'forearm.picture-left', 'forearm.picture-right', 'hand.picture-left', 'hand.picture-right',
    'pelvis', 'thigh.picture-left', 'thigh.picture-right', 'shin.picture-left',
    'shin.picture-right', 'shoe.picture-left', 'shoe.picture-right', None,
]
duck = ['head-with-hood', 'robe-body', 'sleeve.picture-left', None,
        'sleeve.picture-right', 'hand.picture-left', 'hand.picture-right', None,
        'foot.picture-left', 'foot.picture-right', 'tail', None,
        None, None, None, None]
shared = '''Create a character-specific cutout parts atlas from Image 1, the canonical character reference. The reference decides identity, colors, line style, scale proportions, pose and orientation. This is a technical decomposition, not a redesign.
Output one 2048 by 2048 square image on a perfectly flat #00FF00 green background. Use an invisible 4-column by 4-row grid of 512 by 512 cells. Keep at least 32 pixels of empty green padding around each piece within its assigned rectangle. Do not draw grid lines, guides, labels, arrows, shadows, a floor, a checkerboard or an assembled character.
Use one shared scale for every part: imagine the entire 1024 by 1024 reference canvas uniformly scaled to 640 by 640 pixels, then separate those parts without independently enlarging them. Center each piece within its assigned cell by translation only. Preserve its reference orientation and relative dimensions. No mirroring or reposing. Picture-left and picture-right name the side visible in Image 1, not inferred anatomical handedness.
Each listed piece must be a complete isolated attachment. Remove that attachment from its neighboring base: no extra arm or hand baked into a torso, no shoe baked into a shin. Continue the same painted material for a 24-pixel overlap beneath each joint. Ends are solid closed painted surfaces, not black holes, sockets, open rings or cap discs. Reconstruct the modest areas hidden by neighboring parts in the same design; these are proposed hidden geometry. Keep the original outer black line style but do not add a heavy seam line across hidden joint overlap. Keep the original outer sticker edging only where it belongs to the visible silhouette, never as a new halo around every internal joint.
The head is a complete head with its current face for this body pass; facial decomposition is a separate later pass. Exactly the named pieces; blank cells remain pure green. Do not invent optional accessories or extra body parts.
'''
requests = []
for record in inputs['records']:
    character = record['id']
    slots = []
    for index, part in enumerate(duck if character == 'quackster' else humanoid):
        x, y = (index % 4) * 512, (index // 4) * 512
        if character == 'quackster' and index in (3, 7):
            continue
        slots.append({'partId': part, 'rect': [x, y, x+512, y+512], 'required': part is not None})
    if character == 'quackster':
        slots.append({'partId': 'staff', 'rect': [1536, 0, 2048, 1024], 'required': True})
    rows = []
    for s in slots:
        rows.append(f"Rectangle {s['rect']} in output pixels: {s['partId'] or 'EMPTY green only'}.")
    special = (' The head-with-hood contains face, beak and the complete hood, without robe torso. The robe-body contains the chest fastener and full robe body with no arms, hands, head, feet, staff or tail baked in. The staff is a single complete piece with no gripping hand, in the tall merged upper-right rectangle. The gripping hand is a separate closed shape. Feet include enough hidden attachment material to tuck under the robe. No invented human thighs beneath this costume.' if character == 'quackster' else
               ' Preserve the sweater word Rod only on the torso. Head includes hair, glasses and face, with a short hidden neck overlap. Pelvis carries the trousers waistband; thighs, shins and shoes are separate. Do not duplicate trousers or footwear across cells.' if character == 'profrod' else
               ' Head includes its face and rim; keep upper-arm, forearm, hand, pelvis, thigh, shin and foot modules distinct. Preserve the mechanical details on the correct side. Infer obscured joint overlap conservatively; do not invent new visible mechanisms. The shoe slot means the corresponding existing robot foot, not human footwear.')
    prompt = shared + '\nIdentity: ' + identities[character] + special + '\n\nFixed inventory and half-open crop rectangles, never printed as labels:\n' + '\n'.join(rows) + '\n'
    prompt_name = character + '-parts-prompt-v1.txt'
    (root / prompt_name).write_text(prompt)
    requests.append({
        'requestId': character + '-parts-v1', 'status': 'PREPARED_NOT_DISPATCHED',
        'intent': 'EXPERIMENTAL', 'qualification': 'UNKNOWN',
        'endpoint': 'https://generativelanguage.googleapis.com/v1beta/interactions',
        'model': 'gemini-3.1-flash-image',
        'sourceSvgDigest': record['sourceDigest'],
        'inputImage': {'path': record['png'], 'digest': record['pngDigest'], 'mime_type': 'image/png'},
        'promptFile': prompt_name, 'promptDigest': 'sha256:' + hashlib.sha256(prompt.encode()).hexdigest(),
        'response_format': {'type': 'image', 'mime_type': 'image/png', 'aspect_ratio': '1:1', 'image_size': '2K'},
        'expectedImageSize': [2048, 2048], 'coordinateConvention': 'integer pixels, half-open rectangles',
        'slots': slots, 'sourceFacing': 'reference-view', 'partSideConvention': 'picture-side in canonical reference, not anatomical',
        'authentication': 'Existing GEMINI_API_KEY binding at dispatch only; secret absent from request artifact',
        'retryPolicy': 'No automatic retry after dispatch ambiguity; new attempt requires a new run id and recorded disposition',
        'provenanceClass': 'operator-directed pilot if executed locally; never claim Runtime receipt',
    })
    occupied = [0] * 16
    for s in slots:
        l, t, r, b = s['rect']
        assert 0 <= l < r <= 2048 and 0 <= t < b <= 2048
        for y in range(t//512, b//512):
            for x in range(l//512, r//512): occupied[y*4+x] += 1
    assert occupied == [1]*16
    ids = [s['partId'] for s in slots if s['required']]
    assert len(ids) == len(set(ids))
with (root / 'prepared-requests-v1.json').open('x') as f:
    json.dump({'providerCalls': 0, 'requests': requests}, f, indent=2)
    f.write('\n')
print(json.dumps({'requestsPrepared': len(requests), 'partsByCharacter': {r['requestId']: sum(s['required'] for s in r['slots']) for r in requests}, 'providerCalls': 0}))
~~~~~~~~
<!-- CAST_RECON_END -->
