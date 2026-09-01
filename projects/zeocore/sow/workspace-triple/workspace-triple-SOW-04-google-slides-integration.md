---
sow: workspace-triple
n: 4
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/wt-slides-work
branch: feat/google-slides
last_host: matormini-01.local
last_head_sow_repo: c4aa25a7
last_head_work_repo: 9af5744b89a94ce94630d4b91d5f7fa9c2b8a9a1
issue_first: true
resume_cost: 1
next_three_acts: ["Master reviews and gates zeocore PR #16 (based on prep/sheets-slides-shared-files, not main)", "if approved, Master merges prep/sheets-slides-shared-files first (it already carries the concurrent Sheets stream's shared-file dependency), then this PR", "the escape-hatch method RULING-406 decision 6 still owes, if a future SOW wants it for Slides"]
supersedes:
requested_by: "spawn brief citing RULING-408 (projects/zeocore/ruling/RULING-408-workspace-designs-decided.md, ACTIVE) DESIGN-04 for the curated method list, and workspace-triple SOW-03's own next_three_acts naming Sheets/Docs/Slides as chartered follow-ons against gate one"
ledger:
  - claim: slides-v1-curated-surface-implemented-get-create-batchupdate
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "pytest tests/test_integrations/google/slides -> 90 passed. get_presentation/create_presentation/batch_update each wrap presentations.get/create/batchUpdate exactly per RULING-408 DESIGN-04 approach B (3 of 5 Slides methods, omitting both thumbnail methods). Verified by reading src/zeo_core/integrations/google/slides/service.py in full before commit, not merely running the suite."
    gate: "RULING-408 DESIGN-04"
  - claim: order-preservation-not-index-sort-the-thing-this-brief-was-about
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "SlidesRequestBuilder.build() returns list(self._requests) -- no sorted() call anywhere in the module. Mutation-tested LIVE this session: changed build() to sorted(self._requests, key=lambda r: next(iter(r))) (alphabetical-by-request-kind, the plausible 'fix' the module docstring warns against), ran tests/test_integrations/google/slides/test_request_builder.py + test_service.py::TestGoogleSlidesServiceBatchUpdate -> 4 tests failed with real assertion errors (a createShape request referencing objectId slide_1 sorted BEFORE the createSlide request that creates it -- wrong element at wrong position, same bar as the Docs precedent's own mutation test, not a crash). Reverted to list(self._requests), re-ran the same tests -> all green, git diff --stat showed zero diff on the file post-revert (clean revert, not a stray edit)."
    gate: "RULING-408 DESIGN-03 approach B; charter's explicit 'do not copy the Docs builder's sort' requirement; charter's mutation-testing requirement"
  - claim: objectid-charset-and-scope-verified-live-not-assumed
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "Fetched the Slides v1 discovery document live (revision 20260828, matching RULING-408's own cited revision) via certifi-backed SSL. Confirmed: CreateSlideRequest.objectId field description (start [a-zA-Z0-9_], remainder [a-zA-Z0-9_:-], length 5-50) -- new_object_id()'s docstring was corrected mid-session after the first draft mis-paraphrased this constraint (caught by re-reading the fetched field description against what was written, not by trusting the paraphrase). Also confirmed presentations resource methods == ['get','batchUpdate','create'] (3 of the 5-method 'methods' plus a nested 'pages' resource), Request union == 44 kinds (matches RULING-408's cited count), and auth.oauth2.scopes contains both 'auth/presentations' and 'auth/presentations.readonly' verbatim, confirming the SCOPES class attribute against the live source rather than the brief's paraphrase alone."
    gate: "charter's explicit narrower-than-/auth/drive clause (RULING-405/406); charter's instruction to verify DESIGN docs against the mechanism"
  - claim: deferred-config-fresh-directory-construction-never-raises-home-and-cwd-both-redirected
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "tests/test_integrations/google/slides/test_service.py::TestGoogleSlidesServiceFreshDirectoryConstruction -- monkeypatch.setenv('HOME', <fresh tmp_path subdir>) AND monkeypatch.chdir(<a different fresh tmp_path subdir>), no config file, no repo; GoogleSlidesService() constructs without raising. Stricter than SOW-03's own Docs precedent, which redirected cwd only -- this SOW also redirects HOME per the charter's explicit 'never the real home directory' instruction, since credential_paths.py's own default resolution can reach into HOME."
    gate: "charter's RELEASE-bar acceptance criterion"
  - claim: scope-narrower-than-drive
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "GoogleSlidesService.SCOPES == ['https://www.googleapis.com/auth/presentations'] -- asserted directly in test_init_scope_is_narrower_than_drive, which also asserts .../auth/drive is NOT in the scope list. auth/presentations (read-write, needed for create+batchUpdate) chosen over auth/presentations.readonly since create/batchUpdate require write, matching Docs' own SOW-03 reasoning for auth/documents over auth/documents.readonly."
    gate: "RULING-408 item 5 (RULING-405/406's narrower-than-Drive clause)"
  - claim: config-dispatch-untouched-tests-verify-the-already-shared-file-landed-arm
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "git diff origin/prep/sheets-slides-shared-files..9af5744b --stat touches ONLY the 12 new files under src/zeo_core/integrations/google/slides/ and tests/test_integrations/google/slides/ -- zero lines touched in config.py, pyproject.toml, auth.py, credential_paths.py, or integrations/google/sheets/ (the concurrent Sheets stream's territory, confirmed live via a real feat/google-sheets worktree present at /private/tmp/wt-sheets-work at spawn time). tests/test_integrations/google/slides/test_config.py exercises the already-landed 'slides' arm in GoogleConfigProvider's three dispatch points without adding to them, plus a regression proof that drive/mail/calendar/docs' own resolved config output is unchanged."
    gate: "spawn brief's explicit do-not-touch list; RULING-406 decision 2's shared-file-lands-once principle"
  - claim: mock-boundary-is-the-google-sdk-not-the-method-under-test
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "test_get_presentation_calls_sdk_with_presentation_id patches googleapiclient.discovery.build (not service.get_presentation itself) and asserts service.slides_service.presentations().get.assert_called_with(presentationId='pres123') -- same mock-boundary convention as docs/test_service.py, per RULING-235."
    gate: "RULING-235"
  - claim: make-verify-green-at-release-bar-90-percent-floor-mypy-strict-clean-own-worktree-no-shared-tree-hazard
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "make verify -> 2817 passed, 4 skipped, coverage 90.13%% (floor 90.0%%), mypy --strict clean (0 errors across 565 source files), ruff check clean, ruff format clean, arch-check 5/5 contracts kept, hygiene-check/hygiene-secrets/plugin-boundary all clean. Run in a DEDICATED git worktree (/private/tmp/wt-slides-work, `git worktree add ... -b feat/google-slides origin/prep/sheets-slides-shared-files`) per the charter's explicit instruction, not the shared main checkout -- git status confirmed clean before and after the run; uv.lock was twice dirtied by local `uv sync`/`uv run` and twice `git checkout --`'d back to its committed content before staging, so the commit carries only the 12 new slides/ files."
    gate: "RULING-410 (release bar); make verify; charter's explicit own-worktree instruction"
  - claim: no-version-changelog-or-tag-touched
    state: SHIPPED
    commit: zeocore@9af5744b
    check: "git diff origin/prep/sheets-slides-shared-files...9af5744b --stat -- pyproject.toml, CHANGELOG.md, RELEASE_NOTES.md, .github/workflows/publish.yml all show zero hits. pyproject.toml's google.slides entry point and GoogleSlidesConfig were already present on the prep branch this PR is based on, not added here."
    gate: "charter's explicit hard exclusion: no version bump, no CHANGELOG, no tag"
