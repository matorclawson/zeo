# DuckTyper IR Bible — paper performance, speech and image commissioning

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Supersedes the implementation status of paper-performance v2. Sections 1–10 below
retain its dated snapshot at DuckTyper 7155d074; sections 11–14 record the subsequent
implementation at DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43 and ZeoCore
ec3fbd4433dd85e877a478c34b758c17c8ab5018. PR148 merged as 9f85db1e; speech follows
in PR149. The governed connector is PR58 in profrodai/zeocore. Full program remains open.

## 1. Representation belongs to a visible region

`Actor.visuals` contains an immutable drawing catalog and disjoint regions. Each region
names its member part IDs, semantic contact IDs, initial state, boundary transition
policy, material restrictions and complete state catalog. Each state assigns visibility
and a drawing reference, or the original part, to every member exactly once.

`representation: articulated` permits several pieces. `representation: cel` displays
exactly one registered drawing, with the other declared members hidden. Different regions
can use different representations simultaneously: a cel body can coexist with an
articulated head; independent mouth/eye regions can hold their own drawing exposures.
This is the mechanism for exposure choices, not a claim that lip synchronization has
already been wired to speech.

Every drawing names its existing part and bone, byte digest, image dimensions and one
image-to-bone affine registration. Semantic contacts are image coordinates, optionally
with a distinct through point defining a directed tangent. Drawing selection changes
the image, dimensions, registration and contact definitions together. No independent
optimizer-writable floating grip is introduced.

Registration coordinates must lie within the image canvas. Node builds additionally
decode actual supplied images, check dimensions and require nonzero alpha at each
registered contact pixel. This checks image support, not anatomical truth, occlusion
visibility or aesthetic correctness. A malicious semantic label on the wrong opaque
pixel still requires an independent semantic/art review; a self-hash cannot certify it.

## 2. Time, precedence and atomic state

`Performance.visualTracks` names a region, explicit integer priority and strictly
increasing exact source-time keys. Every key chooses a catalog state and declares its
transition policy. Existing play, trim, rate, repeat and hold maps determine its local
time. There is no mutation retained from a previous render request.

The ordinary sample owns the half-open interval. The optional `before` query is the
symbolic left limit at the same rational time: step keys use the preceding value and
cycle boundaries use the preceding cycle endpoint. A held source retains its exact held
state on both sides of interior destination times. No fixed epsilon is subtracted.
Empty visual tracks do not write. Region defaults are reconstructed on each request.

Concurrent tracks for one region require different priorities, conservatively refusing
overlapping performance writers with equal priority. The highest applicable keyed writer
wins. The container's incidental order is not precedence. Missing states, drawings,
members, duplicate IDs and incomplete transactions refuse admission.

A `visualKey` semantic event projects a named track/key through a specified segment and
cycle. Its identity survives downstream frame selection. A key between delivered samples
keeps its authored time; the first applicable delivery sample sees its new state.

## 3. Composition is scene-wide

`Production.composition.initialOrder` lists every actor/part pair exactly once, including
hidden members. Composition events refer to exact semantic events and assign another
complete list. Same-time conflicting lists require distinct explicit priorities.

This can express Mator → Quackster robe → palm → independent staff → front fingers.
Rendering actors consecutively cannot express that ordering. The shared resolver now
emits `ResolvedFrame.drawList`; SVG rendering follows it directly, with no second pose
calculation. Hidden members retain addresses but emit no paint.

Composition is an explicitly authored scene timeline, not a mutable per-actor loop cache.
An order that must reset or repeat needs a corresponding scene event for that boundary
or cycle. Visual region reset does not invent unrequested global order changes. A
representation key and composition event referring to it are sampled at the same exact
time. Different representations can be compared under an immutable order policy.

## 4. Contact and transitions are evaluated on resolved art

`registeredContact` assertions reference both actor/region/contact addresses. The source
and target are resolved from the selected visible drawings, including current bone,
actor and delivery transforms. Position is compared in delivery pixels. If requested,
the directed tangent angle is also compared. Missing/hidden contact paint fails;
missing or degenerate orientation evidence is invalid. A staff actor supplies the
single prop pose; the assertion does not replace it with an unrelated static target.

At visual key occurrences, segment entry/exit and loop boundaries affecting a visual
region, transition evaluation resolves the exact before/at states. `continuous` checks
named contact C0 distance and optional directed-angle tolerance. `pose-cut` records an
explicit authored cut policy; its policy PASS is not a numerical continuity claim.
The result names its method and counts the actual two sides for a continuity check.

