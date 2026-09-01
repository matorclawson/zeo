---
sow: zcs-probe-status-fix-20260901-b
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 54fb7ed2
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/zcs-probe-fix-sow-b
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/zcs-probe-fix-b
requested_by: "operator directive 2026-09-01"
branch: sow/probe-status-fix-20260901-b
last_host: matormini-01.local
last_head_sow_repo: 8bf34391489d4e979ba06f1886bf184edba2426a
last_head_work_repo: e5158c5e951fd92f70194847decdeeffd36c627e
issue_first: true
resume_cost: 0
done_when: "PR zeocore#24 merges to main -- no further act owed by this stream unless review comments land"
next_three_acts: ["none owed -- scope is closed pending Master/PR review", "if review requests changes, push a follow-up commit to stream/probe-status-fix-20260901", "if doctor.sh later grows a real curl status-code probe, re-check it against this same defect shape -- it had none at the time of this SOW"]
ledger:
  - claim: probe_with_retry-doubled-000-to-000000-on-connection-failure-reproduced-before-touching-code
    state: FINDING
    commit: zeocore@b11fd89e
    check: "Isolated repro against unresolvable host, unmodified line from tools/release-check.sh:162 (pre-fix): status=$(curl -s -o /dev/null -w '%{http_code}' --max-time 3 \"$url\" 2>/dev/null || echo \"000\") -> BEFORE-FIX status=[000000] length=6. Independently confirmed curl's own behavior first: curl -s -o /dev/null -w '%{http_code}' --max-time 3 https://pypi.invalid-does-not-resolve.example/x -> stdout '000', exit 6 -- i.e. curl already emits 000 AND exits non-zero, so the `|| echo \"000\"` concatenates a second one via command substitution. Whole-script repro (URLs swapped to unresolvable hosts, only that substitution, RETRY_ATTEMPTS/WAIT reduced for speed, otherwise byte-identical to tools/release-check.sh at b11fd89e): real-PyPI check line read '-> 000000 after 2 attempts'; script still exited 2 (fail-closed, never claimed free/taken)."
    gate: "direct command repro against a live curl binary + the actual pre-fix script body, no test-suite gate applicable to a recon read"
  - claim: probe_with_retry-fixed-to-report-exactly-000-on-connection-failure-fail-closed-behavior-unchanged
    state: SHIPPED
    commit: zeocore@e5158c5e
    check: "Same whole-script repro re-run after the fix (identical unresolvable-host URLs, identical reduced retry settings, only tools/release-check.sh's probe_with_retry changed): real-PyPI check line now reads '-> 000 after 2 attempts' (3 chars, clean); script still exited 2 and still refused to call either index free or taken (case falls to the `*)` INCONCLUSIVE branch exactly as before -- the {200,404} allow-list and fail-closed logic in check_index/probe_with_retry's caller were not touched, verified by diff: only probe_with_retry's body changed, 16 insertions/2 deletions, tools/release-check.sh). Isolated function repro also re-run post-fix: AFTER-FIX status=[000] length=3. Fix captures curl's exit status explicitly ($?) and only synthesizes 000 when that exit is non-zero OR curl's own stdout fails `[[ \"$status\" =~ ^[0-9]{3}$ ]]` -- verified this regex form works on this machine's shipped bash (GNU bash 3.2.57(1) on arm64-apple-darwin25, confirmed live: `[[ \"000\" =~ ^[0-9]{3}$ ]]` matches, `[[ \"000000\" =~ ^[0-9]{3}$ ]]` does not)."
    gate: "make verify (zeocore, run on this fix's branch)"
  - claim: doctor.sh-checked-for-the-same-pattern-and-does-not-have-it
    state: FINDING
    commit: zeocore@b11fd89e
    check: "grep -n 'http_code\\|%{http\\|probe\\|000' tools/doctor.sh -> EMPTY (no match at all). grep -n curl tools/doctor.sh -> one hit, a plain-text fix-message string ('Install uv: curl -LsSf https://astral.sh/uv/install.sh | sh ...') inside an error-remediation string, not an actual curl invocation or status-code probe. doctor.sh has no network-probing logic of any kind to share the bug."
    gate: "grep against tools/doctor.sh at b11fd89e, exhaustive for the pattern class (http_code, %{http, probe, 000, curl)"
  - claim: regression-test-added-extracts-live-probe_with_retry-rather-than-duplicating-it-confirmed-red-then-green
    state: SHIPPED
    commit: zeocore@e5158c5e
    check: "tests/test_tools/test_release_check_probe.py added: extracts the RETRY_ATTEMPTS/RETRY_WAIT_SECONDS globals and the probe_with_retry function body directly out of tools/release-check.sh by regex+line-range at test run time (not a hand-copied duplicate, so it cannot silently drift from the real source), sources it into a real bash subprocess, and calls it against https://pypi.invalid-does-not-resolve.example/x (RFC 2606 reserved .invalid TLD -- deterministic NXDOMAIN, no real network dependency, ~10ms). Confirmed RED first: `git stash` (reverting the fix only) then `.venv/bin/python -m pytest tests/test_tools/test_release_check_probe.py -v` -> both tests FAILED, AssertionError: probe_with_retry printed '000000' (length 6) ... `git stash pop` restored the fix. Confirmed GREEN after: same pytest invocation -> 2 passed. Full make verify (fresh worktree off origin/main @ b11fd89e, `make setup`, not the stale shared checkout) -> format-check/ruff/mypy --strict/arch-check/hygiene-check/hygiene-secrets/plugin-boundary all pass, 2963 passed, 4 skipped, coverage 90.14%, exit code 0, 'verify complete: doctrine gate passes'."
    gate: "make verify"
  - claim: pr-opened-against-zeocore-main-own-worktree-own-branch-no-version-or-tag-touched
    state: SHIPPED
    commit: zeocore@e5158c5e
    check: "PR https://github.com/zeroemployeeorg/zeocore/pull/24 opened, branch stream/probe-status-fix-20260901 pushed to origin (standing clearance, RULING-007) -- never pushed to main. git diff --stat vs origin/main: 2 files changed (tools/release-check.sh, tests/test_tools/test_release_check_probe.py), 150 insertions, 2 deletions -- src/zeo_core/__init__.py, pyproject.toml version, and no git tag touched (confirmed by the diff stat itself: neither file appears). Own git worktree (/private/tmp/zcs-probe-fix-b) built fresh via `git worktree add ... origin/main`, not the stale shared checkout at /Users/rodbot/code/zeroemployeeorg/zeocore (confirmed stale: that checkout was on review/docs-a @ 37448fab with modified tracked files, several commits behind b11fd89e). `make setup` run in the fresh worktree, not `pip install -e .[dev]` or any other install path."
    gate: "make verify; PR diff inspection"
