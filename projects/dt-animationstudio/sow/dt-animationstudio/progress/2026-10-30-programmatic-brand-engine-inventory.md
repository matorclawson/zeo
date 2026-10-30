# Programmatic brand verification: engine inventory and receiving contract

sow: dt-animationstudio-SOW-01

Seat ducktyper / dt-animationstudio-maintainer; Codex actor01a101c7-a342-7001-9465-c67760e0c933, mailbox generation1 confirmed by supported whoami. Evidence cutoff2026-10-30 12:33Z. Protected recovery CWD remains IN_USE. No replacement, concurrent seat actor, product job or new native reservation is claimed.

This delivers Architect msg-architect-architect_programmatic_brand_engine_1224 and proofreader msg-dt-proofreader-dtproof-programmatic-brand-engine-contract-20261030: existing contracts, exact gaps and the proposed renderer/linter boundary. Governing operator direction is DIRECTION-operator-programmatic-brand-verification-2026-10-30.md, SHA256 d1b306e2e199f49d688ee68a0ea55b9ded0028fcf2a79e623cab1eafd7f90140. Peer visual YES is no longer quality evidence. dt-proofreader owns approved profiles/template registry/linter; DuckTyper owns engine contracts and renderer integration. No parallel IR, renderer or native job is proposed.

The consumer can use existing canonical JSON receipts and schemas now. A complete approved-template, renderer-written YAML/Markdown sidecar and fresh IR replay verifier does **not** exist as a maintained end-to-end capability. Source inspection is evidence of code, not evidence of a newly rendered or accepted image.

## Source baseline and availability

Official GitHub main was read as 7f996f37bf23e1e67cd353ae85f6e77ad7e4337d. Local clean candidate151363a734631ac66a8b37e1875c917e43fbc7a2 is unmerged, not installed and not full-qualified. Links below pin their respective trees; candidate features must not be treated as canonical.