Every-presented-sample contact coverage remains a discrete delivery claim. Neither
endpoint equality nor a subpixel sampling heuristic proves an arbitrary continuous
motion envelope. C1 velocity continuity, continuous joint coverage bounds and semantic
ownership masks remain distinct obligations.

## 5. Paper restrictions and optimization authority

A region declares concealed overlap, authored edge or unspecified joint construction.
Rigid paper permits no animated stretch or shear. A declared affine material can bound
stretch and shear; the implementation checks effective posed-versus-bind bone transforms
before camera/actor placement. Regions using these affine restrictions require parts
with one bone transform: an LBS mesh cannot silently pass an affine-only material check.
This does not outlaw intentional paper folding in the broader Bible.

The protected contract digest includes drawing catalogs, image digests, registrations,
materials, state ownership/visibility, semantic events, time maps, transition policies,
assertion definitions, scene composition and immutable grants. Existing numeric
pose/timing grants retain their bounds. `visualPatchAuthority` may additionally grant
replacement of one exact visual key's `stateRef` from a finite list of states belonging
to that region. Only that permitted leaf and candidate revision are removed from the
protected identity. The allowlist itself remains protected. Catalog edits cannot be
laundered through a candidate choice. Stale parent/value, invalid paths, cross-region
states and unauthorized choices refuse. Candidates still undergo full admission and
evaluation after their patch.

## 6. Materialization and production data flow

`dt rigging render|freeze --input=production.json --assets=assets.json --output=...`
uses a strict `ducktyper-raster-inventory/1` document. Each asset entry names `assetRef`,
relative `file` and SHA256 `digest`. Files must remain within the inventory directory
after realpath resolution. Duplicate references, escaping paths, byte substitution,
unsupported formats and explicit byte-budget overruns refuse. No network discovery is
performed. Builds preflight every declared drawing, including currently unused catalog
entries, so unavailable replacements cannot be hidden behind a cached initial state.

Episode IR inventory admission now includes replacement drawings as well as original
parts. The actual playback closure verifies their raw bytes and feeds the same resolver
and SVG renderer. A behavioral test exercises this path and rejects a missing replacement.
Existing experimental intent, whole-moment cast ownership and UNKNOWN paint qualification
remain explicit. Speech, full legacy HUD/comic integration and qualified production
promotion are not inferred from this test.

New builds record resolver `ducktyper-rigging/0.2.0`. Verification still accepts prior
`0.1.0` manifests. Authored optional extensions retain the `/1` document family;
resolved frames add region/contact/draw-list evidence. Frozen artifact hashes preserve
their original bytes. The profile remains DT-2D-1 with explicitly admitted capabilities.

## 7. Source counterexample reproduced

The second reviewer supplied a TTYD endpoint counterexample. New append-only instrument
`tools/stream-instruments/dtp3-noclip-timing-probe-v2.cjs` extracts the original methods
from pinned noclip sources using the installed TypeScript AST. With a change at 0.995,
end 1 and request 0.999, the viewer's `timeEnd - 0.01` clamp skips the late texture and
visibility change. The measured output remains texture 0 and visibility false.

This is synthetic original-viewer-method evidence, not a DuckTyper bug or a claim about
retail gameplay. A DuckTyper regression test places a key at 995, requests 999 and
verifies the new state through the exact half-open endpoint.

## 8. Controlled canonical candidate builds

The v2 comparison contains nine builds: Mator, ProfRod and Quackster, each under A prior
extraction, B proposed corrected ownership plus concealed overlap, and C the same
proposed correction plus explicit SVG edge artwork. All use 24 delivered exposures at
12 fps over two seconds, full 1024×1024 paint, identical wrist transforms, camera, scale
and timing. The proximal segment is fixed to isolate the wrist. v1 is preserved: its
extra proximal motion introduced another seam and was not an adequate one-joint control.

All 216 v2 frames and build hashes were verified. All nine loop-start painted SVGs match
their initial paint; arbitrary request histories reproduce identical resolved states.
Proposed partition ownership reconstructs canonical RGBA exactly before hidden fill.
In A and B, rest-frame differences from canonical are at most one channel level, with
1345 changed pixels for Mator, 1302 for ProfRod and 1910 for Quackster. C deliberately
changes visible edge paint. These are integrity and preservation measurements only.

