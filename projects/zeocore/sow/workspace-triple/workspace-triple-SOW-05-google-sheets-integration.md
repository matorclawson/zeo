---
sow: workspace-triple
n: 5
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/wt-sow-sheets
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/wt-sheets-work
branch: feat/google-sheets
last_host: matormini-01.local
last_head_sow_repo: 7f4b85ee
last_head_work_repo: 04bfa674d5743db796188ccb83dda38250c76aee
issue_first: true
resume_cost: 1
next_three_acts: ["Master reviews and gates zeocore PR #17 (based on prep/sheets-slides-shared-files, not main)", "if approved, Master merges prep/sheets-slides-shared-files first (it carries the concurrent Slides stream's shared-file dependency too), then this PR", "the escape-hatch method RULING-406 decision 6 still owes, if a future SOW wants it for Sheets"]
supersedes: 4
requested_by: "spawn brief citing RULING-408 (projects/zeocore/ruling/RULING-408-workspace-designs-decided.md, ACTIVE) DESIGN-04 for the curated method list, and workspace-triple SOW-03's own next_three_acts naming Sheets/Docs/Slides as chartered follow-ons against gate one"
ledger:
  - claim: sheets-v4-curated-surface-implemented-7-of-17
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "pytest tests/test_integrations/google/sheets -> 137 passed. get_spreadsheet/create_spreadsheet/get_values/update_values/append_values/clear_values/batch_update each wrap spreadsheets.get/create/values.get/values.update/values.append/values.clear/batchUpdate exactly per RULING-408 DESIGN-04 approach B (7 of 17 Sheets methods). Verified by reading src/zeo_core/integrations/google/sheets/service.py in full before commit, not merely running the suite."
    gate: "RULING-408 DESIGN-04"
  - claim: values-star-ships-full-read-write-create-without-touching-batchupdate
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "get_values/update_values/append_values/clear_values each build a ValueRange body (`{\"range\":..., \"values\":...}`, exactly the 3-field shape Master verified live against discovery revision 20260828) and call spreadsheets().values().<method>() directly -- none of the four call SheetsRequestBuilder or construct a Request dict. create_spreadsheet + update_values/append_values alone deliver full create-from-scratch-then-populate without batch_update ever being invoked, matching the spawn brief's own 'build the values.* half first' framing."
    gate: "spawn brief's own verified-live Sheets-asymmetry fact"
  - claim: request-builder-preserves-order-not-a-docs-style-sort-and-the-reasoning-is-sheets-specific-not-copied
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "SheetsRequestBuilder.build() returns list(self._requests) -- no sorted() call anywhere in the module. Derived independently from Sheets' own semantics (documented in request_builder.py's module docstring), not copied from Docs' reverse-sort or assumed from Slides' precedent: (1) InsertDimensionRequest/DeleteDimensionRequest shift indices only within one (sheetId, dimension) partition, not globally, so a single sort key would silently reorder unrelated requests that share no hazard; (2) AddSheetRequest's server-assigned sheetId is only visible in the whole-batch response, never to a later request in the same batch, so the documented working idiom is a caller-supplied explicit sheetId, which this builder must not disturb the order of. Mutation-tested LIVE this session: changed build() to sorted(self._requests, key=lambda r: str(r), reverse=True) (an arbitrary but plausible-looking sort), ran tests/test_integrations/google/sheets/test_request_builder.py + test_service.py::TestGoogleSheetsServiceBatchUpdate -> 6 tests failed with real assertion errors (wrong request dict at wrong list index -- e.g. a repeatCell request sorted before the addSheet request creating the sheet it targets -- not a crash). Reverted to list(self._requests), re-ran the same 15 tests -> all green."
    gate: "RULING-408 DESIGN-03 approach B; charter's instruction to derive the sort policy from the API's own semantics, not copy Docs; charter's mutation-testing requirement"
  - claim: four-leaf-models-typed-per-design-02-copied-not-shared-with-docs
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "sheets/models.py defines Color (4 fields), GridRange (5 fields), TextFormat (9 fields), NumberFormat (2 fields) as Pydantic models with to_api_dict/from_api_dict round-trip methods, each field-count matching the brief's own audit. Color is structurally similar to docs/models.py's Color but NOT imported from it -- copied, per DESIGN-03's one-builder-per-API precedent extended here to leaf models, since Sheets' wire shape for Color is flat ({\"red\":..,\"green\":..,\"blue\":..}) while Docs' is wrapped ({\"color\":{\"rgbColor\":{...}}}) -- a real structural difference, not a stylistic one, confirmed by test_wire_shape_is_flat_not_wrapped. tests/test_integrations/google/sheets/test_models.py: 33 tests, 100% coverage on models.py, every model round-trips and every field-omission (leave optional fields unset) is asserted to NOT appear in the wire dict rather than appearing as an implicit default."
    gate: "RULING-408 DESIGN-02 approach B"
  - claim: deferred-config-fresh-directory-construction-never-raises
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "tests/test_integrations/google/sheets/test_service.py::TestGoogleSheetsServiceFreshDirectoryConstruction -- 3 tests, all with monkeypatch.chdir(tmp_path) AND monkeypatch.setenv('HOME', str(tmp_path)) (both CWD and HOME redirected, not CWD alone, per the charter's explicit acceptance bar), no config file, no repo; GoogleSheetsService() constructs without raising, twice in a row with no cross-instance state bleed. Config resolution, GoogleAuthProvider construction, and googleapiclient.discovery.build all deferred into initialize(), matching google/mail/service.py's and google/docs/service.py's pattern, NOT drive/calendar's eager __init__ resolution."
    gate: "RULING-408 item 4; charter's explicit HOME-redirected acceptance criterion"
  - claim: scope-narrower-than-drive
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "GoogleSheetsService.SCOPES == ['https://www.googleapis.com/auth/spreadsheets'] -- asserted directly in test_init_scope_is_narrower_than_drive, which also asserts .../auth/drive is NOT in the scope list. auth/spreadsheets (read-write) chosen over auth/spreadsheets.readonly since create/values.update/values.append/values.clear/batchUpdate all need write access, matching Docs' identical auth/documents-over-readonly reasoning for the same structural cause."
    gate: "RULING-405/406 narrower-than-Drive clause"
  - claim: config-dispatch-and-entry-point-not-re-added-already-on-prep-branch
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "Branched from origin/prep/sheets-slides-shared-files (zeocore PR #15), which already carried GoogleSheetsConfig at all four google/config.py insertion points and the google.sheets entry-point line in pyproject.toml before this stream started. Verified by reading config.py and pyproject.toml in full before writing any code; zero lines touched in either file by this stream's own commit (git show --stat 04bfa674 lists only the 11 new sheets/ files, no config.py or pyproject.toml hunk). tests/test_integrations/google/sheets/test_config.py's TestConfigDispatchRegression class asserts drive/mail/calendar/docs' own config-provider output is byte-identical to before -- the sheets arm's presence changes nothing about the other four."
    gate: "spawn brief's explicit do-not-touch instruction; concurrent Slides stream shares these same files"
  - claim: mock-boundary-is-the-google-sdk-not-the-method-under-test
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "Every test_service.py test patches googleapiclient.discovery.build (never patch.object(service, \"method_name\")) and asserts on the mocked SDK resource chain directly, e.g. test_get_spreadsheet_calls_sdk_with_spreadsheet_id asserts service.sheets_service.spreadsheets.return_value.get.assert_called_with(spreadsheetId=...) -- proves the real implementation calls the SDK correctly, matching the Docs/Calendar precedent and avoiding the drive/test_drive_service_download.py anti-pattern the spawn brief names explicitly."
    gate: "RULING-235"
  - claim: coverage-floor-genuinely-at-risk-caught-and-fixed-not-assumed-safe
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "FIRST make verify run (before the fix below) measured repo-wide coverage at 89.91% -- BELOW the 90.0% floor -- confirmed by isolating this stream's own contribution: baseline (sheets/ files moved out of the tree entirely) measured 90.21% on 2727 tests; with sheets/ back in, 89.91% on 2848 tests, i.e. this stream's own module (421 statements, 79% locally covered on the first pass) was what dragged the aggregate under. NOTE: pytest-cov's --cov-fail-under=90 printed 'FAIL Required test coverage of 90% not reached' but the process still exited 0 both at the pytest layer and through make verify -- a real, separate tool defect (green instrument, wrong exit code), independently reproduced twice, not something this stream's own code caused or could fix within scope. Fixed the actual coverage gap (not the tool defect) by adding 16 more tests targeting the 8 structurally-dead outer except ZeoApiError/except ZeoBaseAuthError blocks (one pair per curated method plus initialize()), triggered legitimately via a secondary-failure-during-error-handling pattern (IntegrationResult.error_result itself raising) rather than calling private methods directly. SECOND make verify run measured 90.22% on 2864 tests, and this time pytest-cov's own printed message correctly read 'Required test coverage of 90% reached' -- both the failure and the fix were run and read, not assumed."
    gate: "charter's explicit RELEASE bar; charter's explicit 0.2pp-margin warning, which proved accurate"
  - claim: no-version-changelog-or-tag-touched
    state: SHIPPED
    commit: zeocore@04bfa674
    check: "git show 04bfa674 --stat lists exactly 11 files, all under src/zeo_core/integrations/google/sheets/ or tests/test_integrations/google/sheets/ -- zero hits on pyproject.toml [project].version, CHANGELOG.md, RELEASE_NOTES.md, or any .github/workflows/ file. A generated uv.lock diff from `uv sync --all-extras` (needed locally to install google-api-python-client for the dev venv) was deliberately reverted with `git checkout -- uv.lock` before staging, twice, so it never entered the commit."
    gate: "Master's charter addendum: no version bump, no CHANGELOG edit, no tag -- release acts reserved to Master"
