---
name: Compose Phase Five
overview: Complete the already-started Phase 5 persistence work in the Phase 4 worktree, close the CST/session correctness gaps, add acceptance coverage, and package the combined work as separate stacked Phase 4 and Phase 5 commits.
todos:
  - id: split-boundary
    content: Classify current changes and establish clean Phase 4/Phase 5 commit boundaries
    status: completed
  - id: fix-persistence
    content: Fix byte-preserving append, post-write session synchronization, and save-state UX
    status: completed
  - id: add-coverage
    content: Add real-compiler, byte-stability, conflict, rollback, and save-state tests
    status: completed
  - id: align-docs
    content: Align API contracts and persistence documentation with enforced behavior
    status: completed
  - id: verify-package
    content: Run repository gates and create stacked Phase 4 and Phase 5 commits
    status: completed
isProject: false
---

# Compose Phase 5 Completion

## 1. Establish the stacked commit boundary
- Keep working on `cursor/compose-phase-4-scene-builder`, but classify the current changes into Phase 4 scene-builder work and Phase 5 persistence work before staging.
- Exclude the unrelated timeout change in [`packages/covers/src/coverFrame/palette/castCoverage.test.ts`](packages/covers/src/coverFrame/palette/castCoverage.test.ts) from both commits.
- Commit the Phase 4 UI/catalog/creation foundation first, then layer the completed persistence changes as the Phase 5 commit.

## 2. Close persistence correctness gaps
- Update [`apps/studio-web/src/app/lib/moments.ts`](apps/studio-web/src/app/lib/moments.ts) so appending a moment preserves the exact bytes and formatting of existing moment nodes instead of stringifying the whole YAML document.
- Harden `applySave()` in [`apps/studio-web/src/app/hooks/useCompositionSession.ts`](apps/studio-web/src/app/hooks/useCompositionSession.ts): after a server-confirmed write, synchronize disk/working/accepted source even if client hydration fails, retain a recoverable saved state, and avoid stale-hash retries.
- Clarify the Review UI in [`apps/studio-web/src/app/components/ComposeInspector.tsx`](apps/studio-web/src/app/components/ComposeInspector.tsx): distinguish “Apply layout” from disk “Save,” surface unsaved/previewing/saving/saved/conflict/compile-error states, and report failed saves from [`ComposeWorkspace.tsx`](apps/studio-web/src/app/routes/ComposeWorkspace.tsx).
- Show preview diagnostics in [`ComposeMomentRail.tsx`](apps/studio-web/src/app/components/ComposeMomentRail.tsx), while preserving the in-memory draft on conflict or compile failure.

## 3. Complete Phase 5 acceptance coverage
- Extend [`apps/studio-web/tests/moments.test.ts`](apps/studio-web/tests/moments.test.ts) with exact byte-stability assertions for append and update, including unchanged sibling formatting and surrounding markdown.
- Extend [`apps/studio-web/tests/compose-source.test.ts`](apps/studio-web/tests/compose-source.test.ts) with real-compiler create/update/append round trips, invalid-preview behavior, stale-write/race protection, and rollback recovery.
- Add focused tests for save-state transitions and successful-write/client-refresh failure, extracting a small pure state helper if needed rather than adding a browser-test dependency solely for the hook.
- Extend the existing Compose browser smoke only where it can safely use temporary content: preview/apply state transitions, conflict feedback, and disk-byte restoration after the test.

## 4. Align contracts and documentation
- Keep the preview/apply HTTP contracts in [`apps/studio-web/src/shared/api.ts`](apps/studio-web/src/shared/api.ts) and [`apps/studio-web/src/server/api.ts`](apps/studio-web/src/server/api.ts) explicit about create versus update, expected hashes, diagnostics, and status codes.
- Update [`docs/COMPOSITION_CANVAS.md`](docs/COMPOSITION_CANVAS.md) and [`docs/MOMENT_FORMAT_SPEC.md`](docs/MOMENT_FORMAT_SPEC.md) to describe exact save semantics and only claim coverage actually enforced by tests.

## 5. Verify and package
- Run focused Studio tests/typecheck and Compose smoke first, then `npx dt agent-smoke` and the mandatory full `npx dt verify`/`make verify` gate.
- Produce two reviewable commits in order: Phase 4 scene-builder/creation flow, then Phase 5 conflict-safe source persistence and its acceptance evidence.
- Confirm the worktree is clean and summarize any remaining non-blocking registry warnings separately.