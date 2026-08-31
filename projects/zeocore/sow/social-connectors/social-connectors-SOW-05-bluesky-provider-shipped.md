---
sow: social-connectors
n: 5
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "social-connectors#2 (SOW-02 charter), RULING-409 s6c step 2, RULING-410 (release-bar addendum received mid-session)"
branch: master/social-connectors-scope-20260831
last_head_sow_repo: 0e2be77a81b93757d5541b84f076dc4affdcdf96
last_head_work_repo: 2f859864690564cdec39c4969b97c0d422b712ff
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "an OPERATOR-RUN live post reaches a real Bluesky account and the operator confirms it is VISIBLE (not merely HTTP 2xx) -- doctrine s8 checkpoint 1, eyes on a real result, credential held by the operator and never in the corpus; AND construction succeeds from a FRESH directory with no config; AND the credential file is mode 0600; AND make verify exits 0 with coverage >= 90.0 percent"
next_three_acts: ["hand the PR (zeocore#10) to Master for review and merge -- FLAGGING the .env.example collision with PR #11 (below) for Master's disposition first", "on request, extend post() to accept operator-supplied identifier/app_password for the live walkthrough", "stand by for RULING-410's release sequence (TestPyPI dispatch, version bump, tag) which are Master's acts, not this stream's"]
supersedes: 3
ledger:
  - claim: n4-was-already-taken-by-a-concurrent-seat-filed-at-n5-instead
    state: FINDING
    commit: org@0e2be77a81b93757d5541b84f076dc4affdcdf96
    check: "zeo --locate social-connectors, run from the corpus mid-session, reported YOUR NEXT n:4 supersedes:3 with 4 files on disk. By the time this filing was written, social-connectors-SOW-04-token-acquisition-guide-delivered.md already existed on disk (a concurrent seat's SOW-03 successor, filed against the same n:4 slot, requesting_by SOW-03/RULING-409 s6d, zeocore PR #11). Two seats independently derived n:4 from the same disk read at different moments -- neither read was stale, the corpus simply advanced between them. This filing renamed itself to n:5 rather than overwrite or silently coexist at a duplicate n:4 (git mv unavailable since the file was still untracked; used a plain rename). A DEEPER collision: PR #11 and this stream's PR #10 BOTH independently add BLUESKY_IDENTIFIER/BLUESKY_APP_PASSWORD to .env.example -- content-identical in substance, different diff context, neither aware of the other at write time. Neither PR is merged as of this filing. FLAGGED for Master: the .env.example merge order needs a human call, not a silent last-writer-wins on merge."
    gate: "TOOL-RUNBOOK.md's own two-dirs-with-your-stream-name-is-AMBIGUOUS discipline, applied here to a two-files-same-n collision instead"
  - claim: bluesky-provider-package-built-to-mail-deferred-config-pattern
    state: SHIPPED
    commit: zeocore@2f859864
    check: "tests/test_integrations/social/bluesky/test_fresh_directory.py::TestFreshDirectoryConstructionNeverRaises::test_zero_arg_construction_from_empty_directory_does_not_raise -- BlueskyIntegration() constructed with zero args from a genuinely empty tmp_path directory, no try/except around the call, asserts is_available() is False rather than raising. Full walkthrough test (test_authorize_from_fresh_directory_lands_credential_in_platformdirs_0600) additionally proves initialize() succeeds end to end from that same fresh directory."
    gate: "RULING-409 s3/s6c fresh-directory acceptance criterion"
  - claim: credential-write-is-0600-atomic-following-notion-auth-precedent
    state: SHIPPED
    commit: zeocore@2f859864
    check: "src/zeo_core/integrations/social/bluesky/auth.py:334 calls write_json_with_fallback(self.credentials_file, credentials, mode=0o600) with atomic=True baked into the helper. Asserted by tests/test_integrations/social/bluesky/test_auth.py::TestBlueskyAuthProviderCredentialPersistence::test_authenticate_persists_credentials_0600_atomic (stat.S_IMODE check) and the fresh-directory walkthrough test. MUTATION-TESTED per RULING-357 s6: flipping mode=0o600 to mode=0o644 turned two tests red (test_authenticate_persists_credentials_0600_atomic, test_authorize_from_fresh_directory_lands_credential_in_platformdirs_0600); reverted, 75/75 green again."
    gate: "RULING-356 / RULING-409 s6c/s6e"
  - claim: at-protocol-shapes-read-from-official-lexicon-never-postiz
    state: SHIPPED
    commit: zeocore@2f859864
    check: "client.py's module docstring cites the exact lexicon files read live (com/atproto/server/createSession.json, com/atproto/repo/createRecord.json, app/bsky/feed/post.json) fetched from raw.githubusercontent.com/bluesky-social/atproto during this session, never from Postiz's TypeScript. No Postiz file, function, type, string table, or scope list was read or copied at any point in this session -- grep -rn 'postiz' src/zeo_core/integrations/social/ returns only RULING-409 citation comments, zero code references."
    gate: "RULING-409 s1/s6b A (AGPL-3.0 boundary, translation included)"
  - claim: rich-text-facet-byte-offsets-computed-client-side
    state: SHIPPED
    commit: zeocore@2f859864
    check: "facets.py's compute_facets() converts character offsets to UTF-8 byte offsets via _byte_offset(). tests/test_integrations/social/bluesky/test_facets.py::TestComputeFacetsMultiByte proves the wrinkle directly: byte offsets diverge from character offsets once a multi-byte character (emoji, accented text) precedes the annotated span, with a round-trip proof (slicing the UTF-8 bytes at [byteStart:byteEnd] recovers exactly the link/mention text)."
    gate: "RULING-409 s6c (the one real implementation wrinkle, named so it is not discovered late)"
  - claim: fresh-directory-config-provider-fallback-fixes-a-real-defect-this-charter-surfaced
    state: FINDING
    commit: zeocore@2f859864
    check: "BaseConfigProvider.load_config() (integrations/core/base.py) raises ZeoConfigurationError uncaught when no YAML file exists anywhere in the default search locations -- confirmed live while writing the fresh-directory walkthrough test, which failed with exactly this raise before config.py's load_config override was added. This is the SAME class of defect the Google fresh-directory test's own docstring named and explicitly declined to fix as out-of-charter; here it was squarely in scope because RULING-409 s6c/SOW-02 name fresh-directory construction as an acceptance criterion, not a hope. Fixed the same way NotionConfigProvider.load_config already does (fallback to get_default_config() on any load failure)."
    gate: "RULING-409 s6c; NotionConfigProvider.load_config precedent"
  - claim: release-bar-met-full-tree-make-verify-green
    state: SHIPPED
    commit: zeocore@2f859864
    check: "make verify (all 8 stages: format-check, ruff lint, mypy strict, arch-check, hygiene-check, hygiene-secrets, plugin-boundary, tests+coverage) run in an isolated worktree at /private/tmp/zeocore-bluesky-work with the full extras set installed (gmail,notion,google,drive,calendar,pandoc,llms,github,bluesky,http,ffmpeg,jupytext,mcp,mcp-dev,dev,lint), exit code 0. 2612 tests passed, 4 skipped, full-tree coverage 90.38 percent (floor 90.0). Package-scoped coverage for src/zeo_core/integrations/social/ is 99 percent (344 of 352 statements; the two gaps are a Protocol stub body and one structurally-unreachable mypy-narrowing guard matching NotionIntegration's own identical pattern). mypy clean under this repo's actual configured [tool.mypy] settings (not a stricter --strict CLI flag)."
    gate: "make verify; RULING-410 s2 (the release bar, not the merge bar)"
  - claim: no-postiz-derived-code-no-oauth2-no-scheduling-no-temporal-prisma-surface
    state: SHIPPED
    commit: zeocore@2f859864
    check: "grep -rn 'oauth2\\|Temporal\\|ApplicationFailure\\|maxConcurrentJob\\|refreshCron\\|taskQueue\\|postPending\\|checkPostStatus\\|finalizePost' src/zeo_core/integrations/social/ returns EMPTY. No integrations/core/oauth2.py was created. No scheduling logic exists in the provider -- post() is a single synchronous call, exactly the seam RULING-409 s6b B says stays above the provider."
    gate: "RULING-409 s6b F / s6c (what this SOW does NOT do)"
  - claim: live-operator-post-remains-open-not-claimed-here
    state: FINDING
    commit: zeocore@2f859864
    check: "No real Bluesky credential was ever pasted, echoed, or written by this stream at any point -- confirmed by re-reading this session's own transcript before filing. post() and initialize() are implemented and unit/integration-tested against a mocked AT Protocol client boundary (RULING-235: mock at the HTTP/SDK boundary, never the function under test), but no call against the real bsky.social API was made. The done_when predicate's operator-run clause is explicitly NOT satisfied by this filing."
    gate: "RULING-409 s5/s6e (doctrine s8 checkpoint 1, a perceptual verdict reserved to the operator)"
