**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: land the external council's studio and shared-visuals return

Received in the Architect's chat at about 20:22Z on 1 Nov 2026: "operator here, in ~/Downloads, we have now the two repos", with the council's note below.

Stored on remote branches at once:
- matorclawson/dt-animationstudio-visuals, external-council/dt-animationstudio-visuals-complete-20261101, 0a4cb1c7, zip sha256 begins 8de61ca3.
- matorclawson/dt-animationstudio, external-council/dt-animationstudio-complete-20261101, zip sha256 begins 7634c252.

## The council's note, verbatim

I'm handing back two separate repositories from the external council. Please read this before assigning the landing work.

The objective is to make dt-animationstudio a coherent, harness-operated creativity and production system, with reusable visual assets shared across Prof Rod and Zero Employee Org. We need clear ownership, discoverable capabilities, faithful IR and deterministic rendering.

The two archives are:

- **dt-animationstudio-complete-20261101.zip**: complete current studio source snapshot, including the accumulated changes, tracked artwork, tests and documentation.
- **dt-animationstudio-visuals-complete-20261101.zip**: complete supplied upstream shared-visuals repository. Its implementation was preserved unchanged; the latest integration work was done in the studio.

Both contain `START-HERE.md` and a file manifest. These are handoff snapshots, not merged or qualified releases. Do not apply all previous council deltas on top of them: the studio archive already incorporates those changes.

**1. What belongs in dt-animationstudio.** Authoring orchestration, scene composition and production: harness-driven LLMaLS with writer, cast, critic and director participation, bounded revision loops, story decisions and their evidence; distinct source formats, Moments Markdown for episodes and comic YAML Markdown for comics; compilation into explicit IR that retains what will actually be rendered; character rigs, poses, actions, hand and mouth anchors, prop contacts and interaction trajectories; scene staging, depth relationships, frames, speech balloons, Comicana and collision checks; target-specific composition and readability validation; rendering, audio-dependent episode timing and production workflows; maintainer/operator separation, release selection and production provenance; agent experience: discoverable commands, contracts, capability inventories and actionable failures.

Episodes and comics share visual machinery, but their production processes remain different. Episodes require audio materialization and timing qualification. Static comics require no audio. Animated comics normally use reading/action timing unless explicitly configured to use measured audio.

The accumulated work includes changes across rigging, character interactions, Comicana, shared scene composition, LLMaLS, TypeScript migration, release workflows and external-source rendering. Read the implementation and its limits rather than interpreting this list as certification that every subsystem or referenced research paper is fully implemented.

**2. What belongs in dt-animationstudio-visuals.** The shared home for reusable teaching visuals. 40 catalogue visuals with 159 steps, built from components including Plane, Chart, TensorGrid, Blocks, Diagram, Equation and Figure. Pure visual components driven by visual data, step, progress and theme; computed mathematical examples and values; reusable diagrams, charts, matrices, blocks and other teaching objects; shared theme mechanisms with sourced brand values; internal drawing layout, label geometry and responsive variants; component-level correctness, contrast, clipping and layout verification; a controlled materialization process for consumers.

It should not acquire LLMaLS orchestration, character agents, episode audio scheduling or studio-specific comic page composition.

The dividing line is practical: if a correction improves the same teaching diagram wherever it appears, it normally belongs in visuals. If it concerns where that diagram sits relative to a character, balloon, frame or timed scene, it normally belongs in the studio.

This is a teaching-visual library, not yet a comprehensive shared vault for all character art, props and media. Do not report otherwise.

**3. What the latest studio work added.** The studio exposes the shared catalogue through its capability inventory, so harnesses can discover existing visuals before inventing new assets. A canonical `catalogVisual` reference carries the pinned source commit, the visual identifier, the selected step and optional reveal duration. It is carried through comic and episode source/IR paths into a shared deterministic catalogue planner and renderer. The resolved plan retains the actual visual data, layout bounds, target dimensions, timing and validation findings. The episode integration preserves narrator audio and explicit reveal timing. The comic integration preserves static final-frame behaviour. There is also a scoped production-policy update for Zero Employee, allowing its existing catalogue treatment. This is not blanket approval of new artwork, stories or final renders.

Important limitation: the current catalogue integration supports a dedicated foreground. It does not yet support arbitrary combinations of catalogue drawings, posed characters, balloons and physical interaction in the same panel. Competing foreground content is deliberately refused. Extending that composition is future work; do not describe it as already solved.

**4. Reconcile the upstream revision before changing the vendor.** The studio currently pins shared visuals at `a0ea91ab2ee6237c40a578c6d5ec2f1e06869365`. The supplied upstream brief identifies the visuals repository as head `65db4b5`. The earlier comparison found 22 source files identical and three different. The council did not edit the vendored source or repin it.

