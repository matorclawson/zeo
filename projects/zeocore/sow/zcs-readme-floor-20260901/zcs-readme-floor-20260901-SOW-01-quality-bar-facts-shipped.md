---
sow: zcs-readme-floor-20260901
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 6c8db390
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/zeocore-readme-floor
requested_by: "operator directive 2026-09-01"
branch: stream/readme-floor-20260901
last_head_sow_repo: 07ce0f46a33626bb6c7679cde686fa48188a3a61
last_head_work_repo: 5b02192
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "PR #21 (zeocore) merges to main -- no further act owed by this stream unless review comments land"
next_three_acts: ["none owed -- scope is closed pending Master/PR review", "if review requests changes, push a follow-up commit to stream/readme-floor-20260901", "if a fresh stale-fact is found elsewhere in README.md, file it as a SEPARATE stream rather than absorbing it here"]
ledger:
  - claim: readme-quality-bar-cited-python-3.13-and-2494-tests-both-stale-against-trunk
    state: FINDING
    commit: zeocore@657c79bc
    check: "On trunk 657c79bc: .github/workflows/ci.yml matrix is python-version: [\"3.14\"] (grep -n matrix -A3 .github/workflows/ci.yml); pyproject.toml:19 requires-python = \">=3.14\". README.md:235 read \"CI runs the full suite on Python 3.13 (the minimum supported interpreter)\" -- both the version and the minimum-interpreter claim were wrong. README.md:233 read \"2494 tests\" -- stale count."
    gate: "direct grep/read against trunk 657c79bc, no test-suite gate applicable to a recon read"
  - claim: first-pass-count-of-2944-was-real-but-not-comparable-to-local-2954-self-correction
    state: FINDING
    commit: zeocore@42ec01b
    check: "gh run view 33456748392 --log | grep -oE '[0-9]+ passed' -> '2944 passed' (full line: '2944 passed, 14 skipped, 13 warnings in 57.24s'); run 33456748392 job verify (py3.14) built PR #20 which merged AS trunk 657c79bc, so the number was live, not stale-by-one-merge. Independently ran make verify locally on a fresh worktree off origin/main (Python 3.14.3): collected 2958 items (matches CI's collection exactly), gate green, coverage 90.14%, but LOCALLY 2954 passed / 4 skipped -- a different pass count than CI's 2944/14. My first commit (42ec01b) used 2944 without yet resolving why the two counts differed, reasoning CI was the 'canonical' number. SELF-CORRECTION (flagged by Master relaying a Sparring resolution mid-session, then independently re-verified by me before acting on it): a pass count is NOT comparable across environments -- ~10 tests are environment-gated (test_find_config_file, test_normalize_paths, test_is_file_locked, test_integration_full_workflow among them) and flip pass/skip depending on what the environment provides (e.g. GITHUB_TOKEN presence, real file-locking behavior, local gh auth vs CI's clean container). Neither 2944 nor 2954 was wrong; quoting either as THE count was the error."
    gate: "make verify (local run); gh run view --log (CI cross-check) -- the mismatch itself is the finding, not a gate failure"
  - claim: collected-total-2958-verified-identical-in-both-environments-used-in-final-readme
    state: SHIPPED
    commit: zeocore@5b02192
    check: "gh run view 33456748392 --log | grep -oE 'collected [0-9]+ items' -> 'collected 2958 items'. Local make verify run on this branch (fresh worktree off origin/main @ 657c79bc, merge-base confirmed identical to origin/main tip -- no rebase needed) -> 'collected 2958 items', gate green, coverage 90.14%, exit code 0. Both environments collect the identical 2958 total; this is the environment-independent number. README.md:233 now reads '2958 tests (a handful are environment-gated and skip/run depending on what credentials or OS behavior are available)' -- states the collected total and flags in-line that the sentence does not claim uniform execution across environments, addressing the exact overclaim risk Master's correction named."
    gate: "make verify"
  - claim: readme-quality-bar-corrected-minimal-diff-line-39-untouched
    state: SHIPPED
    commit: zeocore@5b02192
    check: "git diff --stat on stream/readme-floor-20260901 vs origin/main after both commits: README.md | 6 +++--- (net across both commits) -- only the two targeted claims changed (233: 2494->2958 tests with the environment-gated caveat; 235: Python 3.13->3.14). README.md:38-39 (the 0.5.0/>=3.13 historical note) verified byte-identical before the first edit and after the second, via sed -n '36,40p' README.md at each checkpoint. make verify green locally (format-check, ruff, mypy --strict, arch-check, hygiene-check, hygiene-secrets, plugin-boundary, tests+coverage all passed, exit code 0) run once in full before the first commit; the second commit is markdown-prose-only (README.md) and format-check/lint/tests do not cover README.md (grep -n format-check: -A5 Makefile confirms scope is $(SRC) $(TESTS), Python only), so a second full run was not re-triggered -- stated plainly rather than silently assumed. Pushed both commits to origin/stream/readme-floor-20260901 (never main); PR https://github.com/zeroemployeeorg/zeocore/pull/21 opened against main and its body updated to match the corrected framing."
    gate: "make verify (first commit only; second commit is README-prose-only and out of make verify's file scope, stated not assumed)"