Visual inspection finds candidate construction defects at stress poses. Neither a
closed ellipse nor concealed fill alone makes the joint production-ready. The v2
correction masks are authored hypotheses, not independently approved anatomical truth.
The next art iteration must address the visible edge/cut ownership defects or compare
a complete replacement pose before claiming deformation is necessary.

Separate native staff proof v2 renders Quackster holding one moving staff in front of
Mator. It splits palm/front fingers, interleaves the independent staff and changes to a
registered whole-grip cel at tick 46001 between delivered samples. It records before/at
native renders and exact contact position/tangent checks. An intentionally shifted
replacement registration fails. This replacement has a padded coordinate canvas to
exercise registration; it is not a newly commissioned alternate grip pose or turn.
Staff v1 is preserved; v2 narrows the proposed shaft mask to avoid carrying nearby robe
and foot pixels and keeps Mator inside the output canvas.

All candidate build paint qualification is UNKNOWN. Review must inspect all exposures,
native stress images and before/at grip images. Tests do not approve the artwork.

## 9. Evidence and continuation

Full `make verify` passed using Node 24.19.0 and the existing supported Chokidar polling
backend. Rigging: 109 tests. Episode IR: 56 tests. The whole repository's pre-existing
office-hours visual suite skipped 11 tests; this gate does not certify those renders.
The first full gate found test-only strict-lint failures; they were fixed and the full
gate rerun. No checks were disabled. Code PR 148 remains subject to GitHub's actual
review/merge policy, not an assumed approval from an earlier head.

Continuing obligations: approved canonical full-part/alternate-pose art and complete
cast acting, actual mouth/viseme/speech and variant bindings, Runtime-owned Nano Banana
commissioning with durable authorization/ambiguity handling, remaining production
consumers, and canonical paint/identity qualification. The policy's matormini hostname
still fails local resolution; the operator has been asked for its current address.
Useful implementation continues while that answer and visual feedback are pending.


## 10. Directional material bound and portable replay

Adversarial self-review found that measuring only the two transformed basis axes can
underestimate stretch: a parent scale of 1.5 combined with a child rotation of pi/4
produces column lengths about 1.275, while maximum directional stretch remains 1.5.
The earlier 311e8067 check could accept a 1.3 limit in this case. The current commit
uses stable 2x2 singular values to bound maximum stretch and inverse minimum stretch
in every direction. A behavioral hierarchy test rejects 1.3 and accepts 1.5. The full
repository gate passed again after this correction.

Portable private instruments v3 replayed both v2 media experiments against the corrected
implementation: all 761 construction-comparison files and all 94 staff-contact files
are byte-identical, including the build manifests. No aesthetic qualification follows
from replay equality. Native v3 output is available as an independently regenerated
copy; the reviewed v2 filenames retain their exact original bytes.

## 11. Speech is an exact audio and region binding

`MomentArticulated.speech` binds actor and facial region, rest state, exact audio bytes
and SHA256, actual duration, speaker, text and word timings. Authored exposures exactly
partition the sound interval and select registered region states. Provenance is required.
This permits intentionally held paper mouth drawings without pretending that waveform
amplitude or a state named after a phoneme establishes measured phonetic alignment.

Admission lowers a parsed copy into a reserved identity-time-map performance. Conflicting
region tracks, hidden states, missing drawings, invalid word timing, gaps, duplicate voice
events and timeline disagreement refuse. Clip-end state is explicit. Other eye/expression
regions remain independent. Audio hashes are checked against actual bytes. PCM WAVE
parsing checks file/chunk bounds, codec, sample alignment and actual data frame count;
browser MPEG uses actual decode, while Node without a decoder refuses. Duration may
round to integer milliseconds with at most one millisecond difference.

The actual EpisodeComposition calls this admission path. ArticulatedDispatcher waits for
verified assets and sound, samples the shared resolver and plays the verified data URL
on the moment clock. The matching voice event is excluded from legacy audio playback.
Caption timing remains checked against the same bound event. Runtime data is not silently
re-read from a mutable audio file. Implementation and 16 new adversarial tests are embedded.
Full DuckTyper make verify passed before both speech commits; rebasing those two commits
onto merged PR148 produced an identical full tree.

A real local Chromium/Remotion invocation rendered 75 Mator frames at 1024x1024, 12fps,
through EpisodeComposition. The MP4 contains H264 video lasting 6.25s and AAC audio
lasting 6.293333s including codec padding. Decoded audio is nonempty, mean -19.6dB and
peak -4.1dB. This confirms local consumer output; it is not canonical matormini evidence,
a perceptual listen verdict, or an independent proof of every legacy consumer.

