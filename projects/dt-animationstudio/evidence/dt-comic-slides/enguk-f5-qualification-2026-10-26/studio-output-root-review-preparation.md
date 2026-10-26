# Studio output-root compatibility review preparation

sow: dt-comic-slides-SOW-01

Status: source inspection/reproduction input; the HUD repair candidate has been requested and has not been reviewed here. No implementation edits or new tests were run for this note.

Observed on exact949a: normal full make verify passed the static120 inputs, lint, typechecks, workspace tests and Compose unit tests, then compose-fixture-smoke failed at apps/studio-web/src/server/library.ts:105. LibraryIndex.start joins paths.mediaRoot with renders and attempts mkdir, despite SA_OUTPUT_ROOT being configured and SA_MEDIA_ROOT being intentionally read-only. This code is outside the six-file F5 credit delta. A base-head runtime pair has not been executed; the HUD owner separately reported the same EACCES and an existing two-path repair.

Current source seams needing explicit review:

- LibraryIndex.start creates and watches a render directory from mediaRoot directly. Generated render creation and observation must follow the existing named output-root resolver, preserving read-only input permissions.
- StudioPaths.mediaRoot documents the input vault identity; LibraryIndex also checks materialized voice references through it. These consumers have mixed input/output domains. A global reassignment of mediaRoot would need a separate compatibility argument and must not silently change input-library semantics.
- episodeRenderDir reinlines mediaRoot/renders/episodes, while latestEpisodeRunDir already calls the shared latestRunDir resolver. Read-side directory selection must agree with the producer and configured output root.
- LibraryIndex renders discovery already uses shared listRunArtifacts, but retains a manually joined legacy flat fallback. Preserve the documented legacy behavior rather than masking the new failure with a writable input vault.

Meaningful validation offered after the exclusive ENG window and candidate binding:

1. Start the actual Studio/Compose smoke with the same read-only120 input closure and a separate owned output root. Creation/writes belong to outputs; input bytes and modes remain unchanged.
2. Produce a minimal generated-render fixture in the configured output root and verify discovery plus the normal distribution/read-side lookup resolve the same run.
3. Retain legacy behavior with SA_OUTPUT_ROOT unset and a writable legacy media fixture, and preserve safe absent-root behavior.
4. Check actual output-file discovery/rescan behavior, rather than only asserting a path string or mocking the implementation.

Receiving/ownership: existing HUD author and DuckTyper maintainer; exact patch/base/hash/review owner requested in msg-dt-comic-slides-maintainer-comic01-receive-existing-studio-output-root-repair-20261026. No competing implementation claimed. Baseline repair remains its owning PR and independent review path; F5 is not expanded with an unreviewed patch to claim a pass. No chmod, empty/substitute vault, skipped predicate, signal or Mac gate fallback.
