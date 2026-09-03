---
sow: zc0-kernel-seam
project: zeocore
n: 7
rev: 7
schema_rev: 17
created: '2026-09-03'
updated: '2026-09-03'
supersedes: zc0-kernel-seam-SOW-06-step-three-stdin-transport-sow05-stdin-claim-falsified.md
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "zc0-kernel-seam#6"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zc0-sow05
work_repo: zeocore
work_worktree: /private/tmp/zc0-step3-keychain
branch: stream/zc0-kernel-seam/step3-keychain
last_host: rodbot
last_head_sow_repo: 1ecec1ec2eb99cae9a9c9b1c34a4f76c62b1c4e0
last_head_work_repo: 5757dcac20dbb0ff702c5e66a1d5145484eeaf01
ledger:
  - claim: ps-positive-guarantee-test-could-pass-vacuously-when-process-inspection-is-blind-per-ruling-423
    state: FINDING
    commit: self
    check: "Sparring found this reviewing PR #39; Master independently reverified it in this stream's bytes before relaying. Independently re-reproduced in this session before any fix: forcing subprocess.run to return returncode=1, stdout='' for any /bin/ps invocation and running the PRE-FIX test (git show b3b1e8b3:tests/connections/adapters/test_macos_keychain.py, isolated to a scratch package) -> PASSED (1 passed in 0.21s), the exact vacuous clearance RULING-423 names. The prior _run_ps_axww helper used check=False plus a bare .stdout read, and the test's own samples > 0 assertion proved only that the polling LOOP ran, never that ps could see anything -- a restricted or sandboxed ps returning empty/nonzero every sample would leave leaked_samples at 0 and the test green regardless."
    gate: "none - a defect finding in a test's own logic, established by direct reproduction against forced-blind subprocess.run, not a project behavior the gate exercises."
  - claim: ps-positive-guarantee-test-now-requires-a-same-run-argv-visible-positive-control-before-trusting-any-negative
    state: SHIPPED
    commit: zeocore@5757dcac20dbb0ff702c5e66a1d5145484eeaf01
    check: "pytest tests/connections/adapters/test_macos_keychain.py::TestStdinTransportProvenOnRealExecutable::test_keychain_secret_store_put_never_leaks_material_via_ps_positive_guarantee -v -> PASSED on sighted hardware (control canary observed, 0 leaked samples for the store's own canary). RED-before-green reproduced outside the normal suite: the SAME forced-blind subprocess.run monkeypatch run against the POST-FIX test -> SKIPPED (1 skipped in 0.15s), not PASSED -- the control canary (spawned via sys.executable -c, never bash -c, which rewrites its own argv and would produce a false negative per Master's own paid lesson) is never observed, so the fixed test refuses to certify a negative it cannot support and skips with a message naming process inspection as unavailable, exactly the RULING-423 remedy."
    gate: "make verify-full"
  - claim: shared-ps-helper-now-distinguishes-blind-from-clean-instead-of-swallowing-failure-into-a-false-negative
    state: SHIPPED
    commit: zeocore@5757dcac20dbb0ff702c5e66a1d5145484eeaf01
    check: "grep -n 'def _run_ps_axww' -A 15 tests/connections/adapters/test_macos_keychain.py -> returns str | None, None on returncode != 0 or empty/whitespace-only stdout, forcing every caller to handle the blind case explicitly rather than receiving a bare possibly-empty string indistinguishable from a genuine clean sample."
    gate: "make verify-full"
  - claim: companion-argv-and-env-var-presence-tests-were-already-safe-by-construction-confirmed-not-assumed
    state: FINDING
    commit: self
    check: "grep -n 'assert caught\\|assert env_canary in ps.stdout' tests/connections/adapters/test_macos_keychain.py -> both companion tests in TestBackgroundEvidenceArgvAndEnvVarExposure assert PRESENCE (the canary IS observed), so a blind ps makes them fail loudly rather than pass vacuously -- the inverse-safe case Master's re-brief named. Grepped for every other use of _run_ps_axww or a raw /bin/ps invocation in this file -> only the one helper call inside the positive-guarantee test asserted absence; no second vacuous-pass site existed."
    gate: "none - a structural sweep of the test file's own ps usage, not a project behavior."
  - claim: full-gate-clean-at-full-depth-twice-zero-variance-scope-held-to-exactly-one-file
    state: SHIPPED
    commit: zeocore@5757dcac20dbb0ff702c5e66a1d5145484eeaf01
    check: "cd /private/tmp/zc0-step3-keychain && source .venv/bin/activate && make verify-full -> 8/8 stages green, 3233 passed (unchanged from SOW-06's count -- this is a hardening fix inside an existing test, not a new test), 4 skipped, 1 xfailed, coverage 90.31%, exit 0. Run twice: byte-identical 3233/3233. git diff --stat against b3b1e8b3 -> exactly one file changed, tests/connections/adapters/test_macos_keychain.py, 66 insertions(+) 7 deletions(-); AuthResult and the step-two contract files under contracts/connections/ untouched, per Master's explicit do-not-touch-anything-else instruction."
    gate: "make verify-full"
---

# ZC0-KERNEL-SEAM SOW-07 — step three: the ps positive guarantee is hardened against a blind instrument (RULING-423)

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SHIPPED`

Filed by **zc0-kernel-seam step-three stream Claude**, per Master (zeocore) **zcm6**'s
relay of Sparring's PR #39 review. Execution model **AGENT** (RULING-206). Supersedes
SOW-06; append-don't-revert — SOW-06 stays in the chain unedited; this rev fixes a
defect in one of its own acceptance-proof tests, found by a different reader, not by
this stream.

## 0 — WHAT THIS SOW IS FOR

Sparring reviewed PR #39 and confirmed the secret-transport work SOW-06 shipped is
sound: `put`/`rotate` genuinely use stdin, not argv. **That half stands, untouched by
this revision.** Sparring also found, and Master independently reverified in this
stream's own bytes before relaying, a defect in the acceptance PROOF itself:
`test_keychain_secret_store_put_never_leaks_material_via_ps_positive_guarantee` could
pass while blind. This is RULING-423's governing case: **a negative result from an
instrument not shown, in the same run, to produce a positive is inadmissible.**

## 1 — LOCATION AND BASE, VERIFIED NOT ASSUMED

    work_worktree   /private/tmp/zc0-step3-keychain @ 5757dcac (pushed, clean)
    branch          stream/zc0-kernel-seam/step3-keychain (unchanged from SOW-06)
    sow_worktree    /private/tmp/org-zc0-sow05 @ 1ecec1ec (continued from SOW-06's filing)

Verified before any mutation: location and base hash matched this SOW's stated values,
no mismatch.

## 2 — THE DEFECT, INDEPENDENTLY RE-VERIFIED BEFORE ANY FIX

Master's own words framed the standard precisely, and this stream held itself to it
rather than accepting the finding on authority: **reproduce, don't just believe.**

Before writing a single line of fix, this stream:
1. Read the flagged helper directly: `_run_ps_axww` called `subprocess.run(...,
   check=False)` and returned a bare `result.stdout` — no returncode check, no
   emptiness check.
2. Forced the exact blind condition by hand: called `ps -axww` with a malformed flag,
   confirmed `returncode=1`, `stdout=''`, and confirmed the PRE-FIX test's own
   `canary in all_procs` logic would read that as "clean sample, no leak" — silently.
3. Monkeypatched `subprocess.run` to force every `/bin/ps` call blind and ran the
   **actual pre-fix test** (extracted from commit `b3b1e8b3` into an isolated scratch
   package, not a paraphrase) under that condition: **it PASSED.** This is the exact
   vacuous clearance RULING-423 names, reproduced against this stream's own real bytes,
   not asserted from Sparring's or Master's description of it.

`assert samples > 0` — the only guard the prior revision carried — proves the polling
loop executed. It says nothing about whether `ps` could see anything during any of
those iterations. Those are different propositions, and conflating them is exactly what
let the test certify a guarantee it never measured.

## 3 — WHAT SHIPPED

**One file changed:** `tests/connections/adapters/test_macos_keychain.py`. Per Master's
explicit instruction, nothing else was touched — `AuthResult`, the step-two contract
files, and every other module in this stream's scope are unchanged from SOW-06.

- **`_run_ps_axww`** now returns `str | None`: `None` when `returncode != 0` or stdout
  is empty/whitespace-only, forcing every caller to handle "couldn't check" as a
  distinct case from "checked, found nothing" rather than silently coercing both to the
  same falsy-ish string.
- **The positive-guarantee test** now spawns a known-leaky control process alongside the
  real `KeychainSecretStore.put` call: `sys.executable -c "import time; time.sleep(3)"
  <control-canary>`, with the control canary as a literal argv element. **Not `bash -c`**
  — Master's own re-brief named that bash rewrites its own argv for a `-c` script,
  which would make the control canary invisible via `ps` even on a fully-sighted machine
  and produce exactly the false negative this fix exists to prevent; `sys.executable`
  keeps the canary as an unmodified argv element, matching the pattern the
  `test_environment_variables_are_shown_via_ps_capital_e_same_as_argv` test already used
  for its own child process. The polling loop now tracks `control_observed` alongside
  `leaked_samples`, and **`pytest.skip`s** — naming process inspection as unavailable,
  with the sample/blind-sample counts in the message — rather than passing, when the
  control canary is never observed.
- **The companion tests were checked, not assumed, to already be safe.** Grepped every
  `_run_ps_axww` / raw `/bin/ps` use in the file: `TestBackgroundEvidenceArgvAndEnvVar
  Exposure`'s two tests both assert **presence** (`assert caught`, `assert env_canary in
  ps.stdout`), so a blind `ps` already makes them fail loudly rather than pass — the
  inverse-safe shape Master's re-brief anticipated. They share the hardened helper for
  consistency but needed no logic change.

## 4 — RED-BEFORE-GREEN, SHOWN CONCRETELY

    | test revision | ps forced blind | result   |
    |----------------|------------------|----------|
    | pre-fix (b3b1e8b3) | yes          | PASSED (vacuous — the defect) |
    | post-fix (5757dcac) | yes         | SKIPPED (honest) |
    | post-fix (5757dcac) | no (sighted, real hardware) | PASSED (control observed, 0 leaks) |

All three rows reproduced directly in this session via a `subprocess.run` monkeypatch
isolating exactly the `/bin/ps` call path, not inferred or asserted from description.

## 5 — GATE

`make verify-full`, full depth, twice, zero variance. 8/8 stages green both runs. 3233
passed both times (unchanged from SOW-06's count — this is a hardening fix inside an
existing test's body, not a new test), 4 skipped, 1 pre-existing xfail, coverage 90.31%.
`hygiene-check` (test-detection ban) stays clean: `_run_ps_axww` returning `None` on a
failed/empty `ps` call is an instrument-availability signal general to any caller, not
`"pytest" in sys.modules`-style test detection.

## 6 — WHAT REMAINS OUT OF SCOPE, UNCHANGED

`AuthResult`, the step-two contract files under `contracts/connections/`, the four
must-NOT paths named in SOW-04 §4 — all untouched, all still absent-because-unbuilt,
unchanged from every prior rev in this chain.

## 7 — RESUME POINTER

PR #39 is open at `zeocore` and will pick up this new head (`5757dcac`) automatically;
no new PR opened, per instruction. Sparring's transport-conformance finding stands
accepted; this SOW closes the one acceptance-proof defect that blocked approval. Next
seat: Master's merge call on #39.

**Channel audit:** all decisions/corrections this session are filed in this SOW chain:
yes, no chat-only decisions.