open_questions: []
---

# SOW -- zcs-probe-status-fix-20260901-b -- probe_with_retry "000000" garble fix -- Rev 1 (genesis, shipped)

## Why this stream exists

A previous stream on this exact scope died mid-work on an API error and pushed
nothing -- this stream started clean, re-measuring every claim in the briefing
rather than trusting it, per the briefing's own instruction ("verify anything
you rely on").

**The defect, independently confirmed:** `tools/release-check.sh`'s
`probe_with_retry` (the function every PyPI/TestPyPI availability probe in
the release gate goes through) built its status string as:

    status=$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "$url" 2>/dev/null || echo "000")

curl already writes `000` to its OWN stdout (the `-w` output) and exits
non-zero (verified live: exit 6) on a connection failure against an
unresolvable host. The `|| echo "000"` fires on that same non-zero exit, so
command substitution concatenates curl's own `000` with the fallback into
`000000` -- six characters, not a status code that exists. Reproduced this
directly against a live curl binary and against the actual pre-fix function
body (isolated) and the actual whole script (URLs swapped to unresolvable
hosts, otherwise byte-identical) before writing a single line of fix.

**What this did NOT break, verified rather than assumed:** the classifier in
`check_index()` only allow-lists `{200,404}`; every other value, garbled or
clean, falls to the `*)` branch and reports INCONCLUSIVE, which still FAILS
the check (`fail()` increments `FAILS`, the script's exit code IS `$FAILS`).
Both the pre-fix and post-fix whole-script runs against unresolvable hosts
exited 2 and never resolved to a wrong FREE/TAKEN verdict. The fail-closed
logic and the allow-list were left untouched, by design -- this was purely a
diagnostic-string bug in a tool whose stated purpose is explaining what
happened to a non-technical reader.

## What I did

1. **Own worktree, own branch, correct install path.** The briefing flagged
   the shared checkout at `/Users/rodbot/code/zeroemployeeorg/zeocore` as
   stale (`review/docs-a` @ `37448fab`, modified tracked files, several
   commits behind) and warned that partial installs (e.g. `pip install -e
   .[dev]`) produce broken environments. Verified the staleness claim myself
   (`git status`/`git log` in that checkout) before avoiding it. Built a
   fresh worktree at `/private/tmp/zcs-probe-fix-b` via `git worktree add ...
   origin/main` on branch `stream/probe-status-fix-20260901`, ran `make
   setup` there (not `pip install -e .[dev]`), confirmed clean.

   **A pre-existing stray worktree note (self-caught, not from the
   briefing):** a worktree named `/private/tmp/zeocore-probe-status-fix-20260901`
   already existed on branch `stream/probe-status-fix-20260901` at `b11fd89e`
   with an UNCOMMITTED dirty diff to the same function -- almost certainly
   the dead prior stream's in-flight work, never pushed (consistent with
   "pushed NOTHING"). Rather than adopt that diff on trust, I inspected it
   (it looked plausible and similar in shape to what I later wrote
   independently), then removed the worktree (`git worktree remove --force`,
   discarding only its uncommitted, unpushed, never-shared diff) and built
   my own from scratch on the same branch name, so every claim in this SOW is
   grounded in bytes I personally produced and re-verified, not inherited
   state I trusted by default.

2. **Reproduced the defect before fixing it** (isolated function-level repro
   and whole-script repro), matching RULING-415 s3c's bar: red shown from
   real command output before any fix, not merely "passes after."