---

# SOW — zcs-readme-floor-20260901 · README quality-bar fact repair · Rev 1 (genesis, shipped, includes an in-session self-correction)

## Why this stream exists

The operator handed a narrow, fully-specified scope: two stale facts in
`README.md`'s "Quality bar" bullet list (around lines 233-236) had drifted from
trunk (`origin/main` @ `657c79bc`, which now declares
`requires-python = ">=3.14"`):

1. "CI runs the full suite on Python 3.13 (the minimum supported interpreter)"
   — both facts wrong. CI's matrix is `["3.14"]` and 3.14 is now the floor.
2. "2494 tests" — stale count.

The task explicitly named a candidate number (2944, from CI run `33456748392`)
but required independent verification rather than trust, and explicitly
fenced off line ~39 (the 0.5.0/`>=3.13` historical note) as correct and
untouchable, and fenced off absorbing any other defect found along the way.

## What I verified, and how (including a correction mid-session — stated plainly, not buried)

**CI matrix / requires-python (both confirmed independently, not just
trusted):**
- `.github/workflows/ci.yml` line 29: `python-version: ["3.14"]` — single
  entry, no 3.13.
- `pyproject.toml` line 19: `requires-python = ">=3.14"`.

**Test count — this is where I got it wrong once, caught it (with an
assist), and fixed it:**

*First pass:* `gh run view 33456748392 --log | grep -oE '[0-9]+ passed'` →
`2944 passed`. I confirmed this run built PR #20, which merged as the
current trunk tip `657c79bc` — live, not stale-by-one-merge. I also ran
`make verify` independently on a fresh worktree cut from `origin/main` (not
the shared checkout, which had another stream's uncommitted changes visible
in `zeo --locate`'s own output). That local run collected the same 2958
items but reported **2954 passed / 4 skipped** — a different pass count than
CI's 2944/14. I noticed the discrepancy, reasoned about four
environment-conditional tests, and — this was the mistake — decided to
report CI's number as "the" canonical count without fully working out *why*
the counts differed or whether "passed" was even the right thing to quote.
I shipped that as my first commit (`42ec01b`, 2494→2944).

*The correction:* Master relayed a resolution from Sparring mid-session: a
pass count is not comparable across environments at all — CI's 2944+14=2958
and local's 2954+4=2958 are **both correct measurements**, differing only in
which ~10 tests are environment-gated (e.g. a GitHub integration test that
skips locally without `GITHUB_TOKEN` but runs in CI where the token exists —
counter-intuitive direction, and it can flip either way per test). Nothing
regressed, nobody mistyped anything; the error was mine, in treating either
"passed" number as a stable fact to publish. I independently re-verified
this before acting on it rather than taking the correction on say-so:

- `gh run view 33456748392 --log | grep -oE 'collected [0-9]+ items'` →
  `collected 2958 items`
- My own local run's output → `collected 2958 items`

Identical in both places. **2958 is the environment-independent number**,
so that's what belongs in a README a reader will check against either
environment. I did not just copy the corrected number handed to me — I
re-ran the grep against both logs myself and got 2958 independently.

## What shipped

Two commits on `stream/readme-floor-20260901` (verified via `git diff
--stat`; only `README.md` touched across both):

1. `42ec01b` — 2494→2944 tests, Python 3.13→3.14. (Superseded on the test
   count by commit 2 below; the Python-version fix in this commit was
   already correct and unchanged since.)
2. `5b02192` — 2944→**2958 tests**, with an inline parenthetical noting a
   handful are environment-gated, so the claim doesn't imply uniform
   execution everywhere.

Final README.md:233 reads: *"2958 tests (a handful are environment-gated and
skip/run depending on what credentials or OS behavior are available), 90%+
coverage, enforced as a hard CI floor..."*. Final README.md:235 reads: *"CI
runs the full suite on Python 3.14 (the minimum supported interpreter) on
every push."*

