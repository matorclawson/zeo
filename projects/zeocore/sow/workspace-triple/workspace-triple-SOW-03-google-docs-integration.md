---
sow: workspace-triple
n: 3
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: feat/google-docs-integration
last_host: matormini-01.local
last_head_sow_repo: 331c8e85
last_head_work_repo: 37448fab309b497655b5a3d969260bf6a9a872a8
issue_first: true
resume_cost: 1
next_three_acts: ["Master reviews and gates PR zeocore#9", "if approved, Master merges (no stream merges to trunk)", "Bluesky stream (social-connectors) picks up the Google Doc read path for the operator demo"]
supersedes:
requested_by: "operator directive (Google Doc -> Bluesky demo, spawned under stream social-connectors); Master's charter addendum mid-session moved acceptance to a RELEASE bar citing RULING-410 (org PR #193, not yet merged at filing time) and RULING-408 (projects/zeocore/ruling/RULING-408-workspace-designs-decided.md, ACTIVE) for the governing design decisions"
ledger:
  - claim: docs-v1-curated-surface-implemented-get-create-batchupdate
    state: SHIPPED
    commit: zeocore@37448fab
    check: "pytest tests/test_integrations/google/docs -> 107 passed. get_document/create_document/batch_update each wrap documents.get/create/batchUpdate exactly per RULING-408 DESIGN-04 approach B (3 of 3 Docs methods, no escape hatch needed for this API). Verified by reading src/zeo_core/integrations/google/docs/service.py in full before commit, not merely running the suite."
    gate: "RULING-408 DESIGN-04"
  - claim: deferred-config-fresh-directory-construction-never-raises
    state: SHIPPED
    commit: zeocore@37448fab
    check: "tests/test_integrations/google/docs/test_service.py::TestGoogleDocsServiceFreshDirectoryConstruction::test_fresh_directory_construction_does_not_raise -- monkeypatch.chdir(tmp_path) with no config file, no repo; GoogleDocsService() constructs without raising. Config resolution, GoogleAuthProvider construction, and googleapiclient.discovery.build all deferred into initialize(), matching google/mail/service.py's pattern, NOT drive/calendar's eager __init__ resolution -- read at the bytes, not inferred."
    gate: "RULING-408 item 4"
  - claim: scope-narrower-than-drive
    state: SHIPPED
    commit: zeocore@37448fab
    check: "GoogleDocsService.SCOPES == ['https://www.googleapis.com/auth/documents'] -- asserted directly in test_init_scope_is_narrower_than_drive, which also asserts .../auth/drive is NOT in the scope list. auth/documents (read-write, needed for create+batchUpdate) chosen over the narrower auth/documents.readonly since create/batchUpdate require write."
    gate: "RULING-408 item 5"
  - claim: recursive-text-extraction-descends-into-nested-tables-not-just-flat-paragraphs
    state: SHIPPED
    commit: zeocore@37448fab
    check: "test_extract_text_nested_table_descends_recursively (tests/test_integrations/google/docs/test_service.py) constructs a fixture with a table containing paragraphs nested inside tableRows/tableCells and asserts the flattened text includes the nested content -- proves the walk actually recurses (_extract_structural_elements_text -> _extract_table_text -> _extract_structural_elements_text) rather than only handling top-level paragraphs. This is the read path the Google Doc -> Bluesky demo depends on."
    gate: "operator demo requirement, this stream's original charter"
  - claim: batchupdate-requests-reverse-sorted-by-body-anchoring-index
    state: SHIPPED
    commit: zeocore@37448fab
    check: "DocsRequestBuilder.build() calls sorted(self._requests, key=_request_sort_index, reverse=True). Mutation-tested LIVE this session: removed reverse=True, ran tests/test_integrations/google/docs/test_request_builder.py + test_service.py::TestGoogleDocsServiceBatchUpdate -> 4 tests failed with real assertion errors (e.g. assert 10 == 30, assert 5 == 20 -- wrong element at wrong position, not a crash). Restored reverse=True, re-ran the same 17 tests -> all green. Both the break and the restore were executed, not asserted."
    gate: "RULING-408 DESIGN-03 approach B; charter's mutation-testing requirement"
  - claim: index-free-convenience-methods-never-require-caller-supplied-index
    state: SHIPPED
    commit: zeocore@37448fab
    check: "replace_text builds a single replaceAllText request (matches by string, never an offset). append_text uses insertText with endOfSegmentLocation: {} (no segmentId => end of document body), requiring no prior get() call to compute an end index. Both proven by test_replace_text_never_requires_caller_supplied_index and test_append_text_never_requires_caller_supplied_index -- neither test constructs or passes an index anywhere in the call."
    gate: "RULING-408 DESIGN-03 approach B"
  - claim: config-dispatch-extended-additively-existing-services-untouched
    state: SHIPPED
    commit: zeocore@37448fab
    check: "git diff shows GoogleDocsConfig + a 'docs' key added to GoogleConfigProvider's three existing dispatch points (_config_models, _add_service_specific_defaults, get_default_config) in google/config.py -- same shape as the existing drive/mail/calendar entries, zero lines changed in drive/service.py, calendar/service.py, mail/service.py, auth.py, or credential_paths.py. TestConfigDispatchRegression (test_config.py) asserts calendar/drive/mail's own config models are byte-identical to before this change."
    gate: "spawn brief's explicit do-not-touch list"
  - claim: mock-boundary-is-the-google-sdk-not-the-method-under-test
    state: SHIPPED
    commit: zeocore@37448fab
    check: "test_get_document_calls_sdk_with_document_id patches googleapiclient.discovery.build (not service.get_document itself) and asserts service.docs_service.documents().get.assert_called_with(documentId='doc123') -- proves the real implementation calls the SDK correctly, unlike drive/test_drive_service_download.py's test_download_file, which patches the method under test and was named in the spawn brief as the anti-pattern NOT to replicate."
    gate: "RULING-235"
  - claim: make-verify-green-at-release-bar-90-percent-floor-mypy-strict-clean
    state: SHIPPED
    commit: zeocore@37448fab
    check: "make verify -> 2644 passed, 4 skipped, coverage 90.10%% (floor 90.0%%), mypy --strict clean (0 errors across 534 source files), ruff check clean, ruff format clean. Run TWICE: once immediately after commit (caught nothing, foreign concurrent-stream files were still in the tree and blocking mypy on unrelated files), once after isolating this PR's own diff from a concurrent Bluesky stream's uncommitted work sharing the same working directory (git stash --keep-index on the shared files, untracked social/ moved aside to scratchpad and restored after), which is the true signal for this PR's own content."
    gate: "RULING-410 (release bar, cited in Master's charter addendum); make verify"
  - claim: self-correction-a-mutation-test-artifact-was-caught-before-review
    state: SHIPPED
    commit: zeocore@37448fab
    check: "First commit (9ff4a574) accidentally shipped DocsRequestBuilder.build() with reverse=True dropped -- an artifact of running the mutation test's break/restore sequence interleaved with staging/committing, so the intermediate broken state landed instead of the restored one. Caught by re-running the same tests against the pushed branch after the fact (git show HEAD:.../request_builder.py showed the broken sorted() call despite the working tree reading correctly), not by trusting the first commit's own message. Second commit (37448fab) is the one-line fix, with the mistake named plainly in its own message rather than silently amended away."
    gate: "RULING-004 s5 (append-dont-revert); this SOW's own discipline"
  - claim: no-version-changelog-or-tag-touched
    state: SHIPPED
    commit: zeocore@37448fab
    check: "git diff origin/main...37448fab --stat -- pyproject.toml [version], CHANGELOG.md, RELEASE_NOTES.md, .github/workflows/publish.yml all show zero hits. Only pyproject.toml lines touched are the [project.entry-points] table (one new google.docs line) and this PR's own dependency-adjacent config.py change; no [project].version line touched."
    gate: "Master's charter addendum: no version bump, no CHANGELOG edit, no tag -- those are release acts, sequenced after the demo, and reserved to Master"