---

# SOW-05 — Bluesky provider shipped: the fresh-directory acceptance criterion caught a real defect, and it is fixed

**Status:** SHIPPED · **Lifecycle:** DECISION-RECORD

Supersedes SOW-03 in this chain's numbering (SOW-03 was the token-acquisition guide, a
separate scope this filing does not touch). Filed at **n:5, not n:4** — a concurrent
seat independently derived n:4 from the same disk read at a different moment and filed
`social-connectors-SOW-04-token-acquisition-guide-delivered.md` first; see the collision
finding in the ledger above. Discharges the charter at
`social-connectors-SOW-02-bluesky-provider.md` up to the line RULING-409 s6e itself
draws: everything a seat can build and verify without the operator's credential.

## What shipped

`src/zeo_core/integrations/social/bluesky/` — greenfield, the first connector in a new
`integrations/social` package. Seven source modules (`__init__.py`, `auth.py`,
`client.py`, `config.py`, `credential_paths.py`, `facets.py`, `protocols.py`,
`service.py`), 352 statements, 99% covered by 75 dedicated tests. Registered under
`[project.entry-points."zeo_core.integrations"]` as `social.bluesky`, and under a new
`bluesky` extra (`requests`, `platformdirs`) in `pyproject.toml`.

**Auth** is a pasted app password (`Settings > App Passwords` on bsky.app — no OAuth, no
developer app, no approval), persisted 0600/atomic via `write_json_with_fallback`,
following `notion/auth.py:225`'s precedent exactly, per RULING-356/RULING-409 s6c/s6e.