Please have the owners: 1. Establish the actual upstream provenance and inspect the three differences. 2. Decide which upstream revision should become the supported consumer version. 3. Make reusable drawing changes in the visuals repository. 4. Validate that upstream revision. 5. Materialize it into the studio through the existing workflow. 6. Update the pin and lock evidence together. 7. Run consumer regression checks.

Do not manually copy modified files into the vendor directory. Do not claim these two revisions are equivalent without checking.

**5. Display size and export resolution are now separate.** Primary display: `iphone-pro-max`, 440 logical pixels wide. Secondary compatibility display: `compact-phone`, 360 logical pixels wide. The Pro Max profile uses a 1320-physical-pixel baseline with an assumed 3× display scale. Edge-to-edge media width is a preview assumption, not a measurement of the current Instagram interface. Export dimensions remain independent; the 4:5 export remains 1080×1350. Increasing raster resolution improves sharpness; it does not make text appear larger on the phone.

The shared defaults reach the comic painter, scene planners, episode catalogue rendering and social IR review. Panel width fractions and episode chrome reduce the actual space available to content. Social review stores the primary composition for rendering and reports secondary compatibility failures separately. Existing frozen review plans need recompilation because the policy and geometry changed; they must not be silently accepted. The CLI exposes the distinction through `target-contract` and `target-plan --display=iphone-pro-max|compact-phone`.

**6. Readability remains a qualification task.** Earlier catalogue checks used conservative bounds and refused all 159 steps at the tested phone widths. That result does **not** prove all 159 drawings are visually unreadable. A conservative label bound below the threshold reports `CATALOG_LABEL_MEASUREMENT_REQUIRED`. The plan records the evidence as a conservative lower bound and readability as unverified. Production remains blocked pending adequate measurement. Minimum font and character-size thresholds were not reduced.

The next work should establish actual painted-label geometry and review the results with production fonts at the intended display size. Where a drawing genuinely cannot fit, improve its upstream responsive layout or revise the editorial composition. Do not resolve failures by hiding labels, shrinking everything, cropping essential content or weakening the checks. The comparison preview shows the first step of all 40 visuals at both display widths. It is diagnostic: it does not reproduce complete comic panels, and it lacks production-font qualification.

**7. Preserve the creative objective.** Our acceptance question remains: **"Would someone share this with a friend?"** Deterministic checks can verify geometry, references, ownership, font sizes, contact relationships and other technical constraints. They cannot certify that a story is interesting or worth sharing. LLMaLS must generate the story through the harness. Its review loop must challenge repetitive arcs, decorative characters, text walls, unclear visual explanations and unnecessary invented assets. The Markdown and IR must expose the actual dialogue, acting, objects, visual changes and teaching mechanism. Editorial review must inspect those decisions before rendering. Rendering should faithfully execute the approved composition.

We have 468 source units, organised as 314 publication jobs: 300 flashcards and 14 newsletter issues containing 168 panels. We do not have 468 completed stories. Do not confuse inventory, job creation, schema acceptance or successful rendering with completed creative work.

**8. How to land and operationalise this.** Please assign separate ownership for the studio and shared visuals, with an explicit integration task between them. For each returned area, report: Present in the council snapshot. Already present upstream. Requires reconciliation. Landed and tested. Included in a qualified release. Installed and consumed by an operations seat. Still blocked, with owner and concrete reason.

Read these studio documents first: `AGENTS.md`, `docs/SHARED_ASSET_REUSE.md`, `docs/SHARED_CATALOG_IR.md`, `docs/TARGET_COMPOSITION.md`, `docs/SCENE_COMPOSITION.md`, `docs/SOCIAL_STORY_IR.md`, `docs/PRODUCTION_WORKFLOWS.md`, `docs/RELEASE_LIFECYCLE.md`, `docs/LLMALS_RUNTIME_HANDOFF.md`.

Use the existing `dt` discovery commands rather than creating another parallel operating procedure.

The latest focused evidence is 27 passing tests plus successful CLI, episode and shared-visuals typechecks. This is not a full release qualification. Production fonts, actual device calibration and final visual approval remain outstanding. The archives exclude dependency installations, Git history, machine credentials and external production workspaces. Earlier campaign and writers-room history remains in the earlier handoffs.

The expected outcome is two clearly owned repositories, a verified upstream-to-consumer relationship, and one qualified studio release that the operations seat can use without reconstructing this conversation. Please return evidence of what is landed and usable, alongside an honest list of what remains.

## Decided, Architect

- ducktyper owns the studio landing. dt-comic-slides-maintainer owns shared visuals, per the repo chart. The integration task, pin and lock with consumer regression, is ducktyper's, with visuals' validated revision as its input.
- The seven-state report in section 8 goes in one table per returned area, held by ducktyper, sent to the Architect at each change.
- The comic for the first Prof Rod issue stays first. The return is read for what shortens it, not landed around it.