---

# SOW-03 — the Google Docs integration (`docs.v1`: get / create / batchUpdate)

**Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD

## What this is, and what it corrects about its own spawn

I was spawned under stream `social-connectors` with a charter to add a single
`export_file` method to the existing `GoogleDriveService`, on the premise that a native
Google Doc has no bytes to download and `files().export` was the fix. Before writing any
code I re-read that premise against `drive/service.py` at the cited line and against
RULING-408 (already ACTIVE, decided the same day) and found the charter's own
"NOT the Docs integration" framing did not survive contact with what RULING-408 had
already ruled: DESIGN-04 approach B explicitly curated Docs' full 3-method surface
(`get`/`create`/`batchUpdate`) as *already-decided, implementable-today* scope, sitting
directly downstream of `workspace-triple` SOW-02 (gate one, SHIPPED), which named
"the three blocked integrations (Sheets/Docs/Slides) can now be chartered against a real
gate one" as its own next act. Mid-session, Master's own charter addendum confirmed the
correction explicitly and raised the acceptance bar to a release gate (citing RULING-410,
filed at org PR #193, not yet merged at the time of this filing) rather than overriding
the scope correction — the addendum's own words: "This does not change your scope (full
`docs.v1`: get with the recursive text-extraction walk, create, batchUpdate)."