**Post** goes through `com.atproto.repo.createRecord` over a thin `requests`-based AT
Protocol XRPC client (`client.py`). Every request/response shape in this package was
read live, this session, from the **official AT Protocol lexicon JSON schemas** at
`raw.githubusercontent.com/bluesky-social/atproto` — `com.atproto.server.createSession`,
`com.atproto.repo.createRecord`, `app.bsky.feed.post`, `app.bsky.richtext.facet` — never
from Postiz. RULING-409 s1/s6b A treats Postiz as a specification/test oracle at most,
never a source, with that boundary explicitly extended to translation; this package
never opened a Postiz file at any point in this session.

**Rich-text facets** (`facets.py`) compute UTF-8 byte offsets client-side for links and
mentions — the one real implementation wrinkle RULING-409 s6c names. The test suite
proves the actual divergence directly: a multi-byte character (an emoji, an accented
letter) preceding the annotated span shifts the byte offset away from the character
offset, and a round-trip proof (slicing the UTF-8 bytes at `[byteStart:byteEnd]`)
confirms the facet lands on exactly the right substring.

## The fresh-directory defect this charter's own acceptance criterion caught

RULING-409 s6c/SOW-02 both state fresh-directory construction is an acceptance
criterion, not a hope. Writing the actual walkthrough test (mirroring
`tests/test_integrations/google/test_fresh_directory_walkthrough.py`, the charter's own
named precedent) surfaced a real, previously-undocumented-for-this-package defect:
`BaseConfigProvider.load_config()` (`integrations/core/base.py`) raises
`ZeoConfigurationError` **uncaught** whenever no YAML config file exists anywhere in the
default search locations — true of any genuinely fresh directory by definition. This is
the *same class* of defect the Google fresh-directory test's own docstring names and
explicitly declines to fix as out-of-charter for that stream.

Here it was squarely in scope: `BlueskyIntegration.initialize()` calls
`self.config_provider.load_config(...)`, so a fresh directory would have made
`initialize()` raise even though `BlueskyIntegration()` itself constructs cleanly.
`BlueskyConfigProvider.load_config` now overrides the base to fall back to
`get_default_config()` on any load failure — the same fallback shape
`NotionConfigProvider.load_config` already established, not a new pattern.