---

# SOW-05 — the Google Sheets integration (`sheets.v4`: create / get / values.get / values.update / values.append / values.clear / batchUpdate)

**Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD

## What this is

`GoogleSheetsService` (`src/zeo_core/integrations/google/sheets/service.py`),
the Sheets leg of `workspace-triple`'s three follow-on integrations
(Sheets/Docs/Slides) chartered against gate one, sequenced after SOW-03
(Docs, SHIPPED) and alongside SOW-04 (Slides, SHIPPED, concurrent stream).
Built to RULING-408's four decided designs (DESIGN-01..04, all `status:
DECIDED`, `decided_into: RULING-408`), read in full before any code was
written, per the charter's explicit instruction not to re-litigate them.

**Curated surface — 7 of Sheets' 17 methods (DESIGN-04 approach B):**
`create`, `get`, `values.get`, `values.update`, `values.append`,
`values.clear`, `batchUpdate`. No escape-hatch method (a separate,
not-yet-built ruling item, same boundary as Docs and Slides).

## The Sheets asymmetry, used as the charter framed it

Master's own verified-live fact — `spreadsheets.values.*` takes a
`ValueRange` of exactly three fields (`range`, `majorDimension`, `values`)
and never the 69-kind `Request` union — is the load-bearing fact this SOW's
whole method split rests on. `get_values`/`update_values`/`append_values`/
`clear_values` each build that three-field body directly and call
`spreadsheets().values().<method>()`; none of them touch
`SheetsRequestBuilder` or construct a `Request` dict. Combined with
`create_spreadsheet`, this delivers full read/write/create-from-scratch
without `batch_update` ever being invoked — built first, as the charter
suggested, since it is plainly typed and independently useful.
`batch_update` is the second half, and the one place DESIGN-02's typing
seam and DESIGN-03's per-API sort-policy question actually matter.

## The request-builder policy — derived, not copied

`SheetsRequestBuilder.build()` **preserves caller order**. This was not
assumed from Slides' own identical-looking choice (SOW-04, concurrent,
`SlidesRequestBuilder` also preserves order) — it was derived independently
from Sheets' own semantics, because Slides' reason (same-batch `objectId`
references) and Sheets' reasons are structurally different:

1. **Partitioned, not global, shift domains.** Docs has one linear text
   offset; any edit shifts every later index, so "highest index first" is a
   safe total order. Sheets' `InsertDimensionRequest`/
   `DeleteDimensionRequest` only shift indices within one
   `(sheetId, dimension)` pair — a row insert on sheet A never touches sheet
   B's indices, and never touches column indices at all. Sorting the whole
   batch by e.g. `range.startRowIndex` would silently reorder requests that
   share no hazard, based on a number meaning something different per
   sheet.
2. **Same-batch sheet creation resolves by caller-supplied id, not
   response-chaining.** `AddSheetRequest`'s server-assigned `sheetId` is
   only visible in `BatchUpdateSpreadsheetResponse.replies`, which arrives
   after the whole batch completes — a later request in the same batch
   cannot read it. The documented, working idiom is an explicit
   `AddSheetRequest.properties.sheetId`, and this builder must not disturb
   the order between that creation and whatever references it.

Full reasoning lives in `request_builder.py`'s own module docstring, per
the charter's instruction to state sort-policy reasoning where an
implementer will find it — not merely in this SOW.

## Four leaf models (DESIGN-02), copied not shared

`Color` (4 fields), `GridRange` (5), `TextFormat` (9), `NumberFormat` (2) —
`sheets/models.py`, matching the brief's own field-count audit exactly.
`Color` is structurally similar to `docs/models.py`'s `Color` but
deliberately **not imported from it**: Sheets' wire shape is flat
(`{"red":..,"green":..,"blue":..}`), Docs' is wrapped
(`{"color":{"rgbColor":{...}}}`) — a real structural difference, proven by
`test_wire_shape_is_flat_not_wrapped`, not merely a style choice DESIGN-03's
one-builder-per-API mandate would have permitted sharing anyway.

## A real coverage-floor breach, caught and fixed, not assumed safe

The charter warned the 90% floor's margin was "~0.2pp" with a concurrent
stream landing against the same floor. The first `make verify` run measured
**89.91%** — genuinely below the floor. Isolated the cause by physically
moving `sheets/` out of the tree and re-running: baseline (no Sheets code)
measured 90.21%; with Sheets back in, 89.91% — this stream's own module,
not drift from elsewhere, was the cause (421 statements added, 79% locally
covered on the first pass, mostly from 8 structurally-dead
`except ZeoApiError`/`except ZeoBaseAuthError` outer blocks — one pair per
curated method plus `initialize()` — that the inner `except Exception`
catches first, the identical inherited shape Docs and Slides both also
leave partially uncovered, just proportionally larger here at 7+1 methods
vs. Docs' 3+1).

Fixed by adding 16 tests that legitimately trigger those outer branches via
a secondary-failure-during-error-handling pattern (`IntegrationResult.
error_result` itself raising while the inner handler is already responding
to a first failure) rather than calling private methods directly. Second
`make verify` run: **90.22%**, 2864 passed. Also independently confirmed
(and reported for Master's attention below) a real, separate defect in
`pytest-cov`/this repo's Makefile wiring: `--cov-fail-under=90` printed
`FAIL Required test coverage of 90% not reached` on the first run but the
process still exited 0 at both the `pytest` and `make verify` layers — a
green instrument reporting the wrong render, reproduced twice. This
stream's own coverage gap is fixed; the exit-code defect is not this
stream's to fix and is named here so it does not go unreported.

## What's owed, not done here (`restaufwand: 1`)

1. **Master review and gate of zeocore PR #17** (based on
   `prep/sheets-slides-shared-files`, not `main` — same base as the
   concurrent Slides PR #16) — this stream does not merge to trunk.
   `prep/sheets-slides-shared-files` needs merging first (it carries the
   Slides stream's shared-file dependency too), then this PR.

## Discipline ledger (every gap a gate caught, honestly)

- The coverage-floor breach above — the largest catch of this session,
  caught by running `make verify` for real rather than trusting the local
  module-scoped coverage number (79%) looked "close enough" against a
  repo-wide floor whose exact margin the charter had already named as
  thin.
- The `pytest-cov` exit-code-0-on-FAIL defect — found while investigating
  the coverage breach, not hunted for; named rather than silently worked
  around by re-reading the printed message instead of trusting the exit
  code alone.
- A `uv.lock` diff from `uv sync --all-extras` (needed locally to install
  `google-api-python-client` into a fresh dev venv) was caught twice before
  staging — once after the first `uv sync`, once again after a later
  `uv run` regenerated it — and reverted both times with
  `git checkout -- uv.lock` rather than committed by habit alongside the
  real diff.
- Six `ruff format` line-length violations in the mutation-branch test
  methods (added in a batch via a small Python rewrite script, not by
  hand) were caught by `make verify`'s own format-check step on the first
  full run and fixed before the final commit — not shipped and fixed
  later.

— filed by the STREAM seat, `feat/google-sheets` @ `04bfa674`, PR
https://github.com/zeroemployeeorg/zeocore/pull/17