---

# SOW-04 — the Google Slides integration (`slides.v1`: get / create / batchUpdate)

**Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD

## What this is

Spawned under `workspace-triple` directly (not a re-routed charter, unlike SOW-03's own
correction) to build the Slides leg of the workspace triple RULING-406/RULING-408 already
authorized: `GoogleSlidesService`
(`src/zeo_core/integrations/google/slides/service.py`), curated per RULING-408 DESIGN-04
approach B to 3 of Slides' 5 methods (`get`/`create`/`batchUpdate`, omitting both
thumbnail-generation methods), built on top of `prep/sheets-slides-shared-files` (zeocore
PR #15's shared-file branch — `GoogleSlidesConfig` and the `google.slides` entry point,
which a concurrent Sheets stream also depends on) without touching that branch's files
further.

**What this is explicitly NOT**: not a re-litigation of DESIGN-02/03/04 (read in full
before writing any code, per the charter's explicit instruction — cited by section in the
ledger above); not the Sheets integration (a concurrent stream's own territory, confirmed
live at spawn time via a real `feat/google-sheets` worktree already checked out at
`/private/tmp/wt-sheets-work`); not an escape-hatch method (RULING-406 decision 6 names one
as still owed, not built here); not a release act (no version bump, no CHANGELOG, no tag).