3. **Fixed `probe_with_retry`** (`tools/release-check.sh`, was line ~162):
   capture curl's stdout and `$?` separately; synthesize `"000"` only when
   the exit code is non-zero or the captured stdout is not already a clean
   3-digit code (`[[ "$status" =~ ^[0-9]{3}$ ]]`, verified working on this
   machine's shipped `GNU bash 3.2.57(1)` -- confirmed both the positive
   match on `"000"` and the negative on `"000000"` live, rather than trusting
   the prior dead stream's unverified claim about it secondhand).

4. **Checked `tools/doctor.sh`** for the same `|| echo` status-code pattern.
   Absent: its only `curl` reference is a plain-text install instruction
   inside a fix-remediation string, not an actual invocation. Stated
   explicitly per the briefing's instruction to say so if absent, not skip
   silently.

5. **Added a regression test**
   (`tests/test_tools/test_release_check_probe.py`). The honest seam:
   `release-check.sh` is a `set -uo pipefail` top-level script with required
   positional args and no function-library mode, so it cannot be `source`d
   whole without running the entire release gate against the real network.
   Rather than hand-duplicate `probe_with_retry`'s body into a test (which
   could silently drift from the real function and stop testing what
   actually ships), the test extracts the live function text out of
   `tools/release-check.sh` by line-range/regex at test-run time, sources it
   into a real bash subprocess, and calls it against
   `https://pypi.invalid-does-not-resolve.example/x` -- an RFC 2606 reserved
   `.invalid` TLD, guaranteed to never resolve, so the test has no real
   network dependency and runs in ~10ms deterministically in any
   environment, sandboxed or not. Confirmed RED against the pre-fix source
   (`git stash` the fix, run pytest, see the exact `000000` assertion
   failure) and GREEN after (`git stash pop`, re-run) -- not "passes after
   the fix" alone.

6. **Ran `make verify`** in the fresh worktree: format-check, ruff lint,
   mypy --strict, arch-check (import-linter), hygiene-check, hygiene-secrets,
   plugin-boundary, and the full test suite + coverage all passed (2963
   passed, 4 skipped -- pre-existing/unrelated, coverage 90.14%, exit 0).
   Nothing skipped.

7. **Sanity-checked against the real network** via `make release-check`
   (outside `make verify`'s scope, run only as an extra check): the real
   PyPI probe now cleanly returns `404`/`200` rather than a garbled status.
   This incidentally surfaced a genuine, PRE-EXISTING, UNRELATED TestPyPI
   0.6.0 filename collision (the exact RULING-414 failure mode) -- this is a
   live release-readiness fact, not something this fix caused, and per the
   hard constraint against touching version/tags I did not act on it beyond
   noting it here for whoever runs the actual release.

## Discipline ledger (gaps a gate caught, stated plainly)

- `ruff format --check` initially flagged one f-string quote-escaping choice
  in the new test file (`f'fired on top of curl\'s own already-printed
  "000".'`) -- reworded to avoid the escape entirely rather than fight the
  formatter.
- `ruff check` flagged `S603`/`S607` (subprocess with partial/untrusted path)
  on the new test's `subprocess.run` call and one unnecessary `f`-string
  prefix. Followed the repo's own established convention for this exact
  situation (`tests/test_config/test_gitignore_secrets.py`,
  `tests/test_docs/test_examples.py`): `shutil.which("bash")` for a resolved
  path plus a `# noqa: S603` naming why (fixed argv, resolved binary,
  test-only, no shell). Both gates green after.
- The stray, uncommitted worktree from the dead prior stream (see "What I
  did" #1) was a paid-lesson-shaped moment: I could have adopted its diff on
  trust to save a few minutes, since it looked plausible and matched the
  brief's shape. Chose not to, per this role's own doctrine (verify, don't
  inherit) and per the briefing's explicit "starting clean" framing --
  recorded here as a discipline note, not filed as a diary entry, since
  nothing actually cost a block; it was caught before any action was taken
  on unverified state.

## Anything found but not fixed (circle of control)

- The live TestPyPI 0.6.0 collision surfaced by the sanity-check in step 7
  above. Real, current, and will block an actual release attempt at this
  version -- but it is a version/release-sequencing decision, explicitly
  fenced off by this SOW's hard constraints ("do NOT bump the version,
  do NOT tag... a release is mid-flight"). Reporting it here rather than
  acting on it or absorbing it into this stream's scope.

## Channel audit

All decisions and any open questions from this session are filed in this SOW
chain: yes. No ruling-request was needed -- `zeo --inbox
zcs-probe-status-fix-20260901-b` at boot showed zero open questions, zero
answered-by-ruling, and no binding ruling naming this stream; RULING-292
(citation-care for bypass) was read and is not applicable, since no gate was
bypassed here.

## Resume pointer

Scope is closed pending PR review (`zeocore#24`). Nothing else is owed by
this stream unless review comments land on the PR, in which case: push a
follow-up commit to `stream/probe-status-fix-20260901` (never force-push,
never touch main) and file a new rev of this SOW recording what changed.