## 12. Three cast speech candidates expose variant hazards

Twelve existing default/closed/mid/wide SVGs were rasterized. Mouth variants change broad
body regions; Quackster mouth variants lower his canonical raised hand. Therefore replacing
the whole body to animate the mouth violates facial isolation for these assets.

The candidates retain canonical body pieces and use registered local mouth rectangles:
Mator [478,218,676,307], ProfRod [463,342,638,450], Quackster [298,262,572,449]. These
are authored ownership hypotheses. One hundred millisecond waveform RMS windows propose
held closed/mid/wide states; they are not phoneme measurements. Word timings are empty
because none are available in these clips. Original voice hashes and actual PCM are recorded.
The source fixture's estimated durations were stale; measured clips last 6072, 15336 and
4440ms. No unrelated fixture metadata was changed.

The candidates contain 75,186,54 native frames respectively, all at 12fps. An independent
315-frame comparison finds zero channel changes outside each declared facial rectangle.
Quackster's raised hand is preserved. This establishes isolation, not approved anatomy.
ProfRod's wide mouth/crop seam is a visible review concern. All three require native image
inspection and listening; all paint, identity and lip-motion qualifications remain UNKNOWN.
The flat packet includes actual IR, source part PNGs, WAVE, MP4 previews, contact sheets,
selected native frames and hashes for every native frame.

## 13. Governed Nano Banana commissioning and actual failed pilots

ZeoCore exposes `gemini.generate_reference_image` with closed revision, request schema,
project scope, prompt and hash-pinned image references. Generated results are immutable
artifacts with UNREVIEWED qualification. The actual EffectOrchestrator, connection broker
and KeychainEffectDispatcher own authorization, custody, durable dispatch marker and
reconciliation. No secret, provider URL or fabricated authorization is accepted in art IR.

The adapter performs one synchronous Interactions POST, persists the provider interaction
binding before materialization and never automatically repeats POST after ambiguous failure.
With a known ID it can GET and reconcile; without a recoverable ID it remains unresolved.
Provider-native idempotency and zero-charge recovery are not claimed. Source and output
artifacts are hash checked and scoped to org/project; symlinks and conflicting immutable
writes refuse. Transport pins the official origin, disables redirects and environment proxies,
bounds responses and sanitizes errors. Receipt checks do not establish artistic truth.

The adapter's twelve offline tests exercise actual broker/orchestrator/keychain boundaries
with test custody and synthetic test signatures. Full ZeoCore make verify passed:3803 tests,
4 skips,90.43 percent coverage. No test verifier has been used for a real provider effect.
A configured live Runtime signature trust host and admitted Google connection are still
required. Enrollment and provider identity/health checks remain host obligations described
in the connector docs. This connector is implemented, but a live Runtime effect is unproven.

Under the earlier explicit direct-pilot authority, exactly three additional model POSTs
were sent, one per cast, with no retries. Plans fixed canonical inputs and hidden-fill masks
before dispatch. Mator returned an invented hollow socket. ProfRod extended the wrong side
and left4157 of4608 intended fill pixels green. Both candidates were rejected. Quackster
returned HTTP400 invalid_request with the provider's prohibited-content message: no image
and no reformulation or retry. Requests, outcome and original images are retained as evidence.

Fixed mapping and mask-constrained materialization preserve every channel outside the
permitted mask for both returned candidates. Mator still has99 green pixels in13041 allowed.
This mechanical preservation cannot rescue failed art. Neither image entered a cast selection.
These direct pilots are not Runtime effects and cannot satisfy the live governance obligation.

## 14. Remaining program obligations and review questions

Implementation continues under operator-delegated authority. No broad elder approval gate
is introduced. Canonical renderer address and live Runtime host configuration have been
requested; elapsed time does not provide either. Additional acting/variant/cel consumers,
complete morphology and alternate-pose art, facial expression qualification and production
selection remain part of the original charter. Existing strict unsupported-capability refusal
is not evidence those wider capabilities have been completed.

Review the exact speech contract for audio/timeline substitution, dropped frames and mouth
ownership conflicts. Review the connector for dispatch ambiguity, custody and artifact-scope
violations. Inspect each cast's mouth crop and listen to the full clip. For failed model
completions, identify whether a manually authored complete replacement pose is the next
useful art input. Do not reinterpret rejected completions as evidence that a visible paper
joint or all rigid cutout animation is impossible.