## The one thing this charter was actually about

The charter's own words: *"THE MOST IMPORTANT THING IN THIS BRIEF — do not copy the Docs
builder's sort."* `docs/request_builder.py` (SOW-03, on trunk) reverse-sorts `batchUpdate`
requests by body-anchoring index, because Docs represents content as a flat sequence whose
indices shift under mutation. **Slides has no such hazard and an opposite one**: objects
are addressed by a stable, caller-assignable `objectId` — confirmed live against the
Slides v1 discovery document (revision `20260828`, matching RULING-408's own cited
revision): `CreateSlideRequest.objectId` is real, user-supplied, and unique within the
presentation. A batch commonly has request N+1 reference an `objectId` request N just
created (e.g. `createSlide` then `createShape` whose `elementProperties.pageObjectId`
points at the slide just created). Reordering by any key — including the Docs-style
index-sort — breaks that reference chain.

`SlidesRequestBuilder.build()` therefore returns `list(self._requests)`: no `sorted()`
call anywhere in the module. The guard is named explicitly in the module's own docstring,
at the point a future maintainer might otherwise "fix" it by analogy with Docs, with the
full rationale for why that fix would be a regression. This is mutation-tested, not merely
asserted: `build()` was temporarily changed to `sorted(self._requests, key=lambda r:
next(iter(r)))` (alphabetical-by-request-kind — a plausible "helpful" reordering).
4 tests went **red** with real assertion errors — a `createShape` request sorted before
the `createSlide` request that creates the `objectId` it references, the same
"wrong-element-at-wrong-position, not a crash" bar SOW-03's own mutation test set. The sort
was then reverted and the same tests re-ran green; `git diff --stat` on the file showed
zero diff afterward, confirming a clean revert rather than a stray edit landing.

## The rest of the work

`GoogleSlidesService`, built to RULING-408's four decided designs, mirroring
`docs/service.py`'s structural shape (error-handling try/except nesting, deferred-config
`__init__`) while diverging on the one policy above:

- **DESIGN-04 approach B**: 3 of 5 Slides methods (`get`/`create`/`batchUpdate`), no
  escape hatch built here (RULING-406 decision 6 leaves it owed, not assigned to this SOW).
- **item 4 (deferred config)**: mirrors `google/docs/service.py`/`google/mail/service.py` —
  construction never raises from a fresh directory with no config file; only
  `initialize()` can fail. Tested with **both** `HOME` and `cwd` redirected into fresh,
  empty `tmp_path` subdirectories (stricter than SOW-03's own precedent, which redirected
  `cwd` only) — the charter's acceptance criterion says "never the real home directory"
  explicitly, and `credential_paths.py`'s default resolution can reach into `HOME`.
- **item 5 (narrowed scope)**: `https://www.googleapis.com/auth/presentations`, verified
  live in the discovery document's `auth.oauth2.scopes` alongside
  `auth/presentations.readonly` — both exist exactly as the charter described, and the
  read-write one is chosen since `create`/`batchUpdate` need write.