**This SOW is filed under `workspace-triple`, not `social-connectors`, because the
governance that decided this exact shape — RULING-408 and its four DESIGN filings — is
`workspace-triple`'s own, and the structural precedent (calendar/drive/mail as siblings
under the same gate-one) is `workspace-triple`'s own.** `social-connectors` SOW-01..03
are Bluesky/LinkedIn/fresh-directory-alignment work — a different, unrelated substance
that happens to share a deadline (the same operator demo). Filing this under
`social-connectors` n:4 (as the original spawn brief instructed before Master's
addendum) would have hidden a `workspace-triple`-governed change inside a
thematically-unrelated stream; filing it here keeps the ledger's `gate:` citations
resolvable to the ruling that actually decided each claim.

**What this is explicitly NOT**: not the Drive `export_file` method from my original
charter (never written — caught and corrected before any code landed); not the full
Docs API surface (no escape hatch, no styling/image requests); not a release act (no
version bump, no CHANGELOG, no tag — Master's addendum reserved those explicitly).

## The work

`GoogleDocsService` (`src/zeo_core/integrations/google/docs/service.py`), built to
RULING-408's four decided designs:

- **DESIGN-04 approach B**: all 3 of Docs' methods (`get`/`create`/`batchUpdate`), no
  escape hatch needed for this API's small surface.
- **item 4 (deferred config)**: mirrors `google/mail/service.py`'s pattern — construction
  never raises from a fresh directory with no config file; only `initialize()` can fail,
  on genuinely missing credentials.
- **item 5 (narrowed scope)**: `https://www.googleapis.com/auth/documents`, not Drive's
  broader `.../auth/drive`.
- **DESIGN-03 approach B**: `DocsRequestBuilder` reverse-sorts `batchUpdate` requests by
  body-anchoring index (`location.index` / `range.startIndex`, index-free requests sort
  last), so an edit never invalidates the index a not-yet-applied lower-indexed edit
  depends on. `replace_text` (matches by string) and `append_text`
  (`endOfSegmentLocation`, no prior `get()` needed) are index-free by construction on top
  of it — the caller never computes or passes an index either way.
- **The demo-critical piece**: `get_document_text` recursively walks
  `body.content` — flat paragraphs, nested tables (`tableRows` → `tableCells` → each
  cell's own `content` list, recursively), and `tableOfContents` — concatenating every
  `textRun.content` in document order. Tested against a fixture with a table containing
  nested paragraphs, not just a flat top-level list, to prove the recursion actually
  descends rather than merely iterating the top level.

`GoogleConfigProvider` (`src/zeo_core/integrations/google/config.py`) gained a `"docs"`
entry in its three existing dispatch points (`_config_models`,
`_add_service_specific_defaults`, `get_default_config`) — additive, matching the
existing `drive`/`mail`/`calendar` entries' shape exactly. Zero lines touched in
`drive/service.py`, `calendar/service.py`, `mail/service.py`, `auth.py`, or
`credential_paths.py` — a concurrent stream owns those, per the original spawn brief's
explicit boundary, and that boundary held.

Entry point registered: `"google.docs" = "zeo_core.integrations.google.docs:create_integration"`
in `pyproject.toml`, one line, alongside the three existing Google entries.

## A hazard this session actually hit, not merely anticipated

`/Users/rodbot/code/zeroemployeeorg/zeocore` is a **shared working tree** — the
concurrent `social-connectors` Bluesky stream (SOW-02) was writing
`src/zeo_core/integrations/social/bluesky/` and editing `Makefile`, `.env.example`,
`pyproject.toml`, `uv.lock` in the same checkout, at the same time, on what turned out to
be no isolating worktree boundary between us. `git status` at one point showed all of
that stream's untracked and unstaged work sitting alongside mine. A same-file diff
(`pyproject.toml`) had genuinely interleaved hunks from both streams.

Handled by: `git add -p` to stage only my own hunk in the shared `pyproject.toml` file
(the entry-points table split cleanly at the line level); `git stash push --keep-index`
on the other shared tracked files (`Makefile`, `.env.example`, `uv.lock`) to get a true
`make verify` signal for my own diff without deleting or committing the other stream's
work; the untracked `social/` directories were moved to my scratchpad and restored
byte-for-byte afterward, never deleted. Every commit I made was checked against
`git log --oneline @{u}..HEAD` before push, and both pushes contained exactly my own
commits — no foreign commit was ever swept into this branch under my authorship.

## The mistake I caught in my own work, named plainly

The mutation-testing requirement asks to break a real guard, confirm red, then restore
it. I did that live against `DocsRequestBuilder.build()`'s `reverse=True` — removed it,
watched 4 tests fail with real, meaningful assertion errors (wrong element at the wrong
sorted position, not a crash), restored the line, reran, all green. But the working
tree's restore and my `git add`/`git commit` sequence raced: the first commit
(`zeocore@9ff4a574`) shipped the **broken, un-restored** state, silently, while its own
commit message (accurately describing what I *intended* and *had verified moments
earlier in the working tree*) claimed the fix was in. I caught this myself, after
pushing, by re-diffing `HEAD` against the working tree rather than trusting the first
commit's message — `git show HEAD:.../request_builder.py` still read
`sorted(self._requests, key=_request_sort_index)` with no `reverse=True`. Fixed with a
second commit (`zeocore@37448fab`) that names the mistake in its own message rather than
force-pushing a silent amend over already-pushed history. `make verify` was re-run
against the corrected `HEAD` after the fix, independently, a second time: 2644 passed,
coverage 90.10%.

This is the concrete argument for why "a diff proves text, only an experiment proves
behaviour" is not decoration: I had *already run the experiment* once (the mutation
test, live, correctly) and it was still not enough — the commit itself needed the same
scrutiny the code did, because a commit is also a claim, and claims need checks bound to
the actual artifact, not to the intention behind it.

## What's owed, not done here (`restaufwand: 2`)

1. **Master review and gate of zeocore PR #9** — this stream does not merge to trunk.
2. **The Bluesky stream's own read path**: this SOW ships the Google-Doc-read half of
   tomorrow's demo. The Bluesky-post half is `social-connectors` SOW-02's own scope,
   already SHIPPED per that stream's own ledger (Bluesky provider, credential handling,
   visibility acceptance) — wiring `get_document_text`'s output into a Bluesky post for
   the actual end-to-end demo walkthrough is the operator's own act at demo time
   (per `social-connectors` SOW-02's "operator-run" acceptance framing), not a further
   engineering task either stream owes.

## Discipline ledger (every gap a gate caught, honestly)

- mypy `--strict` was clean in isolation from the first run, but the repo-wide
  `make verify` was red on the FIRST attempt — not from my own code, but from the
  concurrent Bluesky stream's uncommitted, still-in-progress test files sharing the same
  tree. Distinguishing "my gate is red" from "the shared tree is red" cost real time and
  required the stash/move discipline documented above rather than a shortcut.
- One `# type: ignore[dict-item]` in my own test file was flagged as unused once the
  foreign noise was cleared — removed; a real, if minor, catch.
- The mutation-test push mistake above — the largest catch of this session, caught by my
  own post-push verification discipline, not by any external review.

— filed by the STREAM seat, `feat/google-docs-integration` @ `37448fab`, PR
https://github.com/zeroemployeeorg/zeocore/pull/9
