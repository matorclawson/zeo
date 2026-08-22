---
project: ducktyper
sow: sa-media-restructure
rev: a
n: 7
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
supersedes: sa-media-restructure-SOW-6-phase3-remaining-migration-source-diagnostics-cast-art-chiptune.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "Operator handover 2026-08-22: build RULING-358's two chartered SA_Media tails and verify the operator-visible behavior"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/ducktyper-master-session-20260822
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-work-session-20260822
branch: codex/2026-08-22-session
last_host: rodbot
last_head_sow_repo: (this file's own commit)
last_head_work_repo: d9c44d4a
resolved_by: "ruling: RULING-358"
done_when: "RULING-358's two chartered tails are built and verified: dt doctor reports dangling publicDir vault links with the exact repair command, persisted pre-restructure music/sfx paths resolve at both Node preflight and Remotion browser boundaries with an observable migration warning, and a whole-system recheck routes cast-art staging to the real post-restructure directory -> ACHIEVED; see ledger."
restaufwand: "No engineering work remains under RULING-358. Operator-owned cleanup remains deliberately outside this closeout: delete viz-harness/, delete test-fixtures/test-video-1s.mp4, and decide the home of archives/."
ledger:
  - claim: doctor-vault-link-tail-closed-with-exact-remediation
    state: SHIPPED
    commit: "ducktyper@5684abc1"
    check: >-
      Direct source archaeology found that packages/cli/src/ops/media/vault-links.ts and
      packages/cli/src/commands/meta.ts already checked every publicDir vault link, including
      dangling symlinks, before RULING-358. The remaining behavioral defect was the advice:
      checkVaultLink() always prescribed `dt link-media`, including for the separately managed
      fonts link. The shipped fix selects `dt link-fonts` for fonts and `dt link-media` for all
      other vault links. Regression coverage constructs real dangling music and fonts symlinks
      and asserts the exact respective command, including a negative assertion that the fonts
      diagnostic does not mention link-media. `npx dt doctor` on the provisioned session
      worktree completed green, resolving all public vault links and verifying 79 font faces
      against $SA_MEDIA_ROOT/source/fonts.
    gate: "npm test --workspace=@ducktyper/cli -- --run tests/vault-links.test.ts (6/6); npm run typecheck and lint:ci for @ducktyper/cli; full npx dt verify"
  - claim: persisted-music-sfx-compatibility-resolver-shipped
    state: SHIPPED
    commit: "ducktyper@5684abc1"
    check: >-
      @sa/render-cli now exposes normalizeManifestMediaPath() and
      resolveManifestMediaPath(). Persisted `music/...` and `sfx/...` values map to
      `source/music-library/...` and `source/sfx-library/...`; absolute and unrelated paths
      retain prior behavior; every legacy conversion emits `[sa-media compat]` with an
      instruction to regenerate the owning artifact. joinMediaRoot consumers inherit the
      compatibility behavior. Tests use real persisted shapes from the 970 fixture:
      `music/library/02 - Title Theme.mp3` and
      `sfx/library/digital-audio/pepSound1.ogg`, not invented placeholder taxonomy.
    gate: "npm test --workspace=@sa/render-cli -- --run src/media-paths.snapshot.test.mjs (56/56); lint:ci clean; full npx dt verify"
  - claim: renderer-and-preflight-boundaries-proven-not-just-filesystem-helper
    state: SHIPPED
    commit: "ducktyper@5684abc1"
    check: >-
      A whole-path re-check found that a Node-only absolute resolver was insufficient:
      MusicDispatcher prefixes persisted music with `media/`, while SfxDispatcher passes its
      IR path directly, and Remotion serves the vault through public/media -> $SA_MEDIA_ROOT.
      The shipped browser-safe resolvePublicAudioPath() therefore maps both legacy forms
      (`music/...`, `media/music/...`, `sfx/...`) and current source-tier forms to
      `media/source/{music-library,sfx-library}/...`; SafeAudio applies it at the final
      staticFile boundary. preflight-audio applies the same taxonomy before checking the
      public symlink chain. Running preflight against the real
      970-fixture-sfx-package-resolve IR and real $SA_MEDIA_ROOT bytes emitted the migration
      warnings, found 4/4 required voice files and 3/3 optional music/SFX files, and exited 0.
    gate: "npm test --workspace=@sa/render-remotion (7/7); typecheck and lint:ci clean; real 970 IR preflight exit 0; full npx dt verify"
  - claim: post-closeout-whole-system-recheck-caught-and-fixed-cast-art-stale-path
    state: SHIPPED
    commit: "ducktyper@d9c44d4a"
    check: >-
      After the first closeout commit, the next stream's direct read found
      packages/cast-art-pipeline/src/core/stagingPath.ts still returned the retired
      $SA_MEDIA_ROOT/cast-art-staging path even though real bytes had moved to
      $SA_MEDIA_ROOT/cast-art/staging. Its own tests encoded the stale path and therefore
      passed falsely. Fixed stagingRoot() to route through @sa/render-cli's shared
      castArtStagingDir(), updated Track 1/2 cache tests and documentation, and proved the
      resolved path against the real public/media target: /Users/rodbot/Documents/SA_Media/
      cast-art/staging exists. This corrects SOW-6's inaccurate claim that ducktyper@02e988b7
      had already converted this call site; direct `git show` proves it had not.
    gate: "@sa/cast-art-pipeline 45/45 tests; package typecheck and lint:ci clean; real resolved path exists"
  - claim: full-repository-gate-green
    state: SHIPPED
    commit: "ducktyper@5684abc1"
    check: >-
      `npx dt verify` completed all six pre-push stages outside the filesystem sandbox:
      doctor, hygiene plus generated-contract checks, media-root-lint (1569 files, zero
      violations), repo-wide lint:ci, every workspace typecheck, every workspace test,
      Compose matrix and browser screenshot smoke, all viz-discovery audits, and variant
      coverage across 76 episode IRs. The three convention-only variant warnings are
      non-blocking and pre-existing. The first sandboxed attempt failed only because tsx was
      denied permission to open its local IPC socket; the identical escalated command passed.
    gate: "npx dt verify -> exit 0"
carry_forward:
  - "Operator-owned, gating nothing: delete viz-harness/ after the already-filed dead-code proof; delete test-fixtures/test-video-1s.mp4; decide where the 22G archives/ directory lives."
  - "Do not rewrite the persisted legacy fixture population merely to silence compatibility warnings. New writers already emit the source-tier shape; old artifacts remain readable and observable until naturally regenerated, per RULING-358."
---

# SA_Media restructure SOW-7 — RULING-358 tails closeout

RULING-358 is behaviorally complete across `ducktyper@5684abc1` and the corrective
`ducktyper@d9c44d4a`. This closeout does not inflate a
pre-existing partial feature into new work: the vault-link checker was already present, and
the session fixed its real remaining fonts-remediation defect. The music/SFX tail was absent
and is now built across the full consumer path—filesystem resolution, render preflight, and
Remotion's public URL boundary—with regression tests and a successful real-fixture read against
the restructured vault. A subsequent cross-stream read also caught and corrected one stale
cast-art staging resolver that the prior SOW had incorrectly reported as converted.

The operator-owned deletions and archives placement remain explicit decisions, but gate no
engineering and are not restaufwand under RULING-358.