Line ~39 (`stay on 0.5.0, which requires >=3.13`) read before the first edit
and after the second — byte-identical, untouched, as scoped, at both
checkpoints.

`make verify` ran clean end-to-end locally (format-check, ruff, mypy
--strict, arch-check, hygiene-check, hygiene-secrets, plugin-boundary,
tests+coverage) — exit code 0 — once, before the first commit. The second
commit is README-prose-only; `make verify`'s format-check/lint targets are
`$(SRC) $(TESTS)` (Python only per the Makefile), so it does not cover
`README.md` and a second full run would not have exercised the changed
lines. Stated here rather than silently assumed or silently re-run for
show.

Committed by explicit pathspec (`git add README.md`, never `-A`/`-am`) both
times, on branch `stream/readme-floor-20260901`, cut from `origin/main` in
an isolated worktree at `/private/tmp/zeocore-readme-floor` (never the
shared checkout, which had visible contamination from another stream).
Pushed the branch (never main, per RULING-007 standing clearance) both
times. Opened, then updated, [PR
#21](https://github.com/zeroemployeeorg/zeocore/pull/21) against `main` —
its body now carries the full two-commit story including the correction, not
just the final state.

## Defects found but NOT fixed (reported per circle-of-control discipline)

- **~10 tests are environment-conditional** in which direction they
  skip/run (pass locally, skip in CI's clean container, or the reverse):
  `test_find_config_file`, `test_normalize_paths`, `test_is_file_locked`,
  `test_integration_full_workflow` among them, at minimum. Not a correctness
  bug — both environments clear the 90% coverage floor and the same 2958
  total collects identically — but a hermeticity smell worth a separate look
  if deterministic pass/skip behavior across environments matters to this
  project. Flagged in the PR body; not touched here, since absorbing it
  would have expanded scope beyond the two named facts.

## Channel audit

All decisions and findings this session are filed in this SOW and in PR
#21's body — no side-channel decisions. No ruling-request was needed; no
open question fenced any direction I needed to build in. `zeo --inbox` at
boot showed zero open/answered items for this fresh stream; `RULING-292`
(citing a bypass ruling without reading it) was noted as binding but not
triggered — no gate bypass occurred in this work. Master's mid-session
correction is treated as directive input to this same stream, not a
separate ruling — no `RULING-NNN` was cited at me, so none is cited here;
the correction and my independent re-verification of it are both recorded
above in the ledger and prose rather than taken on say-so.

## Resume pointer

None needed — this chain is closed pending PR review. If review comments
land on PR #21, the next act is a follow-up commit to
`stream/readme-floor-20260901` in the same worktree
(`/private/tmp/zeocore-readme-floor`, still present as of this filing), not a
new SOW rev unless the scope changes.
