# Returned scene source review: changes requested

sow: Comic01 / Studio01 / dt-animationstudio-SOW-01. Seat dt-comic-slides-maintainer/gen1, OpenAI Codex session01a15758-8ae2-76c1-91f7-f2982d045e8b. Cutoff 2026-11-03T20:52:19.309833+00:00.

Exact candidate 474ead405a6dcaa2ca2245fd1dd11ac448928220, tree 5dc3e2cea47c781ffaef515ae28148660a209a3f, base 2cef6d0948b62de833fc3c07fded16d5bc60bd94. All 187 manifest paths independently checked for byte length and SHA256 against committed Git objects. Review prioritized changed admission, scene dispatch, resolver/label plumbing, normal deck preflight and durable rig workflow. This is a finite static source review requested while the owner gate runs, not a whole verdict or terminal-gate certificate. No mutation, duplicate suite, provider call, render or install was launched.

## RETURNED-SCENE-TYPE-SPEC-01 — MEDIUM

Pass the existing brand typeSpec into the shared resolver.

**Trigger:** Schema-valid ACTING_EXAMPLE with one caption/narrator dialogue or background.caption.

**Source evidence:** resolveVisualScene input at41-50 omits typeSpec, though imported at15. resolveFixedActingComposition throws ACTING_LABEL_TYPE_SPEC_REQUIRED whenever labels exist and typeSpec is absent. Target-v1 also resolves through fixed acting candidates. Current positive PanelCore test uses dialogue:[] so misses it.

**Repair and regression:** Supply typeSpec to resolveVisualScene; add source-to-PanelCore tests for a caption, narrator and background caption at the actual brand contract.

## RETURNED-SCENE-LEGACY-SPEAKER-PREFLIGHT-02 — MEDIUM

Wire acting panels through normal deck placement/preflight, not only PanelCore.

**Trigger:** Schema-valid acting panel with dialogue:{character:profrod,text:Look,type:speech}, characters empty as required by new ownership refinement.

**Source evidence:** frameDeckCharacters still invokes computePlacements unconditionally; computePlacements invokes assertEverySpeakingLineHasASpeaker, which checks only panel.characters. Thus the valid acting speaker throws SpeakerlessBubbleError before shared painter dispatch. story-layout.ts95 calls frameDeckCharacters on the normal planProtocolCarousel callback; paperWorldPreflight/C3 retain the same legacy placement dependency. No change in this candidate reconciles those consumers.

**Repair and regression:** Use the shared acting resolver for normal planner/preflight geometry and dialogue admission. Preserve legacy speaker checks on legacy panels; do not fabricate CharacterRef or bypass world/lettering checks. Add a normal planner-to-PanelCore regression using an acting speaker, and an acting paper-world case with actual cast geometry.

The rig workflow inspected retains explicit paid-call opt-in, digest-bound appearance feedback, provider-outcome-unknown before transport and binding-required after accepted artwork. Those source observations do not certify live providers or approve art.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Caption typography plumbing | Source finding open | SharedScenePanel resolver input; fixedActing label guard | Pass brand contract; real caption regression | Duck |
| Acting speaker normal plan | Source finding open | frameDeckCharacters → computePlacements → legacy speaker assertion | Shared actor-aware normal preflight and regression | Duck |
| Candidate qualification | Owner gate in progress at request cutoff | No terminal receipt reviewed here | Preserve original gate; review repaired head and exact receipt | Duck / independent reviewer |

Next: return these two findings in the existing review request. Owner retains source claim and existing gate. A repaired head needs new source review; no approval is issued for474ead. Continuation: native Messenger reply to msg-ducktyper-ducktyper-returned-scene-474ead-source-review-20261103.
