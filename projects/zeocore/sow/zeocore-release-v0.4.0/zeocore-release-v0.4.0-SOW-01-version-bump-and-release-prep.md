---
sow: zeocore-release-v0.4.0
n: 1
rev: 1
schema_rev: 17
project: zeocore
created: 2026-08-21
updated: 2026-08-21
supersedes: none
requested_by: "operator directive via Master spawn, 2026-08-21: prepare
  zeocore's next release (v0.3.0 -> v0.4.0, semver MINOR) on branch
  release/v0.4.0 off main, following the v0.3.0 release-prep stream as
  precedent. Explicit hard boundary, stated identically to that
  precedent: do not tag, do not push a tag, do not publish, do not
  dispatch any workflow -- prepare the release-ready commit only.
  Governing substance: RULING-356 (.env adopted for junior safety,
  supersedes RULING-355) and its charter
  projects/zeocore/sow/config-secrets-split/Charter-config-secrets-hardening-dotenv-and-docs.md,
  already landed at zeocore@b8734f4f before this stream started."
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: release/v0.4.0
last_host: rodbot
last_head_sow_repo: pending-this-commit
last_head_work_repo: 9572680bbc51140ef931ceba9f5e52051820b97c
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "make verify green on release/v0.4.0 (2449 passed, 4
  skipped, coverage 90.04%, same figure the task's own brief stated as
  current baseline -- not degraded); pyproject.toml reads 0.4.0;
  CHANGELOG.md and RELEASE_NOTES.md carry a 0.4.0 section each; the
  release-prep commit (9572680b) is pushed to origin/release/v0.4.0. The
  only remaining acts -- merge to main, a second gate on main, tag+push
  v0.4.0 -- are explicitly out of this stream's chartered scope per the
  operator's own hard boundary, not a blocker this stream hit, matching
  the v0.3.0 release-prep stream's identical fence."
next_three_acts: ["Master reviews the release/v0.4.0 diff against main
  (4 files, 149 insertions, 23 deletions -- README.md, pyproject.toml,
  CHANGELOG.md, RELEASE_NOTES.md)", "Master merges --no-ff to zeocore
  main per the org's standing merge ritual and gates a second time on
  main", "Master cuts and pushes the v0.4.0 tag, firing publish.yml's
  tag-push trigger toward real PyPI under the operator's OIDC binding"]
resolved_by: null
done_when: "make verify passes on release/v0.4.0 with coverage >= 90%;
  pyproject.toml version == 0.4.0; CHANGELOG.md and RELEASE_NOTES.md
  each carry a 0.4.0 entry; examples/ and docs/ swept for the
  inline-secret/model_dump-into-YAML pattern RULING-356 s3 named, with
  every finding reported (fixed, already-clean, or named-not-fixed);
  commit pushed to origin/release/v0.4.0. ACHIEVED this rev -- see
  ledger. NOT done, and explicitly out of scope: tag, push-tag, publish,
  workflow dispatch, merge to main."
restaufwand: 0
ledger:
  - claim: version-is-0.4.0-not-re-derived-independently-confirmed
    state: SHIPPED
    commit: zeocore@9572680b
    check: "grep -n '^version' pyproject.toml -> version = \"0.4.0\"; git
      diff v0.3.0..main --stat (before this stream's own commit) showed
      only fs-write-chain/credential-writer/gitignore/docs/test changes
      since the v0.3.0 tag -- Google Calendar (bc8a1e73/dd31102f) is
      confirmed already inside v0.3.0 via `git ls-tree v0.3.0 --
      src/zeo_core/integrations/google/calendar` (non-empty), so it does
      NOT appear in the 0.4.0 notes; MINOR not PATCH because
      .gitignore/chmod are observable behaviour changes and a new
      optional `mode: int | None = None` public parameter exists; MINOR
      not MAJOR because `mode` defaults None (preserve-current) at every
      layer -- confirmed by reading _internal/file_ops.py's own
      preserve-current branch, not by trusting the charter's summary --
      and no required parameter was added anywhere in the diff."
    gate: "none -- textual/version-derivation verification, not a
      make-verify-satisfied claim"
  - claim: examples-and-docs-swept-for-the-unsafe-pattern
    state: SHIPPED
    commit: zeocore@9572680b
    check: "grep -rnE 'api_key|token|API_KEY|TOKEN|secret' examples/
      docs/, then read every hit in context. notion_usage.py and
      calendar_usage.py: all hits are file-path references
      (client_secrets_file), os.environ reads, or prose -- already
      clean, unchanged. docs/tutorials/*.md: same, plus one
      deliberately-placeholder-shaped `export NOTION_TOKEN=secret_xxx`
      teaching the correct env-var pattern. README.md: zero defect
      instances, matching config-secrets-hardening SOW-04's own finding
      -- confirmed independently via `git diff v0.3.0..main --
      README.md` returning empty before this stream's own edit.
      GET-STARTED.md: confirmed already fixed at zeocore@06828f03 by
      direct diff read (MyAppConfig now reads os.environ, the YAML
      example dropped its literal api_key), not re-touched here. Added
      one README.md paragraph pointing at .env.example for
      discoverability, per the task's own explicit invitation to do so
      if missing -- it was."
    gate: "make verify"
  - claim: stale-quackcore-example-carries-the-unsafe-pattern-today-named-not-fixed
    state: FINDING
    commit: zeocore@9572680b
    check: "none -- a recon finding recorded in prose below, not a
      runnable check against a code change (none made to this file).
      examples/http_adapter_usage.py:44-77 embeds a docstring
      representing a sample quack_config.yaml with literal
      auth_token/hmac_secret values. Confirmed pre-existing and
      out-of-this-release's-diff via `git diff v0.3.0..main --
      examples/http_adapter_usage.py` (empty) and `git log --follow`
      (last touched df2b1fab, predates the v0.3.0 tag by multiple
      commits); confirmed stale/orphaned via grep for quack_core in
      src/ and pyproject.toml (does not exist in this repo -- the file
      still imports from quack_core.adapters.http.*, a pre-rename
      artifact). Values are placeholder-shaped
      (\"development-token-change-in-production\",
      \"webhook-signing-secret\"), not real credentials. Left unchanged:
      outside this release's diff and outside the charter's fence
      (GET-STARTED.md/README.md), and the file itself appears to be
      dead/orphaned rather than a currently-taught pattern -- reported
      per circle-of-control rather than silently fixed or silently
      missed."
  - claim: make-verify-green-on-release-branch-coverage-floor-held
    state: SHIPPED
    commit: zeocore@9572680b
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && make verify
      -> 2449 passed, 4 skipped, coverage 90.04% (floor 90%,
      --cov-fail-under=90 in Makefile:244 passes), run twice (once
      before, once after reverting formatter drift on three unrelated
      files -- see discipline ledger) with an identical result both
      times."
    gate: "make verify"
  - claim: changelog-and-release-notes-follow-existing-voice-and-structure
    state: SHIPPED
    commit: zeocore@9572680b
    check: "diff structure by eye against CHANGELOG.md's existing
      Keep-a-Changelog sections and RELEASE_NOTES.md's existing
      direct/specific/honest voice (both read in full before writing);
      CHANGELOG.md's 0.4.0 section carries a 'Named, not fixed
      (recorded per circle-of-control)' heading matching the file's own
      convention verbatim; RELEASE_NOTES.md leads with the docs defect
      per the task's explicit instruction and states plainly no leak
      ever occurred, grounded in `git log --all --diff-filter=A` finding
      no config/secret file ever committed (run against zeocore's real
      history, not asserted) and no credentials file existing on this
      host (not probed further -- never reading a .env or a real
      credential path is a hard constraint of this stream)."
    gate: "none -- perceptual/structural match, human-verifiable by
      reading both files; no automated prose-voice gate exists"
---

# SOW-01 -- zeocore-release-v0.4.0: version bump, CHANGELOG, RELEASE_NOTES (HELD, DoD met within fence)

Citing **RULING-356** (governing; `.env` adopted on blast-radius/audience grounds, supersedes
RULING-355 whose mechanism findings survive intact) and
`Charter-config-secrets-hardening-dotenv-and-docs.md` (the charter that produced the substance
this release documents). Neither is `requested_by:` for THIS stream in the SOW-authoring sense --
this stream's own request is the operator directive named above -- but both are the governing
substance a fresh reader needs, and this rev cites RULING-356 as its receipt per the standing
"cite the ruling that trickles down to you" doctrine.

## 0. Boot discipline

`zeo --locate zeocore-release-v0.4.0` from inside this corpus (`org`) reported NO CHAIN DIR --
correctly: this is the chain's genesis. `zeo --inbox zeocore-release-v0.4.0` reported zero
stream-addressed open questions and zero stream-addressed rulings (nothing was ever asked in
this stream's name before this rev); the BINDING RULINGS section listed many org-wide rulings via
the `all-streams` roster, none of which named this specific work or fenced any direction I took.
Read `authoring/sow-authoring-SKILL.md`, `roles/TOOL-RUNBOOK.md`, `roles/BOOT-SUBAGENT.md`,
RULING-356 in full, the charter in full, and config-secrets-hardening's own closeout SOW
(`config-secrets-hardening-SOW-04-...md`) before touching the work repo, per this corpus's
standing "read to EOF before authoring" convention.

## 1. Verifying the settled claims, not restating them

The task brief asserted several claims as settled. I re-derived each behaviourally rather than
trust the summary, per this stream's own explicit "verify claims behaviourally" instruction:

- **Google Calendar already in 0.3.0.** `git ls-tree v0.3.0 -- src/zeo_core/integrations/google/calendar`
  returns a non-empty tree -- confirmed shipped in the v0.3.0 tag, not part of this release's delta.
  Correctly absent from the 0.4.0 CHANGELOG/RELEASE_NOTES.
- **MINOR not PATCH.** `git diff v0.3.0..main --stat` (read before writing anything) shows the fs
  write chain, three credential writers, `.gitignore`, `GET-STARTED.md`, and new tests as the real
  delta. Both `.gitignore` and 0600-on-write are observable behaviour changes; `mode: int | None`
  is a new public parameter. MINOR is correct.
- **MINOR not MAJOR.** Read `_internal/file_ops.py`'s actual preserve-current branch (`elif
  existing_mode:` when `mode is None`) rather than trusting the charter's description -- confirmed
  omitting `mode` reproduces prior behaviour exactly, at every layer, so nothing breaks.
- **`fix/config-secrets-hardening` already merged to main.** `git merge-base --is-ancestor
  06828f03 main` exits 0. `b8734f4f` is the merge commit. Branched `release/v0.4.0` off current
  `main` (which already contains this merge plus one further commit, `5846adb1` "adding extra
  tests" -- present, unrelated, not touched).

No claim in the brief was found wrong. If one had been, this section is where I would have said so.

## 2. Examples + docs sweep

Grepped `examples/` and `docs/` for `api_key|token|API_KEY|TOKEN|secret`, then read every hit in
context rather than trusting the grep alone:

- **`examples/notion_usage.py`, `examples/calendar_usage.py`** -- every hit is a file-path
  reference (`client_secrets_file`), an `os.environ`/env-var-name mention, or descriptive prose.
  Already clean. Not touched.
- **`examples/config_usage.py`, `examples/toolkit_usage.py`, `examples/config_tooling_test.py`** --
  zero hits. Clean.
- **`docs/tutorials/notion-integration.md`, `docs/tutorials/calendar-integration.md`,
  `docs/tutorials/mcp-server-with-claude-code.md`** -- same pattern as the examples: file paths,
  env-var names, and one deliberately-placeholder `export NOTION_TOKEN=secret_xxxxxxxxxxxxxxxxxxxxxxxx`
  teaching the *correct* pattern (export to environment, never construct inline). Clean.
- **`README.md`** -- zero hits beyond two prose mentions of `NOTION_TOKEN`/client-secrets by name
  (graceful-skip descriptions). Confirmed via `git diff v0.3.0..main -- README.md` (empty before my
  edit) that config-secrets-hardening's SOW-04 claim of "zero defect instances" there holds.
  **Added one new paragraph** after the "More examples" list pointing at `.env.example` and
  GET-STARTED.md's "Secrets and `.env`" section, since none existed and the task explicitly invited
  this if missing.
- **`GET-STARTED.md`** -- already fixed at `zeocore@06828f03`; confirmed by direct diff read
  (`MyAppConfig` now reads `os.environ["MY_APP_API_KEY"]`; the "Configuration File Format" YAML
  example dropped its literal `api_key: "your-api-key"` line; a new "Secrets and `.env`" section
  exists). Not re-touched.

**One real finding, reported rather than silently fixed or silently missed:**
`examples/http_adapter_usage.py:44-77` embeds a docstring representing a sample
`quack_config.yaml` with literal `auth_token: "development-token-change-in-production"` and
`hmac_secret: "webhook-signing-secret"` values -- structurally the exact pattern RULING-356 s3
condemns (a secret-shaped literal in a sample committed-YAML block). Investigated rather than
assumed in-scope:

- `git diff v0.3.0..main -- examples/http_adapter_usage.py` is empty -- not part of this release's
  delta.
- `git log --follow` on the file shows it last touched at `df2b1fab`, well before the v0.3.0 tag.
- The file still imports `quack_core.adapters.http.*` -- `quack_core` does not exist anywhere in
  this repo's `src/` or `pyproject.toml` (grep-confirmed). It is a pre-rename (QuackCore ->
  ZeoCore) orphan that would not even run.
- The embedded values are placeholder-shaped strings, not real credentials.

This sits outside the charter's fence (which named `GET-STARTED.md`/`README.md` specifically) and
outside this release's own diff, and the file appears dead rather than a currently-taught pattern.
Named here per circle-of-control rather than fixed under this stream's scope or left unmentioned.

## 3. `pyproject.toml`

`version = "0.3.0"` -> `version = "0.4.0"` (`pyproject.toml:8`), the only line changed in that file.

## 4. `CHANGELOG.md`

New `## [0.4.0] - 2026-08-21` section above `## [0.3.0]`, following the file's existing
Keep-a-Changelog structure (`### Changed` / `### Fixed` / `### Named, not fixed (recorded per
circle-of-control)`, matching the 0.3.0 section's own heading text verbatim). Records, under
"Named, not fixed": the env-writeback consumer (sized at exactly one gated production call site,
per config-secrets-hardening SOW-04's own finding, re-verified here by re-reading
`llms/config.py:228-273` and `prompt/service.py:161` directly rather than trusting the prior
stream's line numbers); `SecretStr`/typed secret models (blocked on `ZeoConfig` having no
secret-shaped field -- `models.py:100-138` read directly, `integrations`/`custom` are both
`dict[str, Any]`); and the two non-repo-relative config locations (`~/.zeo/config.yaml`,
`/etc/zeo/config.yaml`, both confirmed present in `config/loader.py:52-57`'s
`DEFAULT_CONFIG_LOCATIONS` list by direct read) that no repo-local `.gitignore` can cover.

## 5. `RELEASE_NOTES.md`

Replaced wholesale with 0.4.0 notes, voice-matched against the 0.3.0 file (read in full first).
Leads with the docs defect per the task's explicit instruction ("it is the item that actually
protected users"). States plainly that no leak ever occurred, grounded in `git log --all
--diff-filter=A` against zeocore's real history finding no config/secret file ever added, and the
fact that no credentials file exists on this host -- I did not probe further into host state
beyond that, and never read any `.env` or real credential, per this stream's own hard constraint.
Includes an explicit "Upgrade guidance for existing users" section: an existing `0644` credentials
file tightens on its *next write* (verified this is true, not asserted -- traced
`save_credentials()` -> `_save_token_data()` -> the write path passing `mode=0o600` in
`notion/auth.py`, and the charter-cited behavioural probe showing `atomic=True, mode=0o600,
pre-existing 0o644 -> 0o600`), with an explicit `chmod 0600` given as the immediate-tightening
alternative; and a concrete instruction to move any secret currently in a config YAML to `.env`,
with a rotation warning if that YAML was ever committed.

## 6. Gate

`make verify` (branch `release/v0.4.0`, zeocore): **2449 passed, 4 skipped, coverage 90.04%**
(floor 90%, `--cov-fail-under=90` passes) -- run twice, identical both times, once before and once
after the formatter-drift revert below. Coverage matches the task brief's own stated current
figure exactly; did not drop, no new tests needed.

## Discipline ledger

- `make format` touched three files outside this stream's scope
  (`src/zeo_core/contracts/__init__.py`, `src/zeo_core/integrations/github/client.py`,
  `src/zeo_core/integrations/llms/clients/anthropic.py`) -- the exact pre-known drift the task
  brief named. Reverted all three with `git checkout --`, per the task's explicit instruction, to
  keep the commit scoped. Re-ran `make verify` after reverting to confirm the drift's absence
  changed nothing (it didn't -- identical pass/coverage figures both runs).
- `.claude/` and `CLAUDE.md` were pre-existing untracked files in the work repo before this
  session started (visible in the environment's own git status snapshot). Committed by **explicit
  pathspec** (`git add README.md pyproject.toml CHANGELOG.md RELEASE_NOTES.md`), never `git add
  -A`/`-am`, so neither was swept in -- the exact failure mode this corpus's own standing warning
  names (a prior stream sweeping 22 foreign renames under one directive's message, `c591b46`).
- Never wrote a real credential anywhere; never read a `.env`. `.env.example`'s placeholder values
  were read (they are placeholders, not secrets) but not modified.
- Did not tag, push a tag, publish, or dispatch any workflow, at any point in this session --
  confirmed at close: `git tag -l "v0.4.0"` empty, no `gh workflow run` / `gh release` / `uv
  publish` / `twine` command ever issued.
- Did not merge or push to `main`. Pushed only `release/v0.4.0` to `origin`, per RULING-007's
  standing clearance for a stream's own branch at a committed pause.
- This SOW is filed in the `org` corpus and committed by **explicit pathspec on the SOW file
  itself**, per this stream's own instruction citing the prior corpus-sweep failure.

## Resume pointer

`restaufwand: 0` for this stream's chartered scope (release-prep commit, gated, pushed).
Carried forward, explicitly NOT this stream's to do:

1. **Merge `release/v0.4.0` to `zeocore` main** (Master's act, `--no-ff` per the org's standing
   merge ritual), then gate a second time on main.
2. **Cut and push the `v0.4.0` tag** -- fires `publish.yml`'s tag-push trigger toward real PyPI
   under the operator's OIDC environment binding. Explicitly not this stream's act.
3. **`examples/http_adapter_usage.py`'s stale QuackCore-era content** (s2 above) -- a real,
   reportable finding, orthogonal to this release, not chartered here. A future stream (repo
   hygiene or a dedicated examples-cleanup charter) can either delete the file (it does not
   import anything that exists in this repo and would not run) or rewrite it for zeo_core; either
   way it should stop teaching a secret-in-YAML shape once someone is looking at that directory
   again.
4. **Env writeback opt-in itself** and **typed secret models** remain open per RULING-356 s5,
   both untouched here, both already sized/named in the CHANGELOG's "Named, not fixed" section.

**Channel audit:** all decisions/ruling-requests this session are filed in this SOW chain: yes, no
exceptions -- no `RULING-REQUESTED` was needed this rev; nothing in the task's brief was found
wrong or required an escalation.

-- STREAM (zeocore-release-v0.4.0), 2026-08-21