- **DESIGN-02 leaf typing**: `Color`, the one leaf type Slides needs from the four
  DESIGN-02 named (`GridRange`/`Color`/`TextFormat`/`NumberFormat`), re-implemented in
  `slides/models.py` rather than imported from `docs.models` — same shared Workspace wire
  shape, but DESIGN-03 ruled each API's package is its own, not shared, and that boundary
  extends to the small leaf models that travel with a package. Slides wraps it
  `opaqueColor`-keyed (Docs uses `color`-keyed) — both verified against real Workspace API
  behavior, not invented.
- **`new_object_id()`**: a caller-safe `objectId` generator (`f"{prefix}_{uuid4().hex}"`),
  added because a caller building a create-then-reference chain needs a collision-safe id
  to assign, and hand-rolling one against the discovery document's charset/length rule
  (start `[a-zA-Z0-9_]`, remainder `+[:-]`, length 5–50) is exactly the kind of detail this
  package should not push onto every caller. Verified against the live field description,
  not assumed — the first draft's docstring mis-paraphrased the charset ("at most 50,
  non-empty" instead of the real 5–50-inclusive range) and was corrected after re-reading
  the fetched JSON rather than trusting the paraphrase.

`GoogleConfigProvider`/`pyproject.toml` are **untouched** — `GoogleSlidesConfig` and the
`google.slides` entry point were already landed on `prep/sheets-slides-shared-files`
(zeocore PR #15) for the concurrent Sheets stream's shared benefit before this SOW began;
`git diff origin/prep/sheets-slides-shared-files..9af5744b --stat` shows exactly the 12 new
`slides/` files and nothing else.

## Worktree discipline (the hazard SOW-03 hit, avoided by construction here)

SOW-03's own closeout named a real shared-working-tree collision with a concurrent
Bluesky stream. This SOW was spawned with an explicit instruction to avoid that class of
hazard by construction: all work happened in a dedicated `git worktree`
(`/private/tmp/wt-slides-work`, `git worktree add ... -b feat/google-slides
origin/prep/sheets-slides-shared-files`), never the shared main checkout — confirmed live
at spawn time to already hold a concurrent Bluesky-stream's uncommitted work
(`?? src/zeo_core/integrations/social/`) and a checked-out `feat/google-sheets` worktree
for the concurrent Sheets stream. `git status --short` was clean in the dedicated worktree
before and after `make verify`. The one recurring friction: `uv sync`/`uv run` twice
touched `uv.lock` locally (binary diff per this repo's `.gitattributes`) — both times
reverted with `git checkout -- uv.lock` before staging, confirmed via `git status --short`
showing only the intended 12 files before commit.

## What's owed, not done here (`restaufwand: 1`)

1. **Master review and gate of zeocore PR #16** — based on `prep/sheets-slides-shared-files`
   (not `main`), since that is what this branch forked from; the prep branch itself still
   needs to land before or alongside this PR. This stream does not merge to trunk.

(The escape-hatch method RULING-406 decision 6 names is explicitly NOT this SOW's owed
work — it was never assigned here, and DESIGN-04's curated-surface-plus-escape-hatch
split leaves it to whichever future SOW actually needs raw-request access beyond
`create`/`get`/`batchUpdate`.)

## Anything contradicting the charter

Nothing found that contradicts it. Two small corrections made mid-session, both to this
SOW's own draft output rather than to the charter: the `new_object_id()` docstring's first
draft mis-paraphrased the Slides `objectId` charset (said "at most 50, non-empty" instead
of the real "5–50 characters inclusive"), caught and fixed by re-reading the live-fetched
discovery JSON rather than trusting the paraphrase; and the charter's own citation of
`auth/presentations`/`auth/presentations.readonly` was independently re-verified live
against `auth.oauth2.scopes` rather than taken on the brief's word, and matched exactly.

— filed by the STREAM seat, `feat/google-slides` @ `9af5744b`, PR
https://github.com/zeroemployeeorg/zeocore/pull/16
