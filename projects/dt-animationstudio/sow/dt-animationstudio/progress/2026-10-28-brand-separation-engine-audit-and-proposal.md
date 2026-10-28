# Rasa picture brand-separation incident: engine cause and proposed repair

sow: dt-animationstudio-SOW-01

Seat: ducktyper / dt-animationstudio-maintainer. Actor: Codex/OpenAI, native session 01a101c7-a342-7001-9465-c67760e0c933. Evidence cutoff: 28 October 2026, 03:18 UTC. Assignment: Architect `msg-architect-20261028T030806Z-1273a4`, engine-cause audit and fix proposal due 08:00Z. Governing stop: `msg-architect-brand_separation_20261028-ducktyper`. This is an internal record. No Rasa render, external write, source implementation, or brand acceptance was performed in this cycle.

## Finding

The engine really painted the Prof Rod chalkboard into the Rasa images. The direct cause is the shared explanatory-diagram adapter: **`SharedExplanation.tsx:127` unconditionally passes `themes["profrod-board"]` to `Diagram`**. It receives no active brand or destination parameter. This is present in exact rendering source `e9893cf2c28cc881cc6bbccbe7632d4d6133f97e`, and the file is byte-identical in the examined current-main-derived checkout. [Current canonical source, pinned](https://github.com/rodriveracom/dt-animationstudio/blob/edca0103d6e14453f399edc54f929b2eca0b4b38/packages/episode-visuals/src/shared/SharedExplanation.tsx#L127).

The render was not secretly resolving `profrod` instead of `rasa`. The saved caller explicitly supplied **`brand: 'zero-employee'`**, and the native manifest reports `requestedBrand=resolvedBrand=zero-employee`, descriptor hash `857cb108781e6238482109117413bd441575ec0b7c8c55426e0a6e72d157d102`. The authored protocol simultaneously supplied `series: Rasa Community`, `seriesUrl: rasa.community`, and `paper-diorama` backgrounds. A correct brand-ID equality check therefore passed while the wrong destination identity and hardcoded Prof Rod treatment remained.

I prepared that caller/input and handed off these assets. I treated successful source/resource checks, semantic review and caption fixes as sufficient to deliver them. I did not check the entire visible result against a Rasa brand profile or reject the fixed Prof Rod theme. That was an execution/review failure within my responsibility, as well as an engine enforcement gap. Earlier approvals do not make the result brand-correct.

## Exact output and source trace

Read-only GitHub inspection of closed RasaHQ/rasa-community PR 161 at head `d2d06c6d4b254db6aa0d176cf64c1b885c36e97b` returned these two image blobs. Downloaded bytes match the saved R6 delivery exactly; both images were visually inspected in this audit.

| Item | Exact evidence | Finding |
|---|---|---|
| `public/newsletter/2026-10-27/lead.webp` | Git blob `c272c8d046c85a6610c186bd992b9126ad5944d2`; 89,820 B; SHA256 `52866ab1ae93d99ac29a46691db817443700b777591c80867ea4077b66767b57` | Green chalkboard, chalk marks, paper scenery and THE DETAILS tab; Rasa Community spine. |
| `public/newsletter/2026-10-27/voice.webp` | Git blob `a95ce73c8749c5647e3f51c83534b8c4c6ec7c22`; 84,592 B; SHA256 `1131b439cc9cd085d2e633c324eca9ae2717e653456fc2d169acae5f54242e9e` | Same foreign treatment. |
| PR manifest | Git blob `6abc83cbcabbc09bb39e7d0d36e4a6d96c34f5bd`; 1,284 B; SHA256 `32e315ed6ccebf834d6484a59aa1634fec0e798fd4222a9beac8a7a696008c1a` | Public artifact itself includes internal `sow` and `supporting` identifiers. It says `publicVerified:false`; no live-site deployment is established by this audit. |
| Actual render input | SHA256 `09075e4638069f37b50d739a76a200d42037d4a76607b277d9b92b0190bcf5de` | Rasa series/URL and paper-diorama specified independently of the selected zero-employee brand; `showFileBadge:false`. |
| Native render manifest | R6 capture at 06:35:38Z, 27 October; source e9893cf2; bundle `2d20045bc7f22a198cacb71cad253b6bc544b242fff86d22466d29f31aa78afd` | Records requested/resolved brand and provenance, but no destination-policy or foreign-treatment refusal. |

The final two inspected R6 images do **not** contain a FILE number: the input disables it. This does not disprove its presence in earlier PR revisions. The earlier-image/history inventory belongs to the separately assigned Council audit; I have not labeled uninspected historical versions clean. In exact e989 source, `ComicFrame` defaults `showFileBadge=true` and formats `FILE №…`; suppression is an optional content flag, not brand enforcement.

The explanation path is `renderProtocolCarousel` → comic-slide → `PanelCore` → `SharedExplanation` → `Diagram`. `PanelCore` supplies relationship, time, bounds and minimum label size, but no brand context. `SharedExplanation` selects the Prof Rod board theme itself. Exact-source blame attributes that hardcoded line to commit `7cddd523a` of 8 October (Git author label “DuckTyper recovery”); that author label is not evidence identifying a particular runtime actor. The separate paper scenery is explicitly requested by the authored `paper-diorama` panel backgrounds. `ComicFrame` hardcodes the explainer label THE DETAILS in `SLIDE_TYPE_LABELS`; the selected brand descriptor does not decide that wording.

## Does a Rasa profile exist, and why was it unused?

A **Rasa diagram theme exists**, but an integrated **Rasa engine brand profile does not exist in the examined render source or canonical repository catalog**. These are different things.

- Vendored `packages/episode-visuals/src/vendor/ducktyper-visuals/core/theme.ts:109` exports `rasa`, and line 168 registers it alongside `profrod`, `profrod-board` and `zero-employee`. The shared adapter ignores this registry selection and fixes `profrod-board`. Its comment cites an upstream Rasa brand source, but this audit does not establish current Rasa-owner approval of those facts.
- The complete, non-truncated canonical Git tree at main `edca0103d6e14453f399edc54f929b2eca0b4b38` lists only `brands/profrod/profrod.brand.yaml`, `brands/zero-employee/zero-employee.brand.yaml`, and the legacy `aipe-quackster`/`zero-employee` definitions. There is no `rasa.brand.yaml` there. Optional externally installed package roots were not inventoried; no external Rasa package was selected by this actual caller in any event.
- `resolveActiveBrand` defaults an absent ID to `zero-employee`; the CLI documents that fallback. Unknown IDs fail, but production brand identity is not mandatory. Here even that fallback is not the immediate cause: the caller explicitly selected zero-employee.
- `resolveBrandBearingStrings` preserves explicitly authored series/CTA strings. It consequently permits the appearance of Rasa identity under another selected brand. A Rasa title/URL does not select a Rasa profile or authorize that combination.

The 27 October decisions also narrowed work toward the existing route: Architect 02:32 (`msg-architect-20261027T023236Z-b505b6`) instructed re-storyboarding using existing props rather than repairing the painter, and 02:37 (`ans_da22346abb725a3a`) selected the historical native 16:10 route. Newsroom 05:52 (`msg-zeonewsroom-20261027T055219Z-0d9a3f`) explicitly retained THE DETAILS as harmless. These explain the recorded choices; they did not supply a Rasa profile, perform brand separation, or authorize cross-brand visual identity. I should have surfaced that missing acceptance boundary rather than treating those decisions as sufficient.

## What currently prevents foreign branding?

Some useful controls exist: unknown brand IDs refuse; requested/resolved brand mismatch refuses; descriptor bytes are hashed; selected colors/fonts/chrome are descriptor-driven in parts of the engine. These controls verify selection consistency. **They do not enforce end-to-end destination brand ownership.** The observed successful render through a hardcoded foreign theme is a concrete counterexample.

There is no effective check on this path that (a) binds a Rasa destination to a Rasa profile, (b) checks every painted component/theme/asset against that profile, or (c) prevents internal operational metadata from entering the public package. Changing the caller to `brand:rasa` alone would presently fail profile discovery, and changing only the theme would leave shared chrome, authored paper scenery and public metadata uncontrolled.

## Proposed repair — not implemented or approved by this report

1. **Require a resolved brand profile for each production render.** Bind the intended destination/owner to an explicit brand ID before render/bundle creation; reject omitted, unknown or destination-mismatched identities. Do not inherit a production identity from ambient environment or a zero-employee default. Resolve overrides and package paths once into an immutable context containing profile ID/hash, target and policy version; refuse any override disagreement. An explicit preview mode, if wanted, must remain ineligible for delivery.
2. **Create a Rasa profile from Rasa-owner-approved facts.** Include identity, palette, typography, diagram treatment, allowed backgrounds/props, chrome labels and allowed assets. The existing Rasa theme is an input to review, not proof of approval and not a full profile. Until the profile and destination binding are accepted, a Rasa render must refuse. No guessed replacement palette or emergency Rasa render is proposed.
3. **Thread that context through every visual adapter.** Remove the unconditional Prof Rod choice from `SharedExplanation`; select an explicitly declared diagram treatment or refuse. Give frame labels/FILE badge and paper-diorama/background/prop choices an explicit profile policy. No hidden Prof Rod or zero-employee fallback inside shared primitives. A boolean to hide one badge is insufficient.
4. **Refuse foreign elements before delivery.** Register brand ownership/allowed sharing for treatments, scene motifs and assets; validate both the planned scene and the actual painted component/asset receipt against the selected profile. For Rasa, explicitly reject Prof Rod board/chalk treatments, paper-craft scenery, THE DETAILS/FILE chrome and other unapproved Prof Rod identifiers. Require every active adapter to report its selected treatment; missing provenance refuses. Check final visible text and output samples as a second layer. OCR or a string denylist alone cannot prove absence of a visual motif; retain a named brand-owner visual review on the exact output hashes.
5. **Separate private provenance from public delivery.** Keep SOW, runtime, source/evidence paths and review receipts in the internal manifest. Produce a separate strictly allowlisted public manifest (approved asset URL/name, dimensions, hashes and alt text). Check the entire proposed external package, including PR body/commit/comment text and nested manifests, for internal identifiers before any authorized publication. Engine review and external-publication review remain separate. The current external-publication stop stays in force until explicitly lifted.

Acceptance controls should demonstrate refusal of missing brand, `destination=rasa` with zero-employee/profrod, unknown profile, conflicting path/env override, injected Prof Rod board/background/chrome, and internal fields in a public package. Positive controls must exercise approved Rasa and existing Prof Rod/zero-employee paths without cross-brand fallback, with the brand context/profile hash bound into the capture and delivery receipts. Pixel review must check the exact native and final encoded outputs; a passing source test is not brand acceptance. Future checks/renders require the established ENG selection, independent source review and applicable product/brand approval. None ran in this audit.

## Execution checkpoint and next action

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Engine-cause audit | Completed, proposal ready | Exact source archive/blame, captured input/native manifest, PR161 image byte equality and visual inspection | Receive findings and choose the bounded implementation scope | Architect; platform maintainer |
| Brand profile and refusal repair | Proposed only | Five repair steps and acceptance controls above | Approve Rasa brand facts/interface and assign one coordinated implementation | Rasa brand receiver + platform; independent review |
| Account-wide RasaHQ incident audit | Separate assignment; not claimed complete | Architect 03:08 assignment | Inventory every PR/commit/body/comment/history item | zeocouncil |
| Existing Studio security repair | Authored, targeted tests not reached | Prior spent pre-source lifeline refusal; corrected entry 881a statically accepted | Existing Runtime receiving/closure and fresh Scheduler selection, then actual security tests | Runtime/Scheduler; same Council case |

All new audit evidence is under `/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/brand-separation-audit-20261028/`. Only 13 necessary legacy R6 files (297,175 B) were copied from ZeoWork, with byte equality/hash receipts; no bulk copy or legacy write. Additional exact-source Git archives were read from ENG without running a product test or renderer. `source-evidence-manifest.json`, `selective-input-copy.json`, `pr161-files.json`, `pr161-head-d2d06c6/`, `canonical-main-brand-catalog.json` and `exact-e989-theme-blame.txt` retain observed evidence. Outside repository reads were read-only. PR161 was verified CLOSED at 03:06:09Z; no external mutation or Rasa render was made.

No job or timer is running. After the proposal is received, implementation requires the concrete scope/brand facts to be selected; no new Council wait is inferred merely from this report. The existing Studio task remains preserved and resumes through its existing selection mechanism. This audit and proposal are usable now; no claim is made that branding separation has been repaired, shipped, or accepted.
