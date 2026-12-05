---
name: Phase 9 Integration
overview: Update `cursor/compose-phase-9-hardening` with `origin/main`, preserve all Phase 9 behavior, fix the reproducible Playwright version/provisioning gap in `make verify-full`, and validate the consolidated branch without merging or pushing to main.
todos:
  - id: integrate-history
    content: Preserve local generated drift, merge origin/main, resolve conflicts semantically, and verify all listed stream content is already present without merging stale duplicate tips.
    status: completed
  - id: fix-browser-bootstrap
    content: Unify Playwright resolution, align make install/verify-full with headless-shell provisioning, and correct stale CLI guidance.
    status: completed
  - id: regenerate-state
    content: Reconcile the lockfile and regenerate capability census from the fully merged command surface.
    status: completed
  - id: verify-phase9
    content: Run focused Compose/whisper/HUD/CLI checks, doctor checks, make verify-full, and governance verification; confirm final ancestry and clean status.
    status: completed
isProject: false
---

# Phase 9 Integration Plan

## 1. Protect local state and integrate upstream history
- Preserve the timestamp-only unstaged drift in [`CAPABILITIES.md`](CAPABILITIES.md) and [`capabilities.generated.json`](capabilities.generated.json), then merge `origin/main` into `cursor/compose-phase-9-hardening` with a merge commit.
- Resolve the forecasted conflicts by combining both branches’ intent:
  - [`.env.example`](.env.example): retain Phase 9’s tldraw configuration and main’s current media/runtime settings.
  - [`apps/studio-web/src/app/vite.config.ts`](apps/studio-web/src/app/vite.config.ts): retain Phase 9’s Studio/tldraw behavior while adopting main’s centralized media-root resolution.
  - [`packages/covers/src/coverFrame/palette/castCoverage.test.ts`](packages/covers/src/coverFrame/palette/castCoverage.test.ts): preserve the latest main test semantics and any still-relevant Phase 9 compatibility adjustment.
  - [`CAPABILITIES.md`](CAPABILITIES.md) and [`capabilities.generated.json`](capabilities.generated.json): defer generated conflicts to a clean regeneration after all merges.
- Do not separately merge any listed stream tip. Nine tips are ancestors of main; the two hash-unique tips are stale duplicates whose patches already landed on main under replacement commits:
  - `episode-whisper-bubble-text-fix`: main contains equivalent fix/capability commits `c19df7481` and `c5f2817b5`.
  - `hud-shorts-brand-and-safearea`: main contains patch-equivalent commit `092494363`.
  Merging either stale tip would risk reintroducing older surrounding code. Verify the expected whisper, HUD brand, and safe-area files/gates after the main merge instead.

## 2. Repair the actual `verify-full` failure
- Treat the `episode-materializer` stderr lines as intentional negative-path test diagnostics; they are not the failing gate.
- Eliminate the concrete version split: `@sa/image` currently resolves Playwright 1.60.0/browser revision 1223 while [`apps/studio-web/package.json`](apps/studio-web/package.json) resolves 1.62.1/revision 1234. Align the root, Studio, and [`packages/image/package.json`](packages/image/package.json) dependency/override contract to one Playwright version and regenerate the lockfile.
- Fix the bootstrap mismatch in [`Makefile`](Makefile): `verify-full` calls `make install`, but that path only runs `npm install`, while the existing `dt install` contract installs Chromium headless shell. Make the Makefile install/provision path install `chromium --only-shell` after dependencies so it provisions the same unified Playwright revision used by Compose.
- Correct the stale Compose command guidance in [`packages/cli/src/commands/gates.ts`](packages/cli/src/commands/gates.ts) to point to the supported browser bootstrap command (`dt install`) rather than the nonexistent `dt playwright-install` command.
- Remove or correct the inert `postinstall:playwright` script in [`packages/image/package.json`](packages/image/package.json), which npm does not execute automatically and currently requests the wrong full-browser install.
- Keep browser downloading out of the smoke test itself; [`apps/studio-web/scripts/compose-fixture-smoke.mjs`](apps/studio-web/scripts/compose-fixture-smoke.mjs) remains a deterministic gate and reports setup failures clearly.

## 3. Reconcile generated dependency and capability state
- Run the repository install/lockfile workflow after the merge so [`package-lock.json`](package-lock.json) reflects one Playwright resolution plus the combined tldraw, render-cli, whisper-gate, and current-main dependency graph.
- Regenerate [`CAPABILITIES.md`](CAPABILITIES.md) and [`capabilities.generated.json`](capabilities.generated.json) from the consolidated command/Makefile surface, preserving the user’s requested regeneration workflow rather than retaining stale timestamps or worktree paths.
- Confirm the worktree contains no temporary Compose persistence fixture or unrelated generated/cache output.

## 4. Validate the consolidated Phase 9 branch
- Run focused checks first: Compose unit/type/lint/browser matrix (`dt composition-verify`), whisper-bubble text gate, HUD safe-area tests, CLI tests/typecheck, and capability consistency.
- Run `dt doctor` to prove the exact Playwright headless-shell binary launches.
- Run `make verify-full` as the end-to-end acceptance gate; investigate and fix any new integration regressions rather than bypassing them.
- Run the required governance verification (`zeo doctor` and `zeo` on changed paths or the repository’s equivalent) and inspect final branch ancestry/status to confirm Phase 9 contains main, all listed stream patches are represented through main’s integrated commits, the stale duplicate tips were not merged, and no merge into main occurred.
- Leave the completed branch local and unpushed unless separately requested.