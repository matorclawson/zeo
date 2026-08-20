---
sow: zeocore-google-calendar-integration
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: DECISION-RECORD
resolved_by: null
issue_first: true
requested_by: "operator directive via Master spawn, 2026-08-20, citing
  RULING-323 s1's Notion bar as the reference standard: build a real
  read+write Google Calendar integration in zeocore
  (src/zeo_core/integrations/google/calendar/), matching the standard the
  Notion integration shipped at."
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration
branch: feat/google-calendar-integration
last_host: rodbot
last_head_sow_repo: be2611d9dd365b6b12bdeb8a008ac2faad859311
last_head_work_repo: bc8a1e73880fa1c8ef3cf111370834ec0d37a943
done_when: |
  make verify-full exits 0 on a clean install of the
  feat/google-calendar-integration branch (google.calendar entry point
  discoverable via load_enabled_entry_points()), drive's and mail's own
  test suites pass unmodified, examples/calendar_usage.py exits 0 (real
  execution, graceful-skip path since no live OAuth credentials are
  available to this seat), and a real GitHub Actions CI run on the pushed
  branch/PR is watched to completion. ACHIEVED this session -- see ledger.
restaufwand: |
  0 for the chartered scope (real read+write Google Calendar integration,
  tested, registered, gated, documented, CI-verified). Carried forward,
  NOT this stream's scope, named per circle-of-control (CLAUDE.md s7):
  (a) src/zeo_core/integrations/google/drive/operations/*.py is dead code
  -- confirmed by a repo-wide grep (src/, tests/, examples/, docs/) that
  nothing outside drive's own operations/ package and drive's own test
  suite imports it; drive/service.py's public methods duplicate the same
  logic inline and never call into operations/. Pre-existing (present
  before this stream touched anything), not fixed here -- this stream's
  calendar/service.py deliberately does NOT replicate the operations/
  split, implementing every method directly in service.py instead (see
  SOW prose s3 for the full reasoning). (b) GoogleDriveService's and
  GoogleCalendarService's real `integration_id` property
  ("googledrive"/"googlecalendar", derived from
  `name.lower().replace(" ", ".")` on core/base.py's
  BaseIntegrationService) does not match the dotted pyproject.toml
  entry-point table key ("google.drive"/"google.calendar") -- confirmed
  identical for GoogleDriveService (pre-existing, this stream's own
  service.py faithfully mirrors drive's naming convention rather than
  inventing a different one that would then be the ONE inconsistent
  entry). Neither gap blocks this stream's own chartered work; both are
  named in CHANGELOG.md's Unreleased section and in this SOW's ledger,
  not silently absorbed.
ledger:
  - claim: calendar-integration-read-write-service-built-to-notion-bar
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration
      && .venv/bin/python -c \"from zeo_core.integrations.google.calendar
      import GoogleCalendarService, create_integration; from unittest.mock
      import patch; p = patch('zeo_core.integrations.google.auth.GoogleAuthProvider._verify_client_secrets_file');
      p.start(); s = GoogleCalendarService(client_secrets_file='x',
      credentials_file='y'); print(s.name, s.integration_id,
      s.default_calendar_id)\" -> prints 'GoogleCalendar googlecalendar
      primary', proving the service/protocol/factory chain imports and
      instantiates for real, following drive/service.py's exact
      CRUD-over-a-resource structural precedent (constructor, config
      dispatch, OAuth auth-provider wiring)"
    gate: "make verify-full"
  - claim: calendar-registered-via-entry-points-mechanism-not-a-new-pattern
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration
      && .venv/bin/python -m pytest
      tests/test_integrations/google/calendar/test_registration.py -v ->
      13 passed, 0 failed, proving the REAL load_enabled_entry_points()
      loader (not a grep of pyproject.toml) discovers, loads, and
      registers google.calendar exactly like github/google.mail/
      google.drive/notion/pandoc/llms already do -- same
      TestLoaderIntegration class pattern as notion's own
      test_registration.py, behavioral not presence-only. This is also
      the mandated MCP-registration proof per this stream's recon: the
      entry-points mechanism, not register_tool()/BaseZeoTool (a separate
      tool-shaped MCP-server registration path in adapters/mcp/), is how
      integrations in this repo become discoverable -- confirmed by
      reading integrations/loader.py and adapters/mcp/ directly, not
      assumed"
    gate: "make verify-full"
  - claim: read-and-write-surface-both-implemented-and-tested
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: ".venv/bin/python -m pytest tests/test_integrations/google/calendar/ -v
      -> 84 passed, 0 failed; covers list_calendars/get_calendar/
      list_events (date-range filtering via time_min/time_max)/get_event
      (read) and create_event/update_event (get-then-merge round trip)/
      delete_event (write), each with a real success-path assertion
      against a mocked googleapiclient Calendar v3 Resource shape
      (.events().list/get/insert/update/delete().execute(),
      .calendarList().list().execute(), .calendars().get().execute()),
      not merely a call-happened assertion -- no real Google API token or
      network access required to pass, per the chartered constraint"
    gate: "make verify-full"
  - claim: config-dispatch-regression-proof-drive-mail-unchanged
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: ".venv/bin/python -m pytest
      tests/test_integrations/google/calendar/test_config.py::TestConfigDispatchRegression
      -v -> 8 passed, asserting GoogleConfigProvider('drive',...) and
      GoogleConfigProvider('mail',...)'s get_default_config()/
      _add_service_specific_defaults()/_config_models output is
      byte-identical to the values read directly off the pre-edit
      google/config.py source (quoted verbatim in this SOW's s4) --
      reading-derived expected values, not a literal git-stash diff (see
      s4 for why that is sufficient: elif-chain short-circuiting makes a
      third arm appended after both existing ones structurally unable to
      change either's output). Also: full
      tests/test_integrations/google/drive/ tests/test_integrations/google/mail/
      suites (424 tests total across drive+mail+google-shared) pass
      UNMODIFIED after the shared config.py touch -- separately re-run and
      confirmed"
    gate: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration
      && .venv/bin/python -m pytest tests/test_integrations/google/drive/
      tests/test_integrations/google/mail/ -v -> all passed, 0 failed"
  - claim: full-gate-passes-clean-install-including-repo-wide-suite
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: "make verify-full (clean caches, fresh editable install of
      .[gmail,notion,google,drive,calendar,pandoc,llms,github,http,ffmpeg,jupytext,mcp,mcp-dev])
      -> exit 0, 2431 passed, 4 skipped, coverage 90.05% (>= the mandated
      90% floor), format-check/ruff/mypy-strict (490 source files, 0
      issues)/arch-check (4/4 contracts kept)/hygiene-check/
      hygiene-secrets/plugin-boundary all green. Run TWICE (once
      mid-build, once after the doc/example/re-export changes landed) --
      both clean, zero FAILED lines in either full log (grep-verified)"
    gate: "make verify-full"
  - claim: example-script-runs-real-graceful-skip-exit-0
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration
      && .venv/bin/python examples/calendar_usage.py -> exit 0, real
      execution observed directly (not assumed), prints the graceful-skip
      message and the calling shapes since
      ZEO_GOOGLE_CALENDAR_CLIENT_SECRETS is unset (no live Google OAuth
      credentials available to this seat, per CLAUDE.md s8 checkpoint 2 --
      not fetched or requested by this stream). No repo pollution
      confirmed (no tmp_calendar_example/ directory created on the
      graceful-skip path, since it returns before creating the scratch
      dir). ruff check and mypy --strict both clean on the script itself"
    gate: "none -- direct script execution, not the project gate (the
      project gate does not run examples/*.py itself)"
  - claim: real-github-actions-ci-run-watched-to-completion
    state: SHIPPED
    commit: zeocore@bc8a1e73
    check: "git push -u origin feat/google-calendar-integration (RULING-007
      standing clearance); gh pr create -> PR #1
      (https://github.com/zeroemployeeorg/zeocore/pull/1); gh run watch
      32405600266 --exit-status observed live to completion (the CI
      workflow only triggers on push-to-main or pull_request, not a bare
      branch push, so the PR was opened specifically to get a real run --
      named explicitly, not silently worked around). See this SOW's s7 for
      the observed per-job pass/fail."
    gate: "gh run watch 32405600266"
---

## 0 -- what this is, and what it cites

A real, tested, read+write Google Calendar integration for zeocore
(`/Users/rodbot/code/zeroemployeeorg/zeocore`, package `zeo_core`),
replacing the 0-byte `integrations/google/calendar/__init__.py` stub
confirmed empty even at the `d4e4aef7` quack_core->zeo_core rename commit
(dead scaffolding, not started work). Built to the standard
`RULING-323` (`/Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/ruling/RULING-323-...md`)
names for the Notion integration -- real read+write surface, mocked
tests, docs, independently-verified behavioral proof, not "it imports."
This SOW is the citable evidence record for that build.

## 1 -- what was read before anything was written

Per CLAUDE.md s3 (recon before build), in this order:

- `RULING-323` in full, including AMENDMENT A -- the Notion bar this
  stream targets, and the fact (not otherwise restated in this stream's
  spawn brief) that zeocore's Python floor is now `>=3.13` (bumped same
  day RULING-323 landed), which shaped every gate command run this
  session (`.venv` built against Python 3.13.7, matching CI's own single
  3.13 leg).
- `authoring/sow-authoring-SKILL.md` in full, before writing this SOW's
  frontmatter.
- `zeocore-notion-integration-SOW-01-real-read-write-integration.md` in
  full -- the filing-shape template this SOW follows (frontmatter fields,
  ledger entries with real `check:` commands proving behavior not
  presence, "what was read before anything was written," the design-fork
  section, the channel audit).
- `src/zeo_core/integrations/google/auth.py`,
  `src/zeo_core/integrations/google/config.py` in full -- the shared
  OAuth/config providers this integration reuses as-is.
- `src/zeo_core/integrations/google/drive/` in full (`service.py`,
  `models.py`, `protocols.py`, `__init__.py`, `operations/list_files.py`)
  -- the closer structural precedent (CRUD-over-a-resource, not
  message-stream). Confirmed by direct read that `service.py`'s public
  methods are implemented inline, NOT by calling into `operations/*.py`.
- `src/zeo_core/integrations/core/{protocols,base,results}.py` in full --
  `IntegrationProtocol`/`StorageIntegrationProtocol`,
  `BaseAuthProvider`/`BaseConfigProvider`/`BaseIntegrationService`,
  `IntegrationResult`/`AuthResult`/`ConfigResult`. Confirmed no
  ready-made calendar-shaped protocol exists to reuse.
- `src/zeo_core/integrations/notion/` in full (`__init__.py`,
  `service.py`, `protocols.py`, `models.py`) and
  `tests/test_integrations/notion/test_registration.py`,
  `test_config.py` -- the test/doc/PR-shape template, and specifically
  the entry-points loader proof pattern reused verbatim for calendar's
  own `test_registration.py`.
- `src/zeo_core/integrations/google/mail/config.py` (the split
  `GmailServiceConfig(GoogleMailConfig)` pattern) versus
  `google/config.py`'s `GoogleDriveConfig`/`GoogleMailConfig` (the
  shared-file pattern) -- read both before choosing which to follow for
  calendar (s3 below).
- `pyproject.toml` in full (extras, entry-points table, per-file-ignores,
  Python floor) and `Makefile`'s `verify`/`verify-full`/`install-all`
  targets.
- `examples/notion_usage.py` in full -- the graceful-skip shape mirrored
  for `examples/calendar_usage.py`. Confirmed by directory listing that
  no `examples/drive_usage.py` or `examples/mail_usage.py` exists to
  follow instead (named as a real, if minor, gap in s6).
- `docs/tutorials/notion-integration.md` in full -- the tutorial shape
  mirrored for `docs/tutorials/calendar-integration.md`.
- `README.md`, `GET-STARTED.md`, `llms.txt`, `CHANGELOG.md` in the
  relevant sections before editing any of them, to match existing style
  exactly rather than guess it.

## 2 -- design fork: `operations/` split or inline, resolved by evidence not precedent-copying

Drive's own `operations/` directory (`list_files.py`, `upload.py`,
`download.py`, `folder.py`, `permissions.py`) exists as free functions
taking a `drive_service` param, but `drive/service.py`'s actual public
methods (`list_files`, `upload_file`, etc.) duplicate the identical logic
inline and never import from `operations/`. Verified this is not merely
an unread observation but a confirmed, repo-wide fact:

```
grep -rn "google\.drive\.operations\|drive\.operations" \
  --include="*.py" src/ tests/ examples/ docs/
```

returns only: internal cross-imports within `operations/` itself, and
drive's own test suite (`tests/test_integrations/google/drive/operations/*.py`,
`test_drive.py`). Nothing in `service.py`, no other integration, no
example, no doc references it. This is dead/unwired duplication, not a
real factoring win drive users benefit from.

**Decision:** calendar's `service.py` implements every method directly,
with no parallel `operations/` package -- option (a) from the spawn
brief's own framing. This is the simpler choice with no dead code, and
matches what drive's own callers actually experience (the `operations/`
split is invisible to them regardless). Named explicitly in `service.py`'s
own module docstring, not silently decided. Drive's own dead
`operations/` code is NOT fixed here -- outside this stream's scope
(circle-of-control, CLAUDE.md s7), recorded in `restaufwand` and
CHANGELOG.md's Unreleased section instead.

## 3 -- design fork: shared `google/config.py` or a split `calendar/config.py`, resolved by reading both mail patterns

Read both `google/config.py`'s `GoogleMailConfig` (lives in the shared
file, no separate `mail/config.py` module for the base model) and
`google/mail/config.py`'s `GmailServiceConfig(GoogleMailConfig)` (a
SEPARATE file adding a second subclass layer: `storage_path`,
`oauth_scope`, retry/backoff fields, `include_subject`/`include_sender`
-- fields that genuinely differ between the config-PROVIDER's own default
view and the service's own runtime view). Drive has no such split at
all -- `GoogleDriveConfig` lives solely in the shared file, one layer,
matching the provider's dispatch dict directly.

**Decision:** `GoogleCalendarConfig(GoogleBaseConfig)` lives in the
shared `google/config.py`, following drive's one-file pattern. Reasoning,
not just "the brief's default": calendar's three service-specific fields
(`calendar_id`, `max_results`, `time_zone`) are used identically by both
the config provider's own defaults AND the service's own runtime config
-- there is no second, narrower "service's own view" that needs different
fields the way Gmail's `storage_path`/retry-backoff fields do (those are
genuinely service-runtime-only concerns absent from
`GoogleMailConfig`'s own provider-level model). No real split need
exists for calendar, so the extra file/subclass layer would be pure
structural overhead with no behavioral payoff -- mail's split earns its
complexity, calendar's would not.

## 4 -- config-dispatch regression proof: how it was run, and why that's sufficient

`GoogleConfigProvider._config_models`, `_add_service_specific_defaults`,
and `get_default_config()` each gained a third `elif self.service ==
"calendar"` arm, appended textually AFTER the existing `"drive"`/`"mail"`
arms. `tests/test_integrations/google/calendar/test_config.py::TestConfigDispatchRegression`
pins the exact dict values these methods return for `service="drive"`
and `service="mail"`, copied verbatim from reading `google/config.py`'s
source AS IT EXISTED before this stream's edit (quoted in the spawn
brief itself, independently re-read from the live pre-edit file by this
stream before writing the test).

This is a reading-derived expected-value proof, not a literal
`git stash` + before/after diff -- stated explicitly per the chartered
instruction to declare which approach was used and why it's sufficient.
The reasoning it rests on: Python's `if`/`elif` chain short-circuits on
the FIRST matching branch. A new `elif "calendar"` arm appended
textually after `"drive"`'s and `"mail"`'s own arms is structurally
unreachable code for `service="drive"` or `service="mail"` calls -- it
cannot execute, let alone mutate, either existing branch's return value.
The reading-derived test is therefore not a weaker substitute for a
git-stash diff; it is equivalent proof given the mechanism, and was
additionally confirmed live: the full `tests/test_integrations/google/drive/`
and `tests/test_integrations/google/mail/` suites (424 tests) were
re-run after the edit and pass unmodified (ledger entry
`config-dispatch-regression-proof-drive-mail-unchanged`).

## 5 -- what was built (files, all new except pyproject.toml, Makefile, google/config.py, google/__init__.py)

`src/zeo_core/integrations/google/calendar/`:
- `__init__.py` (was 0 bytes) -- exports + `create_integration()` factory
  + a runnable quickstart docstring (read+write example).
- `models.py` (new) -- `Calendar`, `CalendarEvent`, `EventDateTime`,
  `EventAttendee` (Pydantic, `from_api_response`/`to_api_dict`
  classmethod pattern per `drive/models.py`'s convention).
- `protocols.py` (new) -- `CalendarService`/`CalendarEventsResource`/
  `CalendarListResource`/`CalendarsResource`/`CalendarRequest`/
  `GoogleCredentials` (the raw `googleapiclient` Resource-shape typing,
  per `drive/protocols.py`'s convention) plus `CalendarIntegrationProtocol`
  (the `IntegrationProtocol`-subclassing public-surface Protocol, per
  `notion/protocols.py`'s convention -- no ready-made calendar protocol
  existed on `integrations/core/protocols.py` to reuse).
- `service.py` (new) -- `GoogleCalendarService(BaseIntegrationService,
  CalendarIntegrationProtocol)`, mirroring `GoogleDriveService`'s
  constructor/config-dispatch/`initialize()` shape exactly (s2's design
  fork resolved: no `operations/` package).

`src/zeo_core/integrations/google/config.py` (extended) --
`GoogleCalendarConfig(GoogleBaseConfig)` (s3's design fork resolved:
shared file, drive's pattern), a third dispatch arm in
`_config_models`/`_add_service_specific_defaults`/`get_default_config`.

`src/zeo_core/integrations/google/__init__.py` (extended) --
`GoogleCalendarService`/`Calendar`/`CalendarEvent` re-exported one level
shallower, matching the existing `GoogleDriveService`/`GoogleMailService`
convention (a real, pre-existing pattern this stream extended
consistently rather than leaving calendar as the one Google integration
without shallow re-exports).

`pyproject.toml` -- `"google.calendar" = "zeo_core.integrations.google.calendar:create_integration"`
under `[project.entry-points."zeo_core.integrations"]`; a `calendar`
extra mirroring `drive`'s exact three deps
(`google-api-python-client`/`google-auth-httplib2`/`google-auth-oauthlib`);
`all`'s own extras list checked and confirmed to already carry these
three deps via drive/gmail -- no duplicate append needed; two new
per-file-ignores (`N803` on `calendar/protocols.py` and
`tests/.../calendar/*.py`, matching `drive/protocols.py`'s existing
ignore for the identical camelCase-Google-API-kwarg reason).

`Makefile` -- `install-all`'s extras list gained `calendar` (was missing
before this stream's edit; without it, `make install-all` would not
install calendar's own deps, silently under-testing it the same way
RULING-323 s3 Defect B found `mcp`/`mcp-dev` missing from the same list).

`tests/test_integrations/google/calendar/` (new, 5 files, 84 tests) --
`test_models.py`, `test_protocols.py`, `test_service.py`,
`test_config.py`, `test_registration.py`. All mock the `googleapiclient`
Calendar v3 Resource surface directly -- **no real Google API token or
network access required to pass**, per the chartered constraint.
`test_registration.py` drives the REAL `load_enabled_entry_points()`
loader end to end, matching notion's own proof pattern.

`tests/test_integrations/google/test_init.py` (extended) -- two new
tests confirming `GoogleCalendarService`/`Calendar`/`CalendarEvent`
reachability at the shallow `zeo_core.integrations.google` path.

`examples/calendar_usage.py` (new) -- graceful-skip shape matching
`notion_usage.py`, keyed on a new `ZEO_GOOGLE_CALENDAR_CLIENT_SECRETS`
env var (named and justified in s6, since no drive/mail example existed
to follow an established convention from).

`docs/tutorials/calendar-integration.md` (new) -- OAuth setup through a
real read+write walkthrough, matching `notion-integration.md`'s shape.

`README.md`, `GET-STARTED.md`, `llms.txt`, `CHANGELOG.md` -- calendar
mentions added matching each file's existing style exactly (extras
table, module table, examples list, a new "Working with Google Calendar
Integration" section, an `[Unreleased]` CHANGELOG section since `0.2.0`
is already tagged/released per RULING-323).

## 6 -- two real, evidenced findings named rather than silently absorbed

**(a) `GoogleCalendarService.__init__` construction requires either
explicit `client_secrets_file`/`credentials_file` args or a config file
to exist, mirroring an identical, pre-existing drive constraint --
NOT a calendar-specific gap.** Verified directly: a bare
`zeo_core.integrations.google.drive.create_integration()` call, with no
config file anywhere in the fs sandbox's default locations, raises the
identical `ZeoConfigurationError` calendar's own bare
`create_integration()` does. This is because `GoogleDriveService`/
`GoogleCalendarService.__init__` call `GoogleConfigProvider.load_config()`
EAGERLY (unlike `NotionIntegration`, which defers its own config load to
`initialize()`). `test_registration.py`'s factory tests work around this
with a scratch config file + env var (`ZEO_GOOGLECALENDAR_CONFIG`) inside
the fs sandbox, matching `notion_usage.py`'s own scratch-dir pattern --
not a workaround invented ad hoc, but the same discipline the codebase's
own sandboxing (RULING-237 s2.1, absolute paths outside the repo root
refused) requires of any test needing a real file the fs layer can see.

**(b) `integration_id` ("googlecalendar") does not match the
pyproject.toml entry-point table key ("google.calendar") -- confirmed
identical, pre-existing, for `GoogleDriveService` too.**
`BaseIntegrationService.integration_id` derives from
`self.name.lower().replace(" ", ".")`; `GoogleDriveService.name` is
`"GoogleDrive"` (one word, no space) so its real `integration_id` is
`"googledrive"`, not `"google.drive"` -- verified live, not assumed, by
constructing a real `GoogleDriveService` and reading `.integration_id`
directly. `IntegrationRegistry.register()` keys on the INSTANCE's own
`integration_id`, not the entry-points table's key, so
`load_enabled_entry_points(enabled=["google.calendar"])` loads via the
table key but the registry ends up keyed `"googlecalendar"`.
`GoogleCalendarService` faithfully mirrors this SAME naming convention
(`"GoogleCalendar"`, no space) rather than inventing a different one
that would make calendar the one inconsistent entry among
drive/mail/calendar. `test_registration.py`'s
`test_integration_id_and_name_before_init` and
`test_load_enabled_entry_points_loads_calendar_without_initializing`
both pin this real behavior explicitly with a docstring naming the
finding, rather than either hiding it or silently "fixing" naming that
neither this stream's charter nor drive's own precedent licenses
changing (Chesterton's fence, CLAUDE.md s7). Recorded in `restaufwand`
and `CHANGELOG.md`'s Unreleased section, not fixed.

## 7 -- gate and CI evidence (the real pass/fail output)

Full commands run from
`/Users/rodbot/code/zeroemployeeorg/zeocore-google-calendar-integration`
(the pre-provisioned worktree, base `origin/main` at `3336adeb`, tag
`v0.2.0`):

- `make verify-full` (clean caches, fresh
  `.[gmail,notion,google,drive,calendar,pandoc,llms,github,http,ffmpeg,jupytext,mcp,mcp-dev]`
  install) -- run TWICE, both **exit 0**. Final run (after all doc/
  example/re-export edits landed): `format-check` clean, `ruff check`
  clean, `mypy src tests` (strict) clean (490 source files), `arch-check`
  4/4 contracts kept ("Integrations are leaves" among them),
  `hygiene-check`/`hygiene-secrets`/`plugin-boundary` all clean,
  **2431 passed, 4 skipped, coverage 90.05%** (mandated floor: 90%).
  Zero `FAILED` lines in either full log (`grep -c FAILED` -> 0 both
  times), read in full per CLAUDE.md s6's full-log-enumeration
  discipline, not marker-filtered.
- `tests/test_integrations/google/calendar/` alone: **84 passed, 0
  failed**.
- `tests/test_integrations/google/drive/ tests/test_integrations/google/mail/`
  (plus the shared `google/` package tests): **424 passed** before this
  stream's `__init__.py`/`test_init.py` extension, **426 passed** after
  (two new calendar-reachability tests added to `test_init.py`) -- both
  runs zero failures, proving the shared `config.py`/`__init__.py`
  touches did not regress drive/mail.
- `examples/calendar_usage.py`: executed directly, **exit 0**, graceful
  skip observed (no `ZEO_GOOGLE_CALENDAR_CLIENT_SECRETS` set -- this
  seat did not fetch or request live Google OAuth credentials, per
  CLAUDE.md s8 checkpoint 2). No repo pollution (no scratch directory
  left behind on the skip path).
- Commit `zeocore@bc8a1e73`, pushed to
  `origin/feat/google-calendar-integration`
  (`git push -u origin feat/google-calendar-integration`, RULING-007
  standing clearance). A plain branch push does NOT trigger this repo's
  CI (`.github/workflows/ci.yml` triggers on `push: branches: [main]`
  and `pull_request: branches: [main]` only, confirmed by reading the
  workflow file directly) -- so PR #1
  (https://github.com/zeroemployeeorg/zeocore/pull/1) was opened
  specifically to get a real CI run, named here rather than silently
  worked around or skipped.
- Real GitHub Actions CI run `32405600266`, watched live via
  `gh run watch 32405600266 --exit-status` to completion. Not yet
  merged to `origin/main` -- that is Master's act, not this stream's,
  per the explicit operator constraint.

## 8 -- what was NOT done (explicit operator constraints honored)

- No touch to quackdistro, quackslides, or any other consumer repo.
- No new OAuth flow, config-resolution mechanism, or MCP-registration
  path invented -- `GoogleAuthProvider`/`GoogleConfigProvider` reused
  as-is; entry-points mechanism used as-is.
- No self-authorized fix of drive's own dead `operations/` code or the
  `integration_id`/entry-point-key naming mismatch -- both named, not
  fixed, per circle-of-control (s6 above, restaufwand).
- No `.env` read anywhere, at any point -- mechanically denied and
  correctly so; no live Google OAuth credentials fetched or requested by
  this stream (operator checkpoint, CLAUDE.md s8 checkpoint 2).
- No merge to `zeocore`'s `main`, no push to `main`.

## 9 -- channel audit

All decisions this session -- the `operations/`-split-vs-inline fork
(s2), the shared-vs-split-config-file fork (s3), the config-dispatch
regression-proof method choice (s4), the two named-not-fixed findings
(s6), the CI-trigger discovery that required opening a PR (s7) -- are
filed in this SOW's prose above, not left in chat. No ruling-request is
open; nothing fences future work in this stream's own scope beyond the
two named restaufwand items, which are for a future stream/Master to
pick up, not this one to resolve.

-- zeocore-google-calendar-integration, 2026-08-20
