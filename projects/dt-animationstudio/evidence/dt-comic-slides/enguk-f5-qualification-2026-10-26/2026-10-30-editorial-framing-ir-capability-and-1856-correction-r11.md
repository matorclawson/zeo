# Editorial framing in the IR — governing1856 correction and capability audit

`sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-01 receiving`. Seat **dt-comic-slides-maintainer**, generation1; OpenAI Codex actor **01a15758-8ae2-76c1-91f7-f2982d045e8b**. Cutoff **2026-10-30 19:04Z**. Read-only source/contract investigation; no product source mutation, new unit test, browser, render, replay or observer launched.

**Current decision:** actual Architect **msg-architect-architect_scale_ir_1856**, operator18:55, REPLACES the1842 blanket one-scale/failing-test order. Deliberate framing/scale changes are legitimate story choices when declared in the IR with their reason. Undeclared default is consistent relative size across a row; this Lucy row should show the three at the same size. Unexplained difference is the fault. Deliberate close-up cropping must be explicit; crop/prop-over-character/text-on-edge remain faults outside the declared intent. Face/text limits stay unchanged. **All post/Foundation renders remain held** pending external story advice. Earlier r10 fixed-scale test proposals and owning compatibility review are historical on that point; no such source/test was implemented.

## Can the current IR carry it?

**Partly. It already carries semantic intent and reasons, plus independently computed geometry; it lacks a typed, preserved binding between editorial framing/scale intent and the resolved per-panel result.**

| Layer | Supported now, observed in source | Missing for1856 |
|---|---|---|
| Frozen story package | StorySceneDraft has shotIntent and visualIntent; StoryVisualComposition has composition reason, per-character pose/expression/reason and camera movement | Explicit editorial shot/scale relationship/default-row/crop intent and its reason |
| Lowering/source receipt | lowerComicScenes bindings.visualSelection spreads the composition and selected characters, so their reasons survive in StorySourceReceipt outputs | Bind those reasons to the final per-panel framing and record whether the decision was authored or defaulted |
| Strict static protocol | CharacterRef supports size sm/md/lg, lane, x, pose/expression; slide camera supports movement/static | No editorial framing/reason/crop fields; strict Panel/Character schemas reject arbitrary new keys |
| Normal plan | planProtocolCarousel returns framing, rigHeads and c3Repairs before painting; CharacterAdapter checks planned numeric size/camera against actual | Editorial decision must constrain that result; current s/dy/shot/bound are fit calculations, not story reasons |
| Pre-render review | Existing story package/source bindings can be read without rendering; existing source receipt has comicGeometryPreview | One readable projection showing declared/default framing, story reason, resolved actor scales/crop and conflicts before paint |

Important audit correction: my first mail overstated loss of structured reasons. `comicVisualSelection` returns `{...composition, characters: selections}` and each selection spreads its authored entry. Composition/per-character reasons DO survive in bindings/sidecar. They are absent from the strict panel's actual framing contract, not globally lost. The initial statement was corrected to Architect and DuckTyper before this record.

## Concrete gaps and change boundaries

- `packages/cli/src/ops/story-source.ts` currently emits **size:"sm" unconditionally** in lowerComicScenes, even though stageShot has a purpose-driven proposal. Pose/expression survive; the staged size does not. Merely adding a reason beside this assignment would not give editorial control over actual scale.
- `packages/cli/src/ops/story-layout.ts` may change lane/x/size through finite fit candidates. Its layoutAdmission records a solver refusal and some positional changes; that reason is a technical failure explanation, not why the story calls for a close-up. A fit repair must not silently replace an editorially declared decision.
- Current render `rigHead.charSizePx/cameraScale` and camera `s/dy/shot/bound` can truthfully describe a numerically fitted result while the editorial setup is wrong. Per-reference checkFraming does not establish narrative justification or row consistency.
- The screenwriter's camera enum and static slide camera field describe movement, not a complete full/medium/close-up editorial shot or authorised crop. A string saying push-in is insufficient to declare which actor/part should be cropped and why.
- Current `cast-scale.json` is explicitly PROPOSED/NOT WIRED and its test confirms that status. Do not silently install2.24/1.89/1.6 ratios. The1856 intent/roundtrip contract can be authored without treating adoption of those historical numbers as a new universal wait.

## Proposed finite contract for normal owning review

Extend the **existing semantic composition decision, source bindings and normal plan**, rather than introducing another story/IR system. Keep authored intent separate from computed geometry:

1. **Authored/default intent:** panel/row scope, focus actor or subject, intended shot/framing, intended relative actor emphasis/size, and narrative reason. An omitted declaration resolves visibly to the existing relative-row default; it must not remain an invisible camera heuristic. For Lucy the declared/default row intent is the same size, not an unexplained tiny Rod.
2. **Scoped crop intent:** explicitly identify a deliberate close-up, its subject and expected cropped extent/edge, with the story reason. A prose reason or camera label alone must not disable guards. The exception applies only to the declared intentional crop; it is not a blanket waiver for props hiding actors, touching lettering or reduced face/text limits. Precise exception vocabulary and shared-schema location remain under owning review.
3. **Resolved result:** retain the normal planner's actual per-panel transforms, canonical actor basis and projected bounds alongside the source intent and decision provenance. Bind these to the frozen story/source identity in the existing source/preflight receipt. Another seat can then compare what was asked for, what defaulted and what the engine will paint before any browser runs.
4. **Fit/review behavior:** allow a declared, reasoned close-up; refuse unexplained row drift or a solver repair that contradicts the declaration. A necessary editorial change returns an inspectable proposed source/IR change for story review. It must not be invented after approval or hidden by an automatic camera pullback. Existing approval rules apply; no new blanket human/council gate is introduced by this proposal.

This is a contract proposal, NOT a shipped schema or an executed normal production path. The current IR can expose its existing intent and computed plan today through maintained APIs, but the complete1856 end-to-end semantic binding still needs source changes and normal qualification.

**Replacement regression cases:** undeclared intent resolves to an explicit consistent-row default; reasoned close-up scale/crop is admitted; unexplained size drift is refused; composition/per-actor reasons survive package→source→preflight serialisation; computed fit cannot silently override intent; resolved framing differing from the frozen reviewed plan refuses. Test declared crop scope separately from accidental truncation/occlusion/lettering contact. Do NOT add the retired test that rejects every scale difference. Source-only contracts/unit tests may proceed through normal review; content browser/render validation remains held.

## Retained evidence and responsibilities

The exact prior tiny-Rod cause remains valid: full-body constraint pulled only his camera1.75→1.34, effective contain-square326.75643→250.202066 (-23.43%), with other actors unchanged. That is an unexplained setup in this story, not proof that all intentional close-ups are wrong. Actual f99 observation remains uncalibrated: Rod781outside pixels/full paint bottom759 vs panel750 while normal model projects749.187. No guessed margin/tolerance or picture acceptance is introduced.

There are18 audited baked library poses; exact supported action/drawing inventory remains distinct from semantic intent. DTAC confirms rig/pose/articulation ownership, no active drawing commission and no overlap with Comic. Generic reading assets exist but exact action/consumer/prop/art-kind compatibility is unproven. DuckTyper is architectural receiver; Comic retains the corrected framing audit/source claim. ProfRod owns the full story/article packet for external advice. No new art has been commissioned.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
|1856 correction | Applied; old fixed-scale test retired | Actual Architect message; DuckTyper ans_39b26730f9a8a319 agrees supersession | Keep all subsequent implementation/tests intent-aware | Comic/DuckTyper |
| IR capability audit | Source-grounded answer delivered before19:15 | Eleven pinned source files; supported/missing table above | Normal review of finite shared contract and preservation path | Comic author; DuckTyper |
| Editorial IR implementation | Proposed; no code/test claim | Exact lowering/strict-schema/fit gaps | Author reviewed schema/lowering/preflight increment and regression tests | Comic/DuckTyper |
| Content rendering | Intentionally held; all previous jobs terminal | Actual1856 direction; ProfRod advisor-first receiving | External story advice and explicit art resumption | ProfRod/Architect/advisor |

**Dependency actions:** Architect answered in ans_d1a08bf3c34a2a42 and received supported-now/gap answer **dtcs-engine1856-current-ir-supported-and-gap-20261030**, followed by the sidecar-reason correction. DuckTyper received **dtcs-engine1856-existing-visualselection-reasons-and-lowering-gap-20261030** for normal review; it is independently auditing existing contracts, with no competing edit or IR fork. Ledger was notified that carrier1744's older records must remain historical on the fixed-scale rule. No design/source approval is inferred from identity RECCHK.

**Next:** receive corrected owning IR review, freeze the shared semantic/default/crop shape and exact parser/lowering/plan/receipt paths, then author the finite source-only increment with the replacement tests. **Continuation:** existing Messenger receiving hook for the owning review; no author product process or timer exists. Render hold remains intentional, not a reason to stop permitted source review.

[Historical1842 detailed plan, superseded ONLY where1856 changes fixed scale/exception handling](https://github.com/matorclawson/org-zeroemployeeorg/blob/f2381f10e01db2d0ed00804274bafc1030f7c0aa/projects/dt-animationstudio/evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/2026-10-30-engine-visual-cause-and-review-plan-r10.md). Earlier records/source/creative approval distinctions remain. This current amendment replaces the fixed-scale recommendation in that plan and its compact checkpoint; exact cause, pose inventory and unresolved crop finding are preserved.