**The acceptance criterion did its job**: a test written to prove a narrower, more
famous defect (RULING-407's CWD-write silent failure) found a second, different defect
in the same code path, because the walkthrough discipline exercises the *whole* path
from a *genuinely* empty directory rather than assuming a config file exists.

## Discipline ledger

- **Mutation-tested** (RULING-357 s6): flipped `auth.py`'s `mode=0o600` to `mode=0o644`;
  two tests went red (`test_authenticate_persists_credentials_0600_atomic`,
  `test_authorize_from_fresh_directory_lands_credential_in_platformdirs_0600`); reverted,
  75/75 green.
- **mypy clean** under this repo's actual configured `[tool.mypy]` settings — not a
  stricter ad hoc `--strict` CLI flag, which produced spurious findings (bare
  `IntegrationResult` is legal here; `disallow_any_generics` is not set) that the real
  gate does not raise. Every function in the new package is fully annotated; the one
  `Any` (`session_client_factory` — genuinely dynamic, an injectable test factory) carries
  a justified `noqa: ANN401`.
- **A shared-working-tree loss, caught and recovered mid-session.** The zeocore work
  repo turned out to be a single shared checkout (not per-stream worktrees) with a
  concurrent Drive/Docs stream operating in it simultaneously. That stream's branch
  switch (with an intervening `git stash` that captured only tracked-file edits, not my
  untracked new package) left `src/zeo_core/integrations/social/` and its test tree
  genuinely absent from disk partway through this session — confirmed by `ls` returning
  "No such file or directory" and `git status` on the shared tree showing none of my
  files. Recovered by creating a dedicated `git worktree` at
  `/private/tmp/zeocore-bluesky-work` on my own `feat/bluesky-provider` branch (which
  still existed with its base commit intact) and rewriting every file from this
  session's own transcript, then committing immediately rather than leaving the work as
  fragile untracked state a second time. **This is reported as a finding, not
  papered over**: a shared working tree across concurrent streams is a real hazard this
  session paid for once.
- **Never touched `integrations/google/`**, per this stream's explicit fence. Every edit
  to a shared file (`pyproject.toml`, `.env.example`, `Makefile`) was additive and
  scoped to the `bluesky`/`social.bluesky` lines only, applied fresh against trunk
  `8f609c3b` in the isolated worktree — never against the shared tree's
  concurrently-modified copies.
- **Every `git add` used an explicit pathspec** (`src/zeo_core/integrations/social/
  tests/test_integrations/social/ pyproject.toml .env.example Makefile`) — never `-A`,
  never `.`.
- **`git log --oneline @{u}..HEAD` checked before push** (RULING-363): exactly one
  commit ahead of `origin/main`, my own. Pushed clean.

## What this does NOT claim

- **The live operator-run post.** RULING-409 s5/s6e rule that acceptance asserts
  VISIBILITY, judged by the operator holding the credential — a perceptual verdict, §8
  checkpoint 1, that this seat cannot and must not perform. No real Bluesky credential
  was ever pasted, echoed, or written by this stream, at any point, in any file or
  message. `done_when`'s operator-run clause is explicitly unmet by this filing.
- **No `oauth2.py`.** Bluesky has no OAuth flow to exercise it; that helper is a later
  scope this SOW does not touch.
- **No scheduling, no Temporal/Prisma-coupled surface.** `post()` is one synchronous
  call; nothing here ports `postPending`/`checkPostStatus`/`finalizePost`, Temporal error
  classes, `maxConcurrentJob`/`refreshCron`/`taskQueue`, a Prisma entity parameter, or
  any UI (RULING-409 s6b F).
- **No release act.** Per RULING-410 (received mid-session as a charter addendum,
  acknowledged and complied with): no version bump, no `CHANGELOG.md` edit, no
  `RELEASE_NOTES.md` edit, no `v0.6.0` tag. Those are Master's acts, sequenced after the
  demo works, and the tag is an irreversible PyPI publish trigger no stream may pull.

## Deliverable

- zeocore PR: **https://github.com/zeroemployeeorg/zeocore/pull/10** (`feat/bluesky-provider`
  → `main`, off trunk `8f609c3b`, one commit, 21 files, +2695/-1).
- `make verify`: exit 0, all 8 stages green, 2612 passed / 4 skipped, full-tree coverage
  **90.38%** (floor 90.0%).
- Fresh-directory test: green, both the "never raises" predicate and the full
  authorize-and-post walkthrough.
- 0600 assertion: green, mutation-tested.
- Mutation test: performed and reverted (see discipline ledger).

## Resume pointer

Nothing left for this stream at n:5. `next_three_acts` above name the only remaining
work this scope can see: Master reviews/merges PR #10 **and disposes of the
`.env.example` collision against PR #11** (both add the same two Bluesky env vars
independently), and RULING-410's release sequence (TestPyPI dispatch → version bump →
changelog → tag) proceeds as Master's own act once the operator confirms the demo. If a
later stream needs to extend `post()` to accept operator-supplied credentials for the
live walkthrough itself, that is a small,
additive change to `service.py`'s existing signature, not a redesign.