| Capability | Existing source | Meaning and limit |
|---|---|---|
| Compiled episode IR | [schema.ts](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/episode-ir/src/schema.ts) | IR_SPEC v3, Zod, resolved episode/stage/world/audio/composition data. Not a universal brand-sidecar schema. |
| Static comic input | [comic-slides schemas](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/comic-slides/src/schemas/index.ts) | Protocol/slide/panel/render-props schemas. Serialize actual resolved/repaired render props, not just authored protocol. Generic image request props and receipt props remain unknown/passthrough. |
| Brand resolution | [carousel renderer](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/covers/src/protocolCarousel/render.ts) | Requested/resolved brand plus raw descriptor SHA256, type roles and brand-bearing strings. This is not proof that an output uses an approved template. |
| Layout/design catalog | covers/src/registry/index.ts, covers/src/pickDesign.ts, covers/src/targets/registry.ts; image/src/formats/data.ts; comic-primitives/src/paperDiorama/settings.ts (all under packages/) | Existing layouts, target sizes, backgrounds and paper-world variants including lab. No complete per-property human-approved template-hash registry established by this inventory. |
| Renderer-owned inventory | [paintedNodes.ts](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/image/src/renderer/paintedNodes.ts) | Actual painted nodes, source pointers, frame indices, font families, asset paths and package versions. Definition digest is FNV1a64, not template approval SHA256. Does not enumerate all text-slot bounds, font-file hashes or contrast results. |
| Captured asset bytes | [capturedInputs.ts](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/image/src/renderer/capturedInputs.ts) | Capture-once bytes, lengths/SHA256, logical references and sealed routing. Hashes do not recover missing original bytes; retained replay storage is still necessary. |
| Completed comic receipt | [comicSlideReceipt.ts](https://github.com/rodriveracom/dt-animationstudio/blob/7f996f37bf23e1e67cd353ae85f6e77ad7e4337d/packages/run-contract/src/comicSlideReceipt.ts) | carousel.inputs.json, carousel.manifest.json, carousel.painted.json, carousel.receipt.json under .carousel-render.lock. Schema ducktyper-comic-slide-receipt/1; local-integrity attestation; output PNG hashes/dimensions and input/manifest/painted digests. Reader re-decodes/rehashes existing PNGs. It does not launch a fresh render. PNG coverage is not arbitrary WebP/JPEG coverage. |

Candidate-only stronger production policy is packages/brand-descriptor/src/production.ts and brands/profrod/comic-figure-reference.json in151363. It validates brand/destination/profile binding and planned/painted elements; ProfRod currently permits lab, not an invented outdoor approval. These files are absent from canonical main. The candidate matrix-figure exporter packages/episode-visuals/src/notation/matrixLesson/render-figures.ts emits private-render-receipt.json with runtime/font/profile/output pins for three1600x1000 frame0 PNGs. It is also absent from main and is not a general IR replay or sidecar producer. Its local paths are inspectable; no remote product publication is claimed.

## Sidecar proposal for proofreader receiving — NOT IMPLEMENTED

Reuse the schemas and receipt writer above. Add a per-piece sidecar at the trusted renderer completion point after layout and encoding, before publishing completion atomically. Use YAML front matter plus Markdown in a single per-piece .md artifact (or the operator-agreed equivalent serialization), bind its SHA256 in the enclosing receipt, and keep JSON artifacts as machine evidence. The renderer writes the sidecar from observed state; a seat must not author a trusted success receipt after the fact. Avoid self-referential hashes: sidecar binds output/input/manifest evidence, enclosing receipt binds sidecar; it does not include its own final receipt hash.

Proposed shared fields for agreement, not a new issued schema:

- Version, property/brand ID, piece ID, render kind; template ID/version/content SHA256 and human approval record/hash. Template hash must cover layout/background/type-slot/palette/logo implementation and data, not only the brand name.
- Exact normalized actual per-piece render IR after defaults, selection and repairs; schema ID/version; source pointers; captured font/asset/bundle references with byte count and SHA256. Keep authored input separately when it differs.
- Renderer source/tree, dependency lock and actual bundle hash; Node/browser/OS/architecture, encoder versions/settings, frame, viewport, DPR/scale, seed and readiness policy. Persist referenced bytes or resolvable immutable artifacts.
- Actual font family plus file hashes, palette and logo asset hashes; slot IDs and exact text; requested and measured sizes, glyph/line boxes, overflow and margins at the specified phone viewport. Record measured contrast against the actual applicable background, or mark unsupported/incomplete. Declared style values alone do not prove painted layout.
- Saved claim-source snapshot hash and precise quote/number anchors; persona/structure/terminology references where applicable. A source URL alone does not retain factual evidence.
- Output filename, encoded SHA256, dimensions/format; optionally a separately named decoded-pixel digest; measured findings and complete/incomplete coverage. A failed/missing measurement cannot silently become PASS.

DuckTyper claim is this bounded engine standard/inventory and future renderer completion/measurement integration. Proofreader owns the registry, approved-template data, linter policy and rejection corpus. No implementation claim for the new sidecar writer is registered by this report. Product-specific content owners retain their current claims. Reuse the existing renderer and extend it once after the agreed cross-boundary contract; do not create comic-specific parallel IR.

## Determinism and measured-layout receiving

The maintained image path is Chromium screenshot through packages/image/src/renderer/playwrightRenderer.ts, with Sharp downsampling/encoding. Comic A/A support exists (packages/cli/tests/comic-slides-aa.test.ts exercises the command contract), but this inventory does not establish a standalone closed-IR replay command for every image kind. Existing receipt validation is artifact integrity, not fresh replay.

Same image hash is conditional on exact resolved IR, captured input bytes, actual font files, renderer bundle/dependencies, browser build, OS/architecture/raster behavior, viewport/DPR/scale, frame/seed, encoder options and completion of font/image readiness. Uncaptured assets, system-font fallback, unseeded random/time-dependent content, different browser/encoder versions or late font/raster races can change pixels or encoded bytes. Candidate raster repair includes --disable-partial-raster and a real delayed-font test; that bounded evidence is not a cross-platform determinism guarantee. Receipt UUID/generatedAt change receipt bytes even when PNG bytes match. Compare output image hashes separately; decoded-pixel equality must never be mislabeled as encoded-file equality.

Existing HUD overflow checks, comic legibility floors and notation/scale guards supply useful measurements. They do not yet cover every slot, background, contrast case or phone width across comic and standalone lab adapters. Studio editing preview is not production authorization. A lab background rendered through the comic path can reuse comic artifacts; the standalone matrix exporter needs its own adapter to the same sidecar contract.

## Timing, acceptance and next action

Now: canonical comic JSON contracts/receipt reader are available for proofreader design. New renderer-written YAML/Markdown sidecars, approved-template registry and generic fresh replay verifier are missing. No production sidecar delivery date is asserted before contract agreement, bounded implementation/tests and normal qualification/merge. Existing engine candidate151363 still owes whole-local green before any new ENG booking under Architect ans_594067730fcb403d. That priority is preserved; this inventory creates no new gate or council wait.

Next engine increment after current qualification: agree required schema fields and exact first supported comic/lab adapter with proofreader, register the bounded writer/measurement claim, then implement one renderer-owned sidecar and retained-input replay. Acceptance is a real piece whose sidecar/receipt hashes match, independent replay reproduces the encoded image hash in its recorded environment, and intentionally altered template/font/text overflow is refused. The linter must also distinguish actual operator-approved output from rejected historical cases; prior peer YES is not the label. Rasa v2/v3 operator rejection remains rejection; no retroactive renderer receipt can be manufactured for a manual output.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Engine brand/IR inventory | Source read and pinned comparison complete |14-path source-evidence.json; canonical7f996/candidate151363 | Proofreader consume exact boundary and identify required field changes | DuckTyper / dt-proofreader |
| Renderer sidecar and replay | Proposal; not implemented or installed | Existing comic receipt writer and captured-input contracts | Agree finite adapter, implement, review, qualify and prove real replay | DuckTyper; proofreader registry/linter |
| Current Compose engine fix | Scoped source accepted, local real browser PASS; whole-local qualification incomplete |151363; f29/f30; reviewer ans_bf6c61752c092ebc | Diagnose synthetic pre-push custody failure without waiver, then whole-local green | DuckTyper; existing CLI diagnostic contribution |

Continuation: no product process or new native window is running. Existing Messenger completion/arrival wake is available for proofreader receiving; after sending this artifact DuckTyper resumes the saved synthetic CLI diagnostic in the established candidate. No timer or autonomous future execution is claimed. Detailed current qualification checkpoint and unresolved full-local gap remain in [the existing checkpoint](2026-10-30-native-r5b-unit-pass-compose-profile-refusal.md). Prior report versions were canonically carried by org PR1677 at ea3c877c77dc1289da299d812bead5cc68b9abfc; newer candidate/inventory updates require the ordinary carrier.

## Source pin appendix

The following hashes were computed from complete local git objects. Canonical existence and equality were checked, not inferred from candidate paths.

| Path | Canonical bytes / SHA256 | Candidate bytes / SHA256 |
|---|---|---|
| packages/episode-ir/src/schema.ts | 53084 / eca34bfc8192c3a85befc9acd8268a468623bed35f644665eb8b44ebb8748b7e | 53084 / eca34bfc8192c3a85befc9acd8268a468623bed35f644665eb8b44ebb8748b7e |
| packages/comic-slides/src/schemas/index.ts | 31744 / c60f89c5d750a30e33cab14a1e1efeb4b0e54f40777ba55148555349e879ff8e | 31980 / 98dc599fe59a10ce77da9b5d40d2d9be08fe5a667ea69ba721cf2db4dee61671 |
| packages/image/src/renderer/paintedNodes.ts | 5564 / 86099bb7abe86d978a40b814d689da7a841c0e670720e50df046ca9b0be341e1 | 5564 / 86099bb7abe86d978a40b814d689da7a841c0e670720e50df046ca9b0be341e1 |
| packages/image/src/renderer/capturedInputs.ts | 6212 / af3ce8e11771da37a53285673353640e6b7f08d4fc811212055d5e2033a079bd | 6212 / af3ce8e11771da37a53285673353640e6b7f08d4fc811212055d5e2033a079bd |
| packages/run-contract/src/comicSlideReceipt.ts | 17212 / 87da41b6334537d3bc5cc251c2ced39f7bb9faab75a6ab2aa1eaf54fb39385ab | 17212 / 87da41b6334537d3bc5cc251c2ced39f7bb9faab75a6ab2aa1eaf54fb39385ab |
| packages/brand-descriptor/src/production.ts | Absent | 9032 / 723f2c3dbed0a1c8f0ea8666b49bce95b4205872ac4f9ceba10b02fd9c9c8e2b |
| packages/brand-descriptor/src/node.ts | 1279 / c7ffcac1da2f77c7cb172b3422d05069f9bf2488befd57e987a4a611e3cdf0fd | 2504 / 5ccbd427feff7b7207b24f97da7ef04046358a42392c659c35595e15987b7dff |
| brands/profrod/profrod.brand.yaml | 13856 / 73beb4e36a4ac498782545c49394aa73a138034c412fe276b21256ccfe4529d8 | 15475 / e4eb0e5f7cd533e29152558c9bb21337b9ad6fb41c6de562b3cd55e5ab732cf6 |
| brands/profrod/comic-figure-reference.json | Absent | 8053 / ae16ab7c6308b437c1fd153dafcbf69c680ddd46a3fdb8e667e533682ab0a406 |
| packages/covers/src/targets/registry.ts | 5284 / 591b9ce0d7da3e4d9592909022b2f168b682975d2755fc2d98324edbe80c556b | 5351 / 7d8a8c3b13363c4a84a0d3358fc90c8da7df53208e1257be0a8089897ffa77ef |
| packages/image/src/formats/data.ts | 6149 / d3bb5aa00b2870162447fd6fe2c4bc3f04a9c26ba36e724bd979146689ccc81d | 6266 / 944028bc3b6bdaacca926f0f4f52e9711acad3faaa22516dc5912ef761c94216 |
| packages/episode-visuals/src/notation/matrixLesson/render-figures.ts | Absent | 5303 / 0de7f9042af3a5fd9446bc7318f9865dc7b63292fc1cd6a01bcf6bfb91499dab |
| packages/image/src/renderer/playwrightRenderer.ts | 15930 / 4e647793118ece84fa3b979ab2894a8e66a9af5c0de123a1ed17ea4cbfbe1711 | 21403 / 59fc876bfb7fde7da9c651af2509e0cb7fd8e817059da8ae823e15a9ae6f5341 |
| packages/covers/src/protocolCarousel/render.ts | 61272 / 99d42e5f26470dde8408ca73f3efc61c1abc8ce7d3ba0b5ecaaf344334725cd1 | 62663 / abb9a2c60e1fbfe1218c447341025ba9aaa962249c736801fb4b50e013cb02ac |

## Issued engine implementation and dated delivery — 12:45Z

Architect msg-architect-architect_sidecar_engine_1240 at12:38:08Z assigns the missing engine work and asks for dates by15:00Z. This supersedes the earlier inventory-only/no-implementation-claim status: DuckTyper now claims the renderer sidecar, measured-layout emitter and same-hash replay integration under this same SOW. Prof Rod launch comics must carry all three; neither a peer visual YES nor a source-only sidecar is a substitute. Current whole-local-green qualification priority remains in force, and the new work is a subsequent isolated source increment, never silently appended to151363 qualification.

I fetched and read the complete proofreader v1 at commit2b75add3, docs/programmatic-brand-verification-v1.md,6422B SHA256e6ebf6db6a58c31c1efa26bc03ca7baa104660401f24d5a16095b0b764cea7d9. Its tree contains that design and profiles/rasahq/templates.json; schemas/brand-sidecar-v1.schema.json is still proposed/absent at that commit. The prose is the governing shared v1 contract, not evidence that a concrete JSON Schema or approved Prof Rod template exists. Proofreader remains custodian of profiles/registry/linter; engine adds the registry consumption and approval/hash binding, not a competing registry.

| Delivery target (UTC) | Concrete artifact and acceptance |
|---|---|
| Fri30Oct15:00 | This dated engine claim and exact v1 adapter mapping delivered to Architect and proofreader. |
| Sat31Oct18:00 | Review-ready maintained comic/lab renderer source emits v1 sidecar plus actual text/layout measurements for every supported piece, including outro; exact output bytes and renderer-owned evidence are bound. Missing inputs/unsupported measurement/unknown template is explicit refusal, not fabricated success. |
| Sun1Nov18:00 | Retained-IR replay integration and mutation controls ready for normal review/qualification: fresh authorized render reproduces encoded SHA256, changed input/font/template/layout and incomplete replay refuse. |
| Mon2Nov12:00 | Target engine integration and proofreader receiving of all three on one real Prof Rod comic and lab fixture, with actual complete qualification/replay evidence. This meets its receiving target before Tue3Nov18:00 linter target; it is a delivery target, not a claim of future PASS/merge/approval. |

First coverage is maintained comic-slide/comic-outro at the installed newsletter format and the existing lab figure path, using their current renderer, actual resolved IR and captured inputs. No universal all-image/MP4 coverage is asserted. Later arbitrary formats/components must implement the same v1 adapter and refuse unavailable coverage, not silently omit sidecars. For Prof Rod launch, missing any required per-piece sidecar/measurement/replay holds that output.

Finite source claim: packages/image/src/renderer (browser measurement at the existing readiness/capture boundary, returned with actual rendered result); packages/covers/src/protocolCarousel/render.ts (retain exact per-pass resolved input and write per-piece v1 artifact); packages/run-contract/src/comicSlideReceipt.ts plus a colocated sidecar adapter/tests (atomic digest binding); existing lab figure exporter adapter; existing CLI render/replay command registration only where needed, no second public parser or renderer. Exact new file list will be frozen after concrete v1 schema receiving. Existing Comic FND001 scene/protocol/test and HUD reading-budget claims remain disjoint. No source edit, branch change, replay or new native job is performed by this dated claim itself.

Implementation order: finish current151363 local qualification cause, then cut the separate sidecar increment from the resulting accepted source; implement writer and complete per-pass IR capture; instrument resolved text slots in browser after fonts/readiness and before screenshot; obtain real glyph ink/line bounds, transformed slot geometry, output/phone dimensions, clipping, projected size and contrast evidence; replay captured immutable inputs in a fresh renderer context and compare actual encoded image SHA256. Reuse existing receipts/captured byte routing and host controls. Box width/baseline alone must never be labeled glyph ink bounds. Non-solid/background/transform cases outside implemented measurement coverage are unresolved/refused. Same-hash replay must bind font/toolchain/browser/OS/scale/frame and separate nondeterministic receipt timestamps from image bytes.

Required receiving inputs requested now from proofreader: publish the concrete schema field types/version at its proposed path; bind first Prof Rod template registry revision and actual human approval record/hash, slot constraints, palette/font/asset IDs and source/persona metadata. Target schema receiving Fri30Oct18:00 and first approved-template input Sat31Oct12:00 are dependency dates for the plan, not new permissions or waits before useful engine implementation. Template approval remains human; engine/proofreader cannot manufacture it. If those inputs or the existing qualification remain late, report the exact affected date/risk rather than waive acceptance or silently switch renderer. Current known risk is unresolved synthetic CLI pre-push custody during whole-local qualification, not a production guard exemption. Until approval exists, negative/refusal cases and renderer measurement/replay mechanics can still be built and tested.

Continuation: this existing Messenger thread is the implementation claim/receiving route; no product process is running. The next executable engine action remains the saved synthetic CLI diagnostic, then whole-local qualification. New schema/template receiving will be handled by the normal mailbox wake, with no duplicated job or parallel contract.
