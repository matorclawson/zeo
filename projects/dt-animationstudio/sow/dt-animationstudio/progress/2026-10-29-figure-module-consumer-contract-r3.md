# Figure module proposed consumer contract r3

Created2026-10-29. Design supplement to b6710c03 r2; proposed interface, NOT installed implementation or F1–F6 closure.

sow: dt-animationstudio-SOW-01

This incorporates Design findings FIG-MODULE-CONTRACT-1, FIG-MODULE-READER-1 and FIG-MODULE-EXPORT-1 from ans_c8111629af986d54. It supplements the r2 proposal's B1/D1–D4 and concrete @sa/figures0.1.0/packages/figures private source boundary. It does not delay approved content renders. Architect and ProfRod/Design signoff on this consumer boundary precedes extraction implementation.

## Versioned private and public contracts

Propose schemaVersion1, strict unknown-field rejection, with shared JSON-schema/TypeScript definitions under packages/figures/src/contracts.ts; no new schema dependency. Hash fields are lowercase full64hex. Keys and surface IDs are finite validated identifiers, dimensions/widths finite positive integers, arrays nonempty/unique/sorted where relevant. Required values cannot be null or silently defaulted. Brand resolution precedes reading its assets. No absolute path is accepted from a public DTO.

| Contract | Required fields and constraints |
|---|---|
| PrivateFigureRequestV1 | schemaVersion1; operationId; mode layout or capture; brandId; brandProfileSha256; subjectId; subjectVersion; key; sourceSha256; rendererSha256; engineVersion; engineSha256; toolchainManifestSha256; assetManifestSha256; nativeWidth; nativeHeight; minDisplayWidth; minEffectiveTextPx; surface; outputCustodyId. Capture additionally requires exact layoutReceiptSha256. Source and custody IDs resolve through owned private registries, not arbitrary public filesystem input. |
| PrivateLayoutReceiptV1 | schemaVersion1; operationId; inputSha256; requestSha256; all resolved source/brand/renderer/engine/toolchain/asset digests; key; subjectId; exact count/phase; native dimensions; finishedSvgSha256; fontsReady true; metricsSha256; composedTransform/ink/overlap results; problems empty; minDisplayWidth; minEffectiveTextPx; private true. Receipt is valid only for that exact input and complete subject, not another member of a batch. |
| PrivateFigureRefusalV1 | schemaVersion1; operationId; status refused; finite code UNKNOWN_BRAND, UNKNOWN_SUBJECT, INVALID_INPUT, ASSET_ACCESS, ASSET_HASH, ASSET_LICENCE, NETWORK_DENIED, FONT_NOT_READY, SUBJECT_NOT_READY, LAYOUT, EMBED_TOO_NARROW, RECEIPT_MISMATCH or UNKNOWN_OUTCOME; phase; key; privateEvidenceId. No public source path or raw stacktrace. |
| PublicFigureMediaV1 | schemaVersion1; assetId; contentVersion; key; ownerProperty; publicationDate; publicationState draft or published; title; alt; caption; nativeWidth; nativeHeight; mime; variants of width,height,mime,relativePublicPath,sha256,bytes; fullSizeVariant; alpha; publicContentSha256. No private receipt, operation ID, source/recipe/engine path, hostname, process, model reasoning or candidate diagnostic text. |

The final public owner/date/draft fields are an access contract, not a producer's ability to publish itself. ProfRod controls final content approval/publication state. Proposed DTO example below uses placeholders, is not a real uploaded asset, and cannot pass digest validation as written:

```json
{"schemaVersion":1,"assetId":"thought-reading-a","contentVersion":1,"key":"thought-reading-a","ownerProperty":"profrod.ai","publicationDate":"2026-10-29","publicationState":"draft","title":"Reading and checking","alt":"Approved descriptive text","caption":"Approved caption","nativeWidth":1600,"nativeHeight":1200,"mime":"image/webp","variants":[{"width":320,"height":240,"mime":"image/webp","relativePublicPath":"figures/thought-reading-a-320.webp","sha256":"REPLACE_WITH_ACTUAL_64_HEX","bytes":1}],"fullSizeVariant":320,"alpha":false,"publicContentSha256":"REPLACE_WITH_ACTUAL_64_HEX"}
```

Identity mapping is explicit and versioned: existing stem/key maps to assetId/key; existing subject version and source-content identity map privately to the request and publicly to contentVersion/publicContentSha256; width variants map to existing320/640/960/1520 responsive paths without renaming accepted URLs; width ordering and declared native aspect generate srcset/sizes; approved alt/caption/owner/London publication date/draft identity stay intact. The full-size link resolves the actual declared variant, never an inferred private path. Alpha/MIME and public cache metadata remain explicit. Mapping failures refuse migration, not fallback to old producing code in the site.

Before EACH responsive/full-size/media access, the site validates publication date in its established London rule, nondraft status, public owner and exact requested variant. Invalid/missing records return the existing no-store404 behavior. Public delivery retains approved brand mark/destination such as profrod.ai; the prohibition concerns INTERNAL hostnames and evidence/recipe paths, not the required public identity. Public media validation must recognize that finite approved destination/mark allowlist and reject internal hosts without stripping visible branding.

## Chosen reader and author split

The proposed site boundary is a pure FigurePresentation component consuming PublicFigureMediaV1 and reader state. It retains existing RasterFigure identity/version mapping, changed-state presentation, accessible alt/aria-busy/error, keyboard/focus, responsive/full-size behavior, resize/print and cleanup. It may display a previously completed final rendition while a new approved rendition is pending; a changed input invalidates that rendition's current-match status. No inline source-to-SVG/raster, browser/Sharp encoder, font production loader or private brand import ships in its distributed graph.

Private authoring remains a separate private production caller with FigureAuthoringContext/Board/ChalkDefs/RasterFigure capture logic, explicit versioned input and final-media result. It emits pending/complete/refused state with an immutable asset/version identity; the reader consumes only that state and final public media. This is a code/data boundary proposal, not creation of a new public renderer service, endpoint or remote fallback. LiveBoard's reader interaction model remains in the site, while author/capture work remains private. Existing100ms timer/objectURL cleanup, delayed result rejection and unmount cancellation must survive the split; use final asset URLs where possible, revoke any reader-created temporary object URLs on replacement/unmount.

A concrete migration acceptance must exercise unchanged state, changed input before/after completed output, asynchronous ready/error, stale result, keyboard/focus, full-size selection, resize, print, unmount and no-JS final content at320/desktop. Inspect the actual distributed dependency graph to prove no private producer/browser/encoder leak. Removing interaction to get a static screenshot is not an accepted split. ProfRod and Design own independent receiving of these behaviors, and F3 stays open until every real caller is mapped/exercised.

## Export and treatment boundaries remain binding

B1 full ProfRod chalkboard/paper treatment is brand-owned and unavailable to other brands; generic primitives have no ProfRod default. D1 fresh current broad parity, D2 blocked browser network, D3 positive public-media/chunk/decoded-data-URI allowlist and D4 licences remain required. Public DTO schema does not authorize publication, prove asset licences or certify actual output sanitation by itself. Exact schemas, real fixtures, caller migrations and output/reader behavior tests are future implementation evidence, not passed checks here.
