---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 44
n: 48
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 47
status: RULING-REQUESTED
resolved_by: "ruling: RULING-257"
lifecycle: RECON
issue_first: true
requested_by: "RULING-256 s8, naming the fs-module sibling PathResult/DataResult
  Optional-narrowing pattern as round21's candidate but explicitly stating it
  was 'named in passing, never reconned to charter depth' -- this SOW performs
  that recon, per the same discipline RULING-251 gave the google cluster and
  RULING-255 gave the IntegrationResult cluster before their rounds executed."
standdown_cause: null
standdown_ground: null
next_three_acts: null
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e8823b88
done_when: |
  N/A -- lifecycle: RECON, status: RULING-REQUESTED. This SOW's own done_when is
  satisfied at filing: a verified, corrected recon report exists for RULING-256's
  named candidate, with an explicit charter recommendation for Master. The
  eventual target (0 mypy errors on quack-core, coverage floor held) belongs to
  quackverse-lint-mypy-backlog's own execution rounds, not to this recon.
restaufwand: |
  0 code changes made (recon-only, no branch/worktree created, no commits to
  quackverse beyond this SOW's own filing in org). quackverse itself still
  carries 281 mypy strict errors, unchanged by this session. If Master charters
  round21 on this recon's 14/4 scope, the expected post-fix count is ~267 (281
  minus up to 14, exact delta depends on whether any downstream errors are
  incidentally resolved the way round20 saw one free clearance -- none
  anticipated here since no site in this cluster is upstream of another
  finding, unlike round20's dense test_mock.py:146 line). The two production
  sites found in the same file pair (download.py:48, drive/service.py:281) are
  a DIFFERENT root cause/risk class and are explicitly NOT part of this
  recommendation -- named here so a future round doesn't sweep them in by a
  blind grep across "everything matching str | None -> Path/join_path".
ledger:
  - claim: ground-truth-reverified-live-not-trusted-from-ruling-text
    state: FINDING
    commit: e8823b88
    gate: "git fetch origin; git merge-base --is-ancestor origin/main HEAD;
      fresh make lint / make typecheck / make test-fast / make test (coverage),
      all four, before any analysis"
    check: "git fetch origin: no drift. HEAD == origin/main exactly at
      e8823b88 (zero divergence, not just ancestor-of). Fresh make typecheck:
      281 errors in 80 files -- byte-identical to RULING-256's cited numbers.
      Fresh make lint: 0 errors. Fresh make test-fast: 1978 passed / 4 skipped
      / 0 failed -- byte-identical. Fresh make test (coverage): 90.07%,
      Required test coverage of 90% reached -- byte-identical. All four gates
      confirmed live, matching RULING-256 s0/s1 exactly, before any pattern
      analysis began."
  - claim: line-citation-drift-confirmed-284-not-283
    state: FINDING
    commit: e8823b88
    gate: "direct read of test_standalone.py lines 260-289 against the fresh
      typecheck log's own line number"
    check: "RULING-256 s2 cites test_standalone.py:283 for the fs-sibling
      candidate. The fresh make typecheck log places the union-attr finding
      at line 284 (`assert any(\"needle.txt\" in p for p in result.data)`),
      not 283 (`assert result.success is True`, the guard line immediately
      above -- unflagged, correctly no error). Read the file directly to
      confirm: line 283 is the guard, 284 is the flagged assertion. This
      matches Master's own first-pass live check exactly, cited in the spawn
      brief. Noted as ground-truth-wins-over-ruling-citation, consistent with
      this chain's own standing discipline (SOW-47 s1 did the same for
      round19's citations)."
  - claim: full-tree-census-union-attr-fs-sibling-pattern-4-sites-1-file-not-2
    state: FINDING
    commit: e8823b88
    gate: "python3 regex extraction over the full fresh make typecheck log
      (not grep-by-eye, not limited to the two files named in the spawn
      brief), cross-checked by direct source read of every matching line"
    check: "Regex-swept ALL union-attr findings in the 281-error log (19
      total) for the shape `Item \"None\" of \"(list[str]|dict[str, Any])
      | None\" has no attribute`, then filtered to quack-core/tests/test_fs/
      specifically (the true fs-sibling scope, distinct from unrelated
      union-attr hits on GitHubUser/GitHubRepo in
      tests/test_integrations/github/test_integration.py, Checksum/
      Provenance in tests/test_contracts/test_artifacts.py,
      ConfigProviderProtocol in google/mail/service.py, and
      DocumentConverter in pandoc/service.py -- all confirmed unrelated
      classes/root causes, correctly excluded). Result: exactly 4 sites, in
      exactly 1 file: test_utility_operations.py:113,114,248 and
      test_standalone.py:284 (the spawn brief's own count, corrected for
      the 283->284 drift). No additional fs-sibling union-attr sites found
      anywhere else in the tree -- the spawn brief's citation was already
      complete for this specific error-code/shape."
  - claim: full-tree-census-path-arg-type-pattern-14-sites-4-files-not-4-files-6-sites
    state: FINDING
    commit: e8823b88
    gate: "python3 regex extraction over the full fresh make typecheck log
      for the exact shapes `Argument 1 to \"Path\"`, `Argument 1 to
      \"join\"`, and `Argument 1 to \"join_path\"` with a str | None /
      DataResult[str] | None operand, whole quack-core/tests AND
      quack-core/src tree, not limited to the two files Master's first pass
      named"
    check: "Regex-swept ALL 42 arg-type findings for these three call
      shapes. Found 7 sites with the EXACT `Argument 1 to \"Path\" has
      incompatible type \"str | None\"` message (test_utility_operations.py:
      54,63,83,91 [4, matching Master's first-pass citation exactly],
      test_standalone.py:273,278 [2, matching], PLUS one Master's first pass
      did not name: test_full_pipeline.py:193 [1, new] -- test_full_pipeline.
      py:195 is a SIBLING finding on the same reused unnarrowed variable
      (`read_text(data_path)`, `Argument 1 to \"read_text\"`, different
      call but same root variable), found by reading the file around line
      193 rather than trusting the exact-message regex alone. Also found 2
      MORE sites Master's first pass did not name, a different call shape on
      the same design pattern: test_paths/test_service.py:290,294
      (`Argument 1 to \"join\"`, os.path.join(known_dir_result.path, ...),
      on a genuinely DIFFERENT sibling class -- core/paths/api/public/
      results.py's own PathResult, not core/fs/results.py's DataResult/
      OperationResult). Total in-scope test-file findings: 4 (utility_ops
      Path) + 2 (standalone Path) + 2 (full_pipeline Path+read_text) + 2
      (test_service join) = 10 arg-type findings across 4 files. Combined
      with the 4 union-attr findings (all in test_utility_operations.py/
      test_standalone.py, already counted in those files): FINAL COMBINED
      TOTAL 14 findings across 4 distinct files (test_utility_operations.py,
      test_standalone.py, test_full_pipeline.py, test_paths/test_service.py)
      -- 10 more findings and 2 more files than the spawn brief's own
      first-pass citation (4 sites/2 files), because the first pass had not
      yet swept the whole tree for the join/join_path variant or the
      test_full_pipeline.py site."
  - claim: two-production-sites-found-correctly-excluded-different-root-cause
    state: FINDING
    commit: e8823b88
    gate: "direct source read of both flagged production lines and their
      surrounding function bodies"
    check: "google/drive/operations/download.py:48 and
      google/drive/service.py:281 both flag `Argument 1 to \"join_path\" has
      incompatible type \"str | DataResult[str] | None\"` on a `temp_dir`
      local variable. Read both functions in full: `temp_dir` is assigned
      via `temp_dir_result.data if hasattr(temp_dir_result, \"data\") else
      temp_dir_result` -- a runtime hasattr-based duck-typing narrow, NOT a
      `.success`-guarded Pydantic-field read. This is a materially different
      shape from every in-scope site (which all have a `.success`/`.ok`
      truth check immediately adjacent, guaranteeing the field is populated
      per the class's own contract). It is also PRODUCTION source, not a
      test -- an assert-style narrow here changes runtime behavior on
      failure (raises instead of propagating), same risk-class distinction
      RULING-255 named for the already-excluded
      google/drive/service.py:903-904 site. Excluded from this
      recommendation on both grounds: different fix shape needed (isinstance
      narrowing or a signature/typing fix, not a mechanical assert) AND
      different risk class (production runtime behavior, not test-only)."
  - claim: fix-idiom-confirmed-uniform-across-all-14-in-scope-sites
    state: FINDING
    commit: e8823b88
    gate: "direct source read of every one of the 14 flagged lines plus
      immediate surrounding context (the guard line above, the class
      definition each field belongs to), not assumed transferable from
      round20's precedent by field-name resemblance alone"
    check: "Read quack_core/core/fs/results.py in full (225+ lines):
      OperationResult.meta: dict[str, Any] | None (line 60),
      DataResult.data: T | None (line 201) -- both Pydantic Optional
      fields on a BaseModel, same design pattern as round20's
      IntegrationResult. Read quack_core/core/paths/api/public/results.py
      in full: PathResult.path: str | None (line 26) -- a DIFFERENT,
      SIBLING class in a different module (core/paths, not core/fs), same
      design pattern (Optional field + .success guard), confirming this is
      genuinely a two-class cluster, not a single-class one. Every one of
      the 14 sites was read with its guard context: all 14 have a
      `.success is True` (or bare `.success`, test_service.py's own idiom)
      truth check on the immediately preceding or same-block line, exactly
      the same shape as round20's `assert X is not None` idiom's own
      precondition. No site found where the narrow would mask a real bug
      or assert past a legitimate-None runtime value -- confirmed by
      reading the guard adjacent to each site, not assumed from the field
      type alone (same discipline as the round20 recon's s4). One
      idiom-shape note: 4 of the 14 lines are downstream REUSES of an
      already-flagged variable on a later line within the same test
      (test_utility_operations.py:113/114 both read the same `result.data`;
      test_full_pipeline.py:193/195 both read the same `data_path`;
      test_service.py:290/294 both read the same `known_dir_result.path`) --
      meaning a SINGLE `assert X is not None` per test clears TWO flagged
      lines each in 3 of the 4 files, so the fix requires inserting fewer
      than 14 new assert lines (roughly 10 unique assert insertions across
      14 findings), same 'one assert can clear multiple downstream lines'
      shape already seen and handled in round20 (test_mock.py's dense line,
      though there the fix needed a local-extraction rather than a flat
      assert -- here no site needs anything beyond the flat idiom, since
      every reuse is of the SAME already-in-scope expression, not a second
      fresh call)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 44 (n:48) — recon: fs-sibling PathResult/DataResult cluster is 14 findings across 4 files (not 4/2), charter recommended

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** RECON — **Supersedes:** Rev 43 (n:47, round20 handover)

## 0 — charter and scope

Spawned per RULING-256 s8: the `fs`-module sibling `PathResult`/`DataResult`
Optional-narrowing pattern was named as round21's candidate but explicitly
**not** reconned to charter depth ("named in passing"). This SOW performs
that recon, same discipline RULING-251 gave the `google` cluster and
RULING-255 gave the `IntegrationResult` cluster before their rounds executed.
Recon only — no branch, no worktree, no commits to `quackverse`, nothing
fixed.

The spawn brief carried Master's own first-pass live check, which flagged
two things to verify rather than trust: (1) RULING-256's own line citation
for `test_standalone.py` (283) is stale against a fresh log (should be 284),
and (2) the true fs-sibling pattern splits into two distinct mypy error
codes (`union-attr` on iteration/`.get()`, and `arg-type` on `Path(...)`
calls) that may be one cluster or two, and the `arg-type` sub-pattern looked
undercounted from a first pass of only 2 files.

## 1 — ground truth, reverified live

`git fetch origin`: no drift. `HEAD == origin/main` exactly at `e8823b88`
(zero divergence, not just ancestor-of). All four gates re-run fresh before
any analysis, matching RULING-256 exactly:

| gate | result |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **281 errors / 80 files** |
| `make test-fast` | 1978 passed / 4 skipped / 0 failed |
| `make test` (coverage) | **90.07%**, floor reached |

## 2 — citation drift confirmed

`RULING-256` §2 cites `test_standalone.py:283`. The fresh log places the
`union-attr` finding at **line 284**
(`assert any("needle.txt" in p for p in result.data)`); line 283 is the
unflagged guard (`assert result.success is True`) immediately above.
Ground truth wins over the ruling's own citation, per this chain's standing
discipline (SOW-47 §1 did the same correction for round19's citations).

## 3 — full-tree census, not limited to the two named files

Regex-swept the **entire** fresh 281-error log (not grep-by-eye, not scoped
to `test_utility_operations.py`/`test_standalone.py` alone) for both
candidate shapes, then hand-read every matching line's context.

### 3a — `union-attr` sub-pattern: 4 findings, 1 file

| file | lines | field | shape |
|---|---|---|---|
| `test_fs/test_utility_operations.py` | 113, 114 | `DataResult.data: list[str] \| None` | `for p in result.data` (not iterable) |
| `test_fs/test_utility_operations.py` | 248 | `OperationResult.meta: dict[str, Any] \| None` | `result.meta.get(...)` |
| `test_fs/test_standalone.py` | 284 | `DataResult.data: list[str] \| None` | `for p in result.data` |

Swept all 19 `union-attr` findings tree-wide for this shape; the only other
hits (`github/test_integration.py` ×7, `test_contracts/test_artifacts.py`
×4, `google/mail/service.py` ×1, `pandoc/service.py` ×1,
`google/drive/service.py:903-904` ×2 [RULING-255's own named exclusion])
are confirmed **unrelated classes/root causes** — `GitHubUser`/`GitHubRepo`,
`Checksum`/`Provenance`, `ConfigProviderProtocol`, `DocumentConverter`, and
the already-excluded `dict[str, Any] | None` local in `drive/service.py`.
No fs-sibling `union-attr` site exists outside these 4 — the spawn brief's
own citation was already complete for this specific shape.

### 3b — `arg-type` sub-pattern: 10 findings, 4 files (undercounted at 6/2 in the first pass)

| file | lines | field | shape |
|---|---|---|---|
| `test_fs/test_utility_operations.py` | 54, 63, 83, 91 | `DataResult.data: T \| None` | `Path(result.data)` |
| `test_fs/test_standalone.py` | 273, 278 | `DataResult.data: T \| None` | `Path(result.data)` |
| `test_integration/test_full_pipeline.py` | 193, 195 | `paths.api.public.PathResult.path: str \| None` | `Path(data_path)`, `read_text(data_path)` (same unnarrowed variable, two call sites) |
| `test_paths/test_service.py` | 290, 294 | `paths.api.public.PathResult.path: str \| None` | `os.path.join(known_dir_result.path, ...)` (two call sites, same variable) |

The first-pass citation (`test_utility_operations.py:54,63,83,91` and
`test_standalone.py:273,278` — 6 sites, 2 files) missed **4 more sites in 2
more files**: `test_full_pipeline.py:193,195` and
`test_paths/test_service.py:290,294`. The latter two are on a **genuinely
different sibling class** — `core/paths/api/public/results.py`'s own
`PathResult.path: str | None` (read in full, line 26), not
`core/fs/results.py`'s `DataResult`/`OperationResult` — same design pattern,
different module, different class.

### 3c — combined total: 14 findings, 4 files

`test_utility_operations.py` (7: 4 arg-type + 3 union-attr) +
`test_standalone.py` (3: 2 arg-type + 1 union-attr) +
`test_full_pipeline.py` (2 arg-type) + `test_paths/test_service.py`
(2 arg-type) = **14 findings across 4 distinct files**.

## 4 — root cause: two sibling classes, one idiom

Read both result-model modules in full:

- `quack_core/core/fs/results.py`: `OperationResult.meta: dict[str, Any] |
  None` (line 60), `DataResult.data: T | None` (line 201, `Generic[T]`,
  resolves to `str`/`list[str]` per call site) — both Pydantic `BaseModel`
  Optional fields.
- `quack_core/core/paths/api/public/results.py`: `PathResult.path: str |
  None` (line 26) — a **separate class in a separate module**, same shape
  (`Optional` field + `.success` guard), not literally the same class as
  either `core/fs/results.py`'s `PathResult` (yes, there are two differently
  -scoped classes named `PathResult` in this codebase — `core/fs/results.py:
  206` and `core/paths/api/public/results.py:15` — confirmed distinct via
  full read of both files, not assumed from the name alone) or `DataResult`.

**This is genuinely a two-class, one-idiom cluster** — not a single class
like round20's `IntegrationResult`/`AuthResult` (which were at least both in
`integrations/core/results.py`). Read every one of the 14 sites with its
guard context: all 14 have a `.success is True` (or bare `.success`) truth
check on the immediately preceding line or same block, guaranteeing (per
the production code's own contract, same as round20's s4 discipline) the
field is populated at that point. No site found where the narrow would mask
a real bug.

**Idiom**: `assert X is not None` immediately after the `.success` guard,
identical to round20's precedent (SOW-42/45/47). **Multi-clear note**: 4 of
the 14 flagged lines are a second read of an already-in-scope variable
within the same test (`test_utility_operations.py:113`/`114` both read
`result.data`; `test_full_pipeline.py:193`/`195` both read `data_path`;
`test_service.py:290`/`294` both read `known_dir_result.path`) — one assert
clears two flagged lines in 3 of the 4 files, so the fix needs roughly 10
unique assert insertions to clear all 14 findings, not 14. Unlike round20's
`test_mock.py:146` dense-line exception, **no site here needs more than the
flat idiom** — every reuse is of the same already-assert-narrowable
expression, not a second fresh function call.

## 5 — one exclusion, named explicitly (same shape as RULING-255's own)

`google/drive/operations/download.py:48` and `google/drive/service.py:281`
both flag `Argument 1 to "join_path" has incompatible type "str |
DataResult[str] | None"` on a `temp_dir` local. Read both functions in
full: `temp_dir` is assigned via
`temp_dir_result.data if hasattr(temp_dir_result, "data") else
temp_dir_result` — a **runtime `hasattr` duck-typing branch**, not a
`.success`-guarded field read. Materially different fix shape (needs
`isinstance` narrowing or a signature fix, not a mechanical assert) **and**
different risk class (**production source**, not test-only — an
assert-style narrow here changes runtime failure behavior). Same exclusion
logic RULING-255 applied to `drive/service.py:903-904`. **Not part of this
recommendation.**

Also swept `index` errors tree-wide as a cross-bucket check (same discipline
as the round20 recon's s3): found a **separate, larger** 30-finding cluster
(`Value of type "dict[str, object] | None" is not indexable` /
`"list[Mapping[Any, Any]] | None" is not indexable`, across
`google/drive/*` and `google/mail/*` test+source files) — this is raw
Google API response dict/list narrowing, a **different root-cause class**
from the `Result`-model Optional-field pattern (no `Result` class involved
at all — these are untyped API JSON responses). Named here as visible but
**out of scope for this recon**; would need its own dedicated recon if
pursued.

## 6 — size/risk assessment

- **14 findings, 4 files, all test-file-only.** Zero production-source
  changes in scope (the 2 production sites found are explicitly excluded,
  §5).
- **Coverage-neutral by construction** — test-file-only edits, same
  precedent as SOW-42/45/47.
- **One shared idiom** (`assert X is not None`), proven three times already
  in this chain, confirmed to transfer to both sibling classes here.
- **Genuinely smaller than round20** (14/4 vs 72/24) — a single-pass round,
  no split needed or offered.
- **Two-class nuance worth naming plainly**: this is not as clean a
  single-class story as round20's `IntegrationResult`/`AuthResult` pair (at
  least co-located in one module). Here, `core/fs/results.py`'s
  `DataResult`/`OperationResult` and `core/paths/api/public/results.py`'s
  `PathResult` are separate classes in separate modules that happen to share
  the exact same design pattern. Still **no per-site design fork** — every
  site uses the identical idiom regardless of which class it belongs to —
  so this does not block chartering, but a fixing round should not assume
  "one class" when reading the diff.

## 7 — recommendation to Master

**Charter round21 on this recon-verified 14-finding, 4-file cluster**, with
`google/drive/operations/download.py:48` and
`google/drive/service.py:281` explicitly excluded from scope (§5) — same
shape as RULING-255's own `drive/service.py:903-904` exclusion.

This is genuinely charter-ready by the same bar round20's own recon met:
root cause confirmed (two sibling Optional-field-on-BaseModel classes, both
read in full), fix idiom confirmed uniform across all 14 sites (sampled
100%, not spot-checked), zero regression risk identified at any site, no
per-site design fork. It is a **much smaller** round than round20 (14 vs 72
findings) — expect **281 → ~267** post-fix (exact delta depends on whether
mypy's per-line counting produces any incidental free clearances, none
anticipated here since no site is upstream of a second distinct finding the
way round20's `test_mock.py:146` was).

**This is one cluster, not two** — despite spanning two mypy error codes
(`union-attr`, `arg-type`) and two sibling classes, every site shares the
identical `.success`-guarded-Optional-field root cause and the identical
fix idiom. Splitting it would add coordination overhead without reducing
risk (same reasoning round20's own recon gave for keeping its 72/24 scope
as one pass).

**If Master prefers a smaller first bite**: the `union-attr` sub-pattern (4
findings, 1 file) and the `arg-type` sub-pattern (10 findings, 4 files,
including the 2 files the first pass missed) are independently coherent and
independently gate-verifiable, should a split be preferred — but at 14
findings total this round does not obviously need one.

**Not recommending the `index`-error Google-API cluster** (§5, 30 findings)
as part of this charter — different root-cause class, would need its own
dedicated recon.

## 8 — discipline ledger

- No code changes, no branch, no worktree created in `quackverse` —
  recon-only, per charter.
- `git stash`: zero uses, not attempted.
- All four gates (lint/typecheck/test-fast/coverage) re-run fresh, live,
  before any analysis — matched RULING-256's cited numbers exactly.
- All counting done programmatically (Python regex over the raw
  `make typecheck` log) and cross-checked by hand-reading every one of the
  14 in-scope source lines plus their guard context — not trusted from the
  spawn brief's first-pass citation, not trusted from RULING-256's own
  citation (which itself carried a one-line drift, corrected in §2).
- Explicit correction stated, not buried: the spawn brief's first-pass
  citation (4 sites/2 files for `arg-type`) undercounted by 4 sites/2 files;
  found via a full-tree sweep, not by re-reading the same two files harder.
- Two production-source sites found and explicitly excluded (§5), named so
  a future round doesn't sweep them in by a blind pattern match.
- Sibling-seat safety: `org` repo checked via `git status --short` before
  staging this SOW's own commit; only this file staged, by explicit
  pathspec.
- Channel audit: all findings and the charter recommendation are filed in
  this SOW, not chat prose. No exceptions.

## 9 — resume pointer

This chain's recon job is done at this filing. `status: RULING-REQUESTED`
— Master to decide whether to charter round21 on this 14/4 scope (§7). If
chartered, a continuing session should: re-verify `git merge-base
origin/main HEAD` fresh (main may have moved), run all four gates fresh,
create a fresh worktree/branch per this chain's convention, then apply the
`assert X is not None` idiom at all 14 sites (§4), respecting the §5
exclusion, and verify via positive two-way diff per round20's own
precedent (SOW-47 §3).

— quackverse-lint-mypy-backlog, recon for round 21, 2026-08-16
