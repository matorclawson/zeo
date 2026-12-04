---
name: Compose Phase Four
overview: Build the Phase 4 scene-builder on a dedicated `cursor/compose-phase-4-scene-builder` worktree, and—per your choice—pull the full preview/hash/atomic source-save contract forward so new episodes, new moments, and edited scenes persist safely.
todos:
  - id: branch-foundation
    content: Provision the dedicated worktree, restore governance orientation, and repair the missing Phase 3 catalog module
    status: completed
  - id: creation-contract
    content: Implement compiler-valid episode-shell and new-moment source builders plus typed creation forms
    status: completed
  - id: safe-persistence
    content: Add preview, hash conflict checks, atomic apply, rollback, and session save states
    status: completed
  - id: inspector-shell
    content: Build the tabbed Scene, Cast, Set, Story, and Review inspector architecture
    status: completed
  - id: catalog-controls
    content: Wire canonical catalog-backed scene, character, asset, furniture, and audio controls to CompositionCommand
    status: completed
  - id: creation-ui
    content: Connect the new-episode wizard and moment-rail creation flow through preview/save/navigation
    status: completed
  - id: tests-docs-gates
    content: Add unit/integration/browser coverage, update docs, and run all repository gates
    status: completed
isProject: false
---

# Compose Phase 4 Scene Builder

## Scope and branch
- Provision a fresh worktree from `origin/main` on `cursor/compose-phase-4-scene-builder` using `dt worktree-provision`; do not modify `main`.
- Before coding, restore the required governance orientation (the current `zeo orient --json` is blocked by a missing Python `typer` dependency) and confirm the branch starts clean.
- Restore the accidentally absent [`apps/studio-web/src/server/catalog.ts`](apps/studio-web/src/server/catalog.ts) from the already-landed Phase 3 contract so `/api/catalog` and its existing tests are functional.

## Creation and authored-document lifecycle
- Extend [`apps/studio-web/src/app/lib/moments.ts`](apps/studio-web/src/app/lib/moments.ts) with CST-preserving helpers for a complete episode markdown shell and compiler-valid appended moments. Creation forms will collect canonical scene plus minimum speech/hold data rather than emitting today’s invalid empty-text shell.
- Add a guided `SceneCreationWizard` from [`apps/studio-web/src/app/routes/ComposeLanding.tsx`](apps/studio-web/src/app/routes/ComposeLanding.tsx): slug, title, pillar, cast, first scene, and minimum story metadata; validate slug uniqueness and catalog availability before previewing/creating.
- Add “New moment” to [`apps/studio-web/src/app/components/ComposeMomentRail.tsx`](apps/studio-web/src/app/components/ComposeMomentRail.tsx), using `nextMomentId`, inherited scene/cast defaults where valid, source preview, persistence, and navigation to `/compose/:slug/:momentId`.

## Safe source persistence pulled forward from Phase 5
- Introduce typed preview/apply payloads in [`apps/studio-web/src/shared/api.ts`](apps/studio-web/src/shared/api.ts), client calls in [`apps/studio-web/src/app/lib/api.ts`](apps/studio-web/src/app/lib/api.ts), and validated server routes in [`apps/studio-web/src/server/api.ts`](apps/studio-web/src/server/api.ts).
- Preview will return the resulting markdown/diff, compiler diagnostics, and expected disk hash without writing. Apply will recheck the hash, compile first, write through a same-directory temporary file plus atomic rename, recompile, and restore/delete on failure. New-file creation will reject existing slugs; existing-file updates will reject stale hashes.
- Extend [`apps/studio-web/src/server/drafts.ts`](apps/studio-web/src/server/drafts.ts) or a focused composition persistence module so the existing non-atomic `writeFile` path is not reused for Compose saves.
- Expand [`apps/studio-web/src/app/hooks/useCompositionSession.ts`](apps/studio-web/src/app/hooks/useCompositionSession.ts) to track disk hash, accepted/working source, preview state, saving/saved/conflict/error states, and last-good render. “Accept” remains draft-command acceptance; “Save” performs preview/apply and only clears persisted dirty state after successful recompile.

## Structured scene inspector
- Replace [`apps/studio-web/src/app/components/ComposeInspector.tsx`](apps/studio-web/src/app/components/ComposeInspector.tsx) with a tabbed shell using existing `Tabs`, `Field`, `Dialog`, and `DiffView` primitives:
  - `ScenePanel`: canonical scene, background, palette, camera, and aspect preview.
  - `CastPanel` plus `CharacterCatalog`: add/remove/reorder cast; select only real available variants; edit pose/action/position/size/facing for the selected character.
  - `SetPanel`: add/remove/reorder furniture, edit placement/size, retain per-band budgets and prop-pin controls.
  - `StoryPanel`: speech, voice-only, and hold forms with kind-specific required fields.
  - `ReviewPanel`: authored-command summary, compiler diagnostics, source diff, stale-write conflict, and explicit Preview/Save actions.
- Fetch the canonical catalog once through a small Compose query hook; use `CompositionCommand` for every scene mutation so all controls follow draft → CST source → compiler → render truth. Keep unsupported generated fields out of the UI and preserve unsupported YAML keys/comments.
- Use selected-object state and compact cards/collapsible advanced sections so only relevant controls are shown; disable unavailable assets and explain why.

## Tests, docs, and acceptance
- Extend [`packages/composition-canvas/tests/commands.test.ts`](packages/composition-canvas/tests/commands.test.ts) for inspector command combinations and minimum valid drafts.
- Extend [`apps/studio-web/tests/moments.test.ts`](apps/studio-web/tests/moments.test.ts), [`apps/studio-web/tests/catalog.test.ts`](apps/studio-web/tests/catalog.test.ts), and source/compile integration tests for: valid shell creation, append/inherit, all panel commands, byte stability outside changed nodes, source preview, stale-hash rejection, atomic apply, new-slug collision, and failed-compile recovery.
- Expand [`apps/studio-web/scripts/compose-fixture-smoke.mjs`](apps/studio-web/scripts/compose-fixture-smoke.mjs) with tab/layout checks, and add a source-backed test episode path for editable controls because fixture mode intentionally cannot dispatch source commands.
- Update [`docs/COMPOSITION_CANVAS.md`](docs/COMPOSITION_CANVAS.md) and [`docs/MOMENT_FORMAT_SPEC.md`](docs/MOMENT_FORMAT_SPEC.md) with creation, inspector, and save semantics.
- Verify with Compose package tests, Studio tests/typecheck, `make composition-roundtrip`, `make composition-compose-smoke`, `dt agent-smoke`, and finally `dt verify`; commit only after the full gate passes.