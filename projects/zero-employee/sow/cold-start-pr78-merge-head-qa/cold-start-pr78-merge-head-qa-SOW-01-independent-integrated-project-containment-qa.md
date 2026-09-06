---
sow: cold-start-pr78-merge-head-qa
n: 1
schema_rev: 17
project: zero-employee
incarnation: f2ac78a1
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: "integrated PR 78 head f2ac11a passes independent byte identity, identifier and symlink refusal, append/idempotence, full local gate, hosted exact-head, and implementation-SOW truthfulness review"
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-cold-start-pr78-merge-head-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-cold-start-pr78-exact-qa-f2ac
branch: stream/cold-start-project-containment/runtime-01
last_host: matormini-01.local
last_head_sow_repo: 1ff055d5204d9d55ae86dc463d95b6aa85078c7d
last_head_work_repo: f2ac11a604f633d56353b9832b75f2396f39bceb
requested_by: "Principal exact-head independent QA directive 2026-09-06"
ledger:
  - claim: integrated-project-identifier-and-path-containment-passes-independent-qa
    state: FINDING
    commit: zero-employee@f2ac11a604f633d56353b9832b75f2396f39bceb
    check: "80 focused tests GREEN; independent 18-value by 4-direct-API invalid matrix and 8-case CLI/direct symlink-component matrix GREEN with survey never invoked and corpus/outside snapshots unchanged"
    gate: "strict lower-kebab project validation and canonical no-symlink chain path execute before survey, chain lookup, or directory creation"
  - claim: valid-derived-and-append-idempotent-behavior-is-preserved
    state: FINDING
    commit: zero-employee@f2ac11a604f633d56353b9832b75f2396f39bceb
    check: "six explicit valid-name, derived-remote-slug, partial-to-full append, full-tail no-op, default supersession, and compatibility no-op cases GREEN; complete focused suite 80 passed"
    gate: "strict refusal does not normalize explicit aliases or regress valid append-only routing"
  - claim: integrated-head-gates-and-record-are-exact-and-truthful
    state: FINDING
    commit: zero-employee@f2ac11a604f633d56353b9832b75f2396f39bceb
    check: "four blob IDs match 92935d9 pairwise; main-parent diff is exactly four repair paths; combined merge diff has no resolution paths; make verify GREEN with 1144 passed, 1 documented unrelated skip, isolated distribution, and every Go package; PR 78 exact-head hosted Python Go macOS Unit 1 and zeo SUCCESS"
    gate: "implementation SOW-02 a00c630 on PR 571 accurately records the merge-head transition, blob IDs, inherited main delta, hosted state, and closed effects"
---

# Cold-start PR #78 integrated-head independent QA — PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

Immutable runtime SHA `f2ac11a604f633d56353b9832b75f2396f39bceb`
receives an independent **PASS for the bounded project-identifier and cold-start
chain containment repair**. PR #78 and its remote branch both resolved to that
exact SHA at final review. No P0 or P1 defect was found.

This PASS is not a ruling, approval, merge authority, or authorization for live
effects. No product file was edited. No service, account, setting, registry,
provider, actor, production path, ruleset, or canary was touched. Behavioral
tests used only isolated test and temporary-directory fixtures.

## 2. Integrated-head and exact-diff proof

The merge head has parents `92935d9cba2113b2070dc68663f0b9e7264227fb`
and `dbfddcf4f8ff7bb69cf738fbb269f75211f68439`. All four repair
blobs are byte-identical between the repair parent and merge head:

- `.release/cold-start-project-containment.md`: `fef0640e498f7361dfb5695ae6555e814b146239`
- `src/zero_employee/cli.py`: `cfe9103cb3ea6025d198b9b4a9f63acde0965897`
- `src/zero_employee/cold_start.py`: `5609f86c58a6d903d045303a79ce829beaaa528d`
- `tests/test_cold_start.py`: `2c72a3f9414043d71f4726fbe290dea5488ca09e`

The merge-head diff against its main parent remains exactly those four paths,
216 insertions and 9 deletions. The combined merge diff contains no resolution
path, so integration introduced no hidden conflict edit. The release fragment
accurately describes strict explicit identifiers, canonical containment, and
preserved derived lowercase-kebab behavior; the release gate reports `patch
covers 1 public path` against the real integrated diff.

## 3. Validation order and direct API proof

The CLI distinguishes an absent project override from an explicitly empty one,
then calls `cold_start_chain_dir` before existing-chain inspection or
`run_full_survey`. That function validates an already-canonical lowercase
kebab identifier, resolves the complete chain below the canonical corpus root,
requires containment, and rejects a symlink at every existing descendant
component. Direct chain enumeration and tail inspection use the same path
function. The direct writer validates the project and chain before `mkdir`.

The focused suite passed all 80 tests. Its invalid CLI cases replace the survey
with a must-not-run function and snapshot the corpus before and after absolute,
relative/traversal, POSIX/Windows separator, whitespace, case, underscore,
repeated-hyphen, space, Unicode, and empty forms. Missing project values and an
invalid Unicode-only derived slug also refuse without survey or write. Direct
writer and within/outside-corpus project aliases refuse with unchanged
snapshots.

An independent matrix expanded this evidence to 18 invalid values, including
`./relative`, a combining Unicode form, and NUL. Each value was passed through
`cold_start_chain_dir`, `existing_cold_start_sows`,
`latest_cold_start_is_full`, and `write_ist_aufnahme_sow`; all 72 calls refused
and the filesystem remained byte-identical.

## 4. Symlink and valid-behavior proof

An independent eight-case matrix placed symlinks at each existing component:
`projects`, the project directory, `sow`, and `cold-start`, with each alias
pointing once within and once beyond the corpus. Both the direct path API and
CLI refused every case. The injected survey never ran, and snapshots of the
corpus and outside target remained unchanged.

Six explicitly selected preservation tests passed for live corpus identifiers,
remote-derived slugging, partial SOW-01 to digest-bound full SOW-02 append,
default partial-tail supersession, full-tail successful no-op, and compatibility
no-op. The original partial file remains byte-identical, and ordinal collision
tests in the full focused suite still refuse instead of retrying a later number.

## 5. Full and hosted gates

`make verify` passed at exact merge head: formatting and lint green; the release
fragment covered its one public path; 1,144 Python tests passed with one explicit
pre-existing sibling-org digest-hook skip; wheel/sdist isolation and installed
entry point passed; every Go package passed under race. The skip does not cover
cold-start behavior.

PR #78 `headRefOid` and the remote branch equalled
`f2ac11a604f633d56353b9832b75f2396f39bceb`. Hosted Python, Go, macOS Unit 1,
and ZEO checks all succeeded; deep governance was expected-skipped.

## 6. Implementation-record review

Implementation SOW-01 at `c5ac381e8e46ce5646aeb2a882044c7596bd69a6`
truthfully records the pre-integration repair head and local evidence. It does
not float to the later merge head. Append-only SOW-02 at
`a00c6300214055aa381184cc7722a95063ffde7b` on org PR #571 correctly records
the target transition to `f2ac11a`, all four pairwise blob IDs, the inherited
main delta, exact hosted status, and closed-effect boundary. PR #571 itself was
exact-head hosted-ZEO green when reviewed.

## 7. Resume pointer and channel audit

Principal may accept or reject exactly runtime
`f2ac11a604f633d56353b9832b75f2396f39bceb`. Any later runtime-head change
requires fresh integration review. Merge and all external effects remain
separate decisions.

All decisions, ruling requests, and findings from this QA are durably filed:
yes. There is no ruling request.
