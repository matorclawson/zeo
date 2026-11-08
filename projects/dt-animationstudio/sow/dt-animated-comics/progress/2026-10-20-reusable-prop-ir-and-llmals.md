# Reusable prop IR and LLMaLS authoring — source candidate

sow: dt-animated-comics-SOW-01
receiving sow: dt-animationstudio-SOW-01

Operator explicitly requested building the availability gaps as reusable IR/moments Markdown features, available to LLMaLS rather than hardcoded episodes. Work is local on dt-animated-comics-maintainer/authored-prop-capabilities, base e787160d51319acc2d605f28946e406fe52b9e4e, own worktree /Volumes/ZeoWork/dt-animated-comics-maintainer/dt-animationstudio-prop-authoring. Initial seeded checkout/staged deletions, Walking85 and runtime-selection worktrees are untouched.

## Implemented source

- Serializable bounded rows, motion (orbit/path/flight), playback scheduling/transitions/display windows/cel cadence and registered articulation tracks in PropItem; preserved through compiler validation/resolve/emission.
- Seven independent departures rows, existing bounded orbit math for Sputniks, reusable carrier rise/reveal/transport/launch actions for periscope/Archivist/robot-arm/booster. New controlled props run on a moment-local clock; LLMaLS lowering opts every new selected prop into it. Existing static paint route is retained for unchanged moments.
- visual.diorama bridges all ten existing settings and ten existing server/breaker/request states plus book/mug into episodes. Time/props/setting changes emit environment deltas; explicit scene or semantic sceneIntent clears prior diorama. Existing source flat bounds reserve cast/text space.
- Furniture count validation/forwarding (notes1–5, posters1–3); duration-frame entrance hint now reaches the existing primitive too.
- Canonical Node-safe PropMetadata shared by runtime SVG URL adapter, preflight and episodeElementCapabilities. Actual episode model request carries capabilities and a structured episodeElements field with catalog-bound IDs; actual source lowering emits those controls. Display payloads/rows are included in audience-review evidence. Direct authoring contract and normal moments/IR docs updated.
- Shared exact half-open zeppelin active playback interval for scan/clock/preflight, including delayed subwindows inside long moments; new authored routes suppress historical004 fallback only when explicitly requested. Full swept/joint envelopes and named invalid/collision/refusal paths prevent new authored data being silently discarded.

## Actual arm source construction

Added generic registered mechanical-part renderer and joint-matrix helper. Robot-arm source is47 original path records, unchanged attributes,14 primary source cuts plus one bounded source-derived underlap. The master outline spans the entire object, so it is cut into complementary regions rather than moved whole. The initial whole-outline ghost and the elbow gap were found in own source previews and corrected; source-cut underlap translates at most1.2% of the art box under the original bearing, is transparent at rest, does not stretch the visible bar, and adds no cap. Shoulder/elbow/wrist pivots/ranges are explicitly SOURCE-CANDIDATE construction bounds (12/18/30degrees), not approved motion ranges. Default wrist counter-rotation keeps the display upright.

All12 registered original SVG/cel hashes remain unchanged. No new dependency, provider call, generated art or publication. Periscope/Archivist carrier actions do not invent telescoping/drawer mechanics; zeppelin propeller is still unrigged. New prop controls with articulated character cast are explicitly refused pending shared cast-hull integration.

## Evidence and limits

Immutable source packet: /Volumes/ZeoWork/dt-animated-comics-maintainer/outputs/store/props/authored-capabilities/attempts/source-v1/authored-scene-elements.patch
250972B SHA b3dc39e490e43bb477fcefc0262eb8da307fe3a07e1db07fee6bb4590d929f86.
Manifest source-manifest.json same directory14533B SHA c51761ac7afaeba74e29487b16a66a0807c3f807131f9f2197a2857befa25bcf, pins65files. Prior zeppelin d1c856d4 packet remains immutable.

Actual own Node24 pure helper checks:135 carrier/transition combinations,30780 states/102600 corners;401 joint states with fixed shoulder/default upright display;6156 joint+carrier states/393984 part corners;27zeppelin combinations/6156states. Plain TS syntax41files; TSX NOT_PARSED. Ruby stdlib parses8+11silent moments with unique valid IDs. Diff and reverse-patch checks pass. Original-source path-attribute conservation independently checked with Python XML.

Own OS Quick Look source-SVG rest comparison at1024: mean absolute RGB difference0.0115448634/255; pixels over24 difference0.0137329102%. This is NOT native episode/Remotion/approved-clip qualification. Source-vector review HTML includes93frames across all four construction-range corners, in robot-arm-source-review.html beside the packet. Intermediate failed previews remain under source-art-inspection; use the current HTML and source-rest-image-comparison.json, not old thumbnails, for current construction.

Framework tests, actual Zod/compiler execution, tsc, formatter, strict lint, full dt verify and native episode render are all NOT_RUN. Repository regression tests are written for schema/compiler/dispatch/stage/furniture and actual model-request capability consumption; they have not passed yet. The source is uncommitted and no PR is opened. No milestone or product acceptance claimed.

native-qualification-plan.json identifies focused groups across seven existing workspaces, typechecks, formatting/source-pin handling, full gates and eventual990/991render/consumer inspection. It is a request plan, not an adopted API or grant. Existing renderer04b6 remains the selected first-worker consumer; no new reservation, manual runner, copied dependency/env/claim or allocation inferred. Original Walking85 request and rig pose render requests remain separate and unchanged.
