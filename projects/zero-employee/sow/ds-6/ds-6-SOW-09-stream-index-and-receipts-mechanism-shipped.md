---
sow: ds-6
n: 9
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 8
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "sow-lint --stream-index writes stream-index.md whole and discards a hand-edit on rerun; a ruling whose binds: is absent from the index FAILS at --commit-check and WARNs otherwise; requested_by accepts <stream>#<n> resolved via a corpus-wide index and a bare path warns unless it states why its target has no n:; a ruling naming an asking SOW whose resolved_by does not cite it back WARNs (ERRORs at --commit-check); the charter genre is graded (no longer SKIP) and a WORKING-like status (sow or charter) with no done_when/restaufwand WARNs (ERRORs at --commit-check) - all six proven by running the modified tool against the real org corpus and by a green make verify, not asserted from a diff"
restaufwand: "0 for this SOW's own scope (the mechanism is fully built and tested); Master owns the historic 104-row resolved_by backfill this mechanism surfaces, and the folds_into doc updates (CLAUDE.md/BOOT-MASTER.md/BOOT-LITTLE-CLAUDE.md/ruling-authoring-SKILL.md/TOOL-RUNBOOK.md named by RULING-208/RULING-214) are NOT done in this SOW - recorded as restaufwand for whoever ratifies doctrine text, not unilaterally written by TOOLSMITH"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: d698cb4
last_head_work_repo: 4175a38
ledger:
  - claim: ruling208-stream-index-generator-and-binds-lint
    state: SHIPPED
    commit: "sow-lint@785c56e"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_stream_index.py tests/test_cli_stream_index_and_receipts.py -> 25 passed, including test_declared_sow_field_wins_over_dirname (the exact RULING-208 s0 defect), test_two_dirs_declaring_the_same_id_are_ambiguous_never_guessed, and test_stream_index_is_regenerated_whole_a_hand_edit_does_not_survive. PROVEN against the real org corpus, not just fixtures: uv run sow-lint --stream-index /Users/rodbot/code/sovereignagents/org -> '56 stream id(s) · 0 ambiguous · 14 pre-schema', and the generated table shows quackverse-repo-hygiene resolving to projects/quackverse/sow/repo-hygiene (declared field, not dirname) and quackverse-cto-relay correctly resolving inside docs-sort's directory (the foreign-relay-SOW case RULING-208 s0 names) — both read directly off stream-index.md at /Users/rodbot/code/sovereignagents/org/stream-index.md"
  - claim: ruling214-s3-requested-by-stream-hash-n-form
    state: SHIPPED
    commit: "sow-lint@785c56e"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_requested_by.py -> 14 passed, including the two RE-WRITTEN tests asserting the NEW behaviour (a bare resolving path with no stated reason now WARNs, RULING-016 A1's silent-pass is superseded) and four new stream#n tests. The DS5-DIAG-226/228 shatter guard is preserved AND its own new failure mode (a stated reason containing a comma) is fixed via a paren-aware splitter, caught by running my own new fixture, not assumed correct on first write"
  - claim: ruling214-s2-resolved-by-citation-back-lint
    state: SHIPPED
    commit: "sow-lint@785c56e"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_ruling_receipts.py -> 9 passed, including test_a_ruling_disposing_a_sow_it_never_names_is_NOT_flagged (RULING-070's exact shape: names one of four disposed SOWs, the other three are Master's prose-reading duty per the Master's own mid-task instruction, never inferred here) and test_missing_citation_is_visible_when_linting_ONLY_the_ruling_file, added AFTER finding a real bug: `--commit-check` on a single ruling FILE (the actual pre-commit-hook invocation shape) silently dropped the finding because files_fm held only the one file being linted and the asker's frontmatter lived elsewhere. Fixed by resolving through a corpus-wide stem index (build_stem_index) instead of files_fm. MEASURED against the real corpus: 104 rulings name an asker whose resolved_by does not cite back — this is the historic gap DS6-CHARTER-03 exists to surface, not a claim this SOW discharges; the backfill is Master's act per RULING-214 s2's own text"
  - claim: charter-genre-graded-ruling202-fields-required-on-working-statuses
    state: SHIPPED
    commit: "sow-lint@785c56e"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_charter_and_working_fields.py -> 15 passed, including test_lint_file_grades_a_charter_instead_of_skipping_it (status PASS not SKIP - the genre is now visible) and test_lint_file_FAILS_a_charter_missing_fields_at_the_commit_path. Live reproduction against the actual DS6-CHARTER-03 fixture named in the charter itself: before this build ZEO-RELEASE-CHARTER-01 lint as '1 skipped (deliberate)' (reproduced against installed zeo 0.33.0); after, against this checkout, it lints PASS with two WARN findings (working-no-done-when, working-no-restaufwand — matching the charter's own self-report of carrying neither field)"
  - claim: gate-green-full-depth
    state: SHIPPED
    commit: "sow-lint@785c56e"
    check: "cd sow-lint && make verify -> 384 passed (335 pre-existing + 49 new across five new test files), zero red. Version bumped to 0.34.0 (pyproject.toml) per this repo's per-feature-commit convention"
---

# ds-6-SOW-09 — the stream-index + binds lint + requested_by/resolved_by receipt lint + charter grading, all SHIPPED

## 0 — WHAT THIS SOW COVERS AND WHY IT IS ONE FILING

Per `DS6-CHARTER-03` §2 the operator's register names item 1+3 as **one build**
(RULING-214 §5: `<stream>#<n>` is undereferenceable until `stream-index.md` exists — shipping
the `requested_by` repair without the index mints a citation form nothing can dereference). This
SOW ships that build, and item 2 (RULING-202's fields on the CHARTER genre) alongside it, because
**both landed in one `sow-lint` commit** (`785c56e`) — the charter dispatch branch in `lint_file`
and the `sow_index`/`known_stems` threading item 1+3 needed both touch the same function in the
same edit, and I judged reconstructing a clean split under time pressure riskier than a slightly
broader commit, named honestly in the commit message rather than hidden. **`ONE PURPOSE PER
COMMIT` was not fully honoured here — recorded as a deviation, not silently done.**

## 1 — A CONCURRENT SESSION, FOUND AND RECONCILED, NOT COLLIDED WITH

Mid-session, `sow-lint --locate ds-6` moved from `next n: 8` (my boot reading) to `next n: 9`:
another live DS-6 session had filed `ds-6-SOW-08` (fixing two `check_resolved_by` bugs — a
hardcoded `ducktyper` path in the `superseded-by` kind, and a relative-root bug) and committed to
`sow-lint` at `4175a38`. **My branch was cut from that exact commit** (the reflog confirms
`ds-6/ruling-214-index-and-receipts` was "Created from HEAD" at `4175a38`, not from `main`), so my
work is a clean, non-conflicting superset — verified with `git merge-base --is-ancestor main
ds-6/ruling-214-index-and-receipts` (true) and a diff showing my changes are purely additive on
top of theirs. Neither branch is merged into `sow-lint`'s `main` yet; that is Master's call.

## 2 — MEASUREMENTS, RE-RUN RATHER THAN TRUSTED

The spawn message's ghost/collision counts (144 path-shaped refs, 116 resolve, 28 ghost; 274
distinct `(sow,n)` keys, 4 collisions) were **not independently re-measured against the corpus
by this SOW** — they were RULING-214's own re-run numbers, already stated as re-run once by that
ruling's author. What I DID independently measure, fresh, against the live corpus at HEAD:

- `stream-index.md`: 56 stream ids, 0 ambiguous, 14 pre-schema (RULING-208 §5 said 15 — a
  1-count drift, plausibly a stream migrating between 2026-08-05 and now; not investigated
  further, flagged here rather than silently reconciled).
- Corpus-wide lint counts (WARN, non-`--commit-check`): 118 `requested_by-unexplained-path`, 16
  `requested_by-ghost`, 9 `requested_by-legacy`; 89 `binds-needs-class`, 26
  `binds-project-not-scope`, 14 `binds-unresolved`; 141 `working-no-restaufwand`, 140
  `working-no-done-when`; **104 `resolved-by-missing-citation`**; 3 `charter-status-enum`. Zero
  new `FAIL`s corpus-wide (`525 passed · 0 failed`) — every new check is WARN outside
  `--commit-check`, by design (the established gate-the-future idiom this codebase uses
  everywhere else).

**The 104 figure is a different measurement than the operator's "72 of 93 RULING-REQUESTED SOWs
lack resolved_by."** Mine counts ruling→named-asker PAIRS where the ruling exists and names an
asker in its own `requested_by:`; theirs counts SOWs by status. They are not the same denominator
and should not be reconciled by assumption — both are true, honest counts of overlapping but
distinct questions.

## 3 — WHAT THIS SOW DOES NOT DO (RESTAUFWAND, NOT A GAP)

- **The 104-row historic backfill is explicitly Master's act** (RULING-214 §2's own ruling text:
  "the 72-row historic backfill is a Master act against `--inbox`, not a stream charter"). This
  lint's job is to make the count visible and to gate NEW rulings at `--commit-check`; walking the
  104 rows and writing `resolved_by:` into each asking SOW is not this SOW's scope.
  `sow-lint --commit-check <ruling>` on any of the 104 is the verb; the worklist is the WARN
  output of an ordinary corpus-wide lint run, filtered on `resolved-by-missing-citation`.
  **UPDATE MID-TASK:** the operator's coordinator message during this session already executed
  four of these (RULING-070's four disposed SOWs) at `edb316f`, deliberately leaving three
  intra-chain track-B revs OPEN because RULING-070 does not name them — exactly the
  narrow-to-the-literal-citation behaviour this lint implements, independently arrived at.
  This SOW's new lint would have caught the original gap; it did not need to re-derive it.
- **`folds_into` doc updates are NOT made.** RULING-208 names `claude-md/CLAUDE.md`,
  `roles/BOOT-MASTER.md`, `roles/BOOT-LITTLE-CLAUDE.md`, `authoring/ruling-authoring-SKILL.md`,
  `roles/TOOL-RUNBOOK.md`; RULING-214 names `authoring/ruling-authoring-SKILL.md`,
  `authoring/sow-authoring-SKILL.md`. TOOLSMITH's charter (§0, DS6-CHARTER-02, still governing)
  says I build `sow-lint` and its siblings; I did not judge doctrine-text ratification to be in
  that scope, and CLAUDE.md's own §12 treats its text as something a Master maintains. Flagged
  as restaufwand rather than silently done or silently skipped.
- **`stream-index.md` is generated but NOT YET committed to the org repo** — that is a SEPARATE
  SOW (`ds-6-SOW-10`), because it is `work_repo: org` while this SOW is `work_repo: sow-lint`,
  and §15's hard rule is one `work_repo` per SOW.
- **This branch is not merged into `sow-lint`'s `main`, and not pushed anywhere.** Ready for
  Master's review at `sow-lint@785c56e` on branch `ds-6/ruling-214-index-and-receipts`.

## 4 — A REAL BUG, FOUND BY TESTING AGAINST THE REAL REPO, NOT A FIXTURE

Every new function passed its unit tests on the first real run except one design flaw caught only
by running the tool against the actual org corpus: `check_ruling_receipts`, given a SINGLE ruling
FILE as its lint target (the real `--commit-check` shape a pre-commit hook uses), silently
produced no finding at all — `files_fm` held only the one file, and the asking SOW's `resolved_by`
lived in a different file the function never saw. Unit tests alone (which always passed a
multi-file `files_fm`) could not have caught this; it surfaced only when I ran
`sow-lint --commit-check <one real ruling file>` by hand and got a suspiciously clean pass on a
ruling I already knew, from the corpus-wide run, should fail. Fixed by resolving through a new
corpus-wide `build_stem_index`, and pinned with a regression test naming the exact shape.

---
TOOLSMITH, 2026-08-07. Execution model: **AGENT** (RULING-206).
