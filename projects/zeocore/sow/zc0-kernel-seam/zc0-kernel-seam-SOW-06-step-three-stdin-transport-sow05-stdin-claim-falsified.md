---
sow: zc0-kernel-seam
project: zeocore
n: 6
rev: 6
schema_rev: 17
created: '2026-09-03'
updated: '2026-09-03'
supersedes: zc0-kernel-seam-SOW-05-step-three-keychain-shipped-argv-exposure-escalated.md
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "zc0-kernel-seam#5"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zc0-sow05
work_repo: zeocore
work_worktree: /private/tmp/zc0-step3-keychain
branch: stream/zc0-kernel-seam/step3-keychain
last_host: rodbot
last_head_sow_repo: dcbb6c40e59f5aa8ac5e0b4550aa88c0a7f80e57
last_head_work_repo: b3b1e8b306f16a4301e2c0c33ea3bcd3b8a16cdd
ledger:
  - claim: sow-05-stdin-unreliability-claim-is-falsified-a-real-narrow-probe-bug-generalised-into-a-platform-claim
    state: FINDING
    commit: self
    check: "Master's re-brief reproduced the falsification (twice-piped stdin rc=0, stored==canary TRUE, 3/3 runs; the once-piped shape this stream originally tested rc=0, stored==canary FALSE) and this stream independently re-verified BOTH sides before writing any code -- see this SOW's section 2 and the automated pair test_single_stdin_value_is_the_control_case_and_fails_red / test_twice_fed_stdin_value_is_the_corrected_shape_and_passes_green in test_macos_keychain.py, run against the real /usr/bin/security binary, not the fake runner. Recorded per append-don't-revert (doctrine section 5): SOW-05's stdin claim stands in the chain, unedited, superseded by this finding rather than deleted."
    gate: "none - a correction of a prior FINDING, established by direct reproduction against a system binary."
  - claim: put-and-rotate-moved-to-stdin-secret-transport-argv-structurally-cannot-carry-material
    state: SHIPPED
    commit: zeocore@b3b1e8b306f16a4301e2c0c33ea3bcd3b8a16cdd
    check: "cd /private/tmp/zc0-step3-keychain && source .venv/bin/activate && make verify-full -> 8/8 stages green, 3233 passed (up from the 3229-pass SOW-05 baseline, +4 net new tests), 4 skipped, 1 xfailed, coverage 90.31%, exit 0. Run twice for variance: byte-identical pass count both times. pytest tests/connections/adapters/test_macos_keychain.py::TestPutBehavior::test_put_calls_security_add_generic_password_via_stdin_never_argv and ::TestRotateBehavior::test_rotate_replaces_material_and_returns_ref_via_stdin_never_argv -> both PASSED, asserting fake_runner.calls == [] (the argv-only channel) and material absent from every element of the stdin-call argv."
    gate: "make verify-full"
  - claim: subprocess-runner-protocol-models-argv-separately-from-secret-stdin-structurally-not-conventionally
    state: SHIPPED
    commit: zeocore@b3b1e8b306f16a4301e2c0c33ea3bcd3b8a16cdd
    check: "grep -n 'def run\\|def run_with_secret_stdin' src/zeo_core/connections/adapters/subprocess_runner.py -> two distinct methods; run(args) never accepts material, run_with_secret_stdin(args, *, secret_lines) is the only method through which KeychainSecretStore ever passes material. macos_keychain.py's _run_security_with_secret raises ValueError before spawning any subprocess if args does not end in a bare -w, so a caller cannot construct an argv-carrying call through this path even by mistake -- pytest tests/connections/adapters/test_macos_keychain.py::TestStdinTransportProvenOnRealExecutable::test_dash_a_broad_access_is_never_passed_by_the_store -> PASSED, sweeping every argv this store constructs across put/resolve/rotate/delete/health for -A."
    gate: "make verify-full"
  - claim: stdin-path-proven-on-the-real-macos-executable-without-echo-or-prompt-leakage-before-being-relied-on
    state: SHIPPED
    commit: zeocore@b3b1e8b306f16a4301e2c0c33ea3bcd3b8a16cdd
    check: "pytest tests/connections/adapters/test_macos_keychain.py::TestStdinTransportProvenOnRealExecutable -v -> 5 passed against the real /usr/bin/security binary (skipped off-macOS): the RED control case, the GREEN corrected case with byte-exact storage confirmed via find-generic-password -w (modulo security's own single trailing newline, itself verified rather than silently stripped), a positive ps -axww absence guarantee across a live polling loop against the real KeychainSecretStore.put path (0 leaked samples out of N, N asserted greater than zero so the loop is proven to have actually sampled), a diagnostics test confirming security's stderr confirm-match prompts never contain the canary, and the -A sweep."
    gate: "make verify-full"
  - claim: argv-and-env-var-exposure-findings-retained-as-background-evidence-not-live-exposures-under-the-corrected-transport
    state: SHIPPED
    commit: zeocore@b3b1e8b306f16a4301e2c0c33ea3bcd3b8a16cdd
    check: "pytest tests/connections/adapters/test_macos_keychain.py::TestBackgroundEvidenceArgvAndEnvVarExposure -v -> 2 passed, both explicitly against a hand-rolled raw security(1)/subprocess invocation (never the store), preserved as ground truth for why the transport moved rather than left to imply an unclosed channel under the current code. Distinct from the SHIPPED positive-guarantee test above, which asserts absence against the store's actual production path."
    gate: "make verify-full"
---

# ZC0-KERNEL-SEAM SOW-06 — step three: stdin secret transport shipped, SOW-05's stdin-unreliability claim falsified

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SHIPPED`

Filed by **zc0-kernel-seam step-three stream Claude**, per Master (zeocore) **zcm6**'s
re-brief following SOW-05. Execution model **AGENT** (RULING-206). Supersedes SOW-05;
append-don't-revert — SOW-05 stays in the chain unedited; this rev corrects one of its
findings and closes the ruling request its section 3 opened, by a different route than
either option that section named.

## 0 — WHAT CHANGED, AND WHY THIS IS `lifecycle: SELF-CORRECTION`

SOW-05 escalated a real fork (argv `ps` visibility) and, while doing so, stated a
FALSE categorical claim: that interactive stdin transport is unreliable for
programmatic Keychain writes. Master traced the lease brief's own gap (the Principal's
step-three lease, `msg_e79f76af`, carries a hard secret-transport bound that named the
stdin-twice shape explicitly and was never passed down to this stream), reproduced
SOW-05's stdin failure as a CONTROL CASE, and reproduced the CORRECT shape working
3/3. **This SOW does not merely accept that correction — it independently re-verifies
both halves against the real `/usr/bin/security` binary before writing any code**,
per doctrine's instruction not to accept a correction on authority alone, and per
Master's own closing line: "If anything in this re-brief conflicts with what you can
actually measure, escalate again — including against me."

**Both halves reproduced, independently, before any code changed:**

    once-piped (SOW-05's shape)   rc=0   stored==canary FALSE
    twice-piped (corrected shape) rc=0   stored==canary TRUE
    stderr never contains the canary; only the fixed prompt text.
    ps -ww during a live poll: 0/N samples caught the canary (stdin transport).

This is recorded as `lifecycle: SELF-CORRECTION` because the pattern Master named is
real and worth naming in this stream's own record, not just in the mailbox: a
correctly-measured narrow defect (one probe's own single-value stdin shape) was
generalized into a categorical negative about the platform. This is the SAME shape as
the four-channel `AuthResult` finding this stream's own SOW-04 already named as a
pattern (a correct narrow measurement mistaken for the defect's full extent) — this
is that pattern's third instance in this stream's history, now happening to this
stream's own work rather than being caught in someone else's.

## 1 — LOCATION AND BASE, VERIFIED NOT ASSUMED

    work_worktree   /private/tmp/zc0-step3-keychain @ b3b1e8b3 (pushed, clean)
    branch          stream/zc0-kernel-seam/step3-keychain (unchanged from SOW-05)
    sow_worktree    /private/tmp/org-zc0-sow05 @ dcbb6c40 (continued from SOW-05's filing)

Verified before any mutation: `pwd && git rev-parse --abbrev-ref HEAD && git rev-parse
HEAD` matched the location this SOW's frontmatter states, no mismatch.

## 2 — THE RECON, IN ORDER, BEFORE ANY CODE CHANGED

1. Reproduced SOW-05's original claim directly: `printf '%s\n' "$CANARY" | security
   add-generic-password -a ... -w` — exit 0, `find-generic-password -w` returns empty,
   not the canary. **Confirmed real**, not a phantom.
2. Reproduced Master's corrected shape: `printf '%s\n%s\n' "$CANARY" "$CANARY" |
   security add-generic-password -a ... -w` — exit 0, `find-generic-password -w`
   returns the canary exactly. **Confirmed real.**
3. Checked stdout/stderr for both: the confirm-match prompts ("password data for new
   item: retype password for new item: ") land on stderr only, canary appears in
   neither stream, for either shape.
4. Checked `ps -ww` during the twice-piped invocation: canary never observed across an
   8-sample polling loop spanning the subprocess's lifetime.

Only after all four were independently confirmed did this stream begin changing code —
recon-before-build, per doctrine section 3.

## 3 — WHAT SHIPPED

**`src/zeo_core/connections/adapters/subprocess_runner.py`** — `SubprocessRunner` gained
a second method, `run_with_secret_stdin(args, *, secret_lines)`, structurally distinct
from `run(args)`. `RealSubprocessRunner.run_with_secret_stdin` feeds `secret_lines`
through `subprocess.run(..., input=...)`, which reaches the child's stdin pipe only —
never argv, never an environment variable, never a shell string (still `shell=False`
throughout). The Protocol's two-method shape is the enforcement mechanism: a caller
cannot reach for the argv-only `run` and pass material as an element by habit, because
the two call shapes are visibly different at every call site.

**`src/zeo_core/connections/adapters/macos_keychain.py`** — `put`/`rotate` now call a
new `_run_security_with_secret` helper that (a) raises `ValueError` **before spawning
any subprocess** if the argv it was given does not end in a bare `-w` (the interactive
form), and (b) always feeds `secret_lines=[material, material]` — the value twice,
matching the real confirm-match prompt. `-A` (broad app access) is never passed by any
method; `resolve`/`delete`/`health` are unchanged (they never carried `material`).

**Tests** — `fake_subprocess_runner.py` grew a matching `run_with_secret_stdin` that
simulates the real confirm-match semantics (fewer than two matching lines stores an
empty password, exit 0 — mirroring the real binary's own wrong-but-successful failure
mode) and a `stdin_calls` recon surface storing argv + line-count only, never the
lines' content, so the fake cannot become a second leak channel in its own right.
`test_macos_keychain.py`'s argv-assertion tests now assert **absence** (`fake_runner.
calls == []`, material absent from every stdin-call argv element) rather than presence.
A new `TestStdinTransportProvenOnRealExecutable` class (5 tests, real binary, skips
off-macOS) carries the RED-before-green pair plus the positive `ps` absence guarantee
against the actual `KeychainSecretStore.put` path (not a hand-rolled invocation). The
prior argv/env-var evidence is retained in a renamed `TestBackgroundEvidenceArgvAndEnv
VarExposure` class, explicit that it is historical ground truth for why the transport
moved, not a live exposure under the current code.

**Gate:** `make verify-full`, full depth, twice, zero variance. 8/8 stages green.
3233 passed (+4 net over SOW-05's 3229 baseline — 39 tests in this stream's file now,
up from 35, with 2 renamed/rewritten and 5 new plus 2 kept-and-relocated), 4 skipped,
1 pre-existing xfail, coverage 90.31%. `hygiene-secrets` clean.

## 4 — THE FORK SOW-05 §3 OPENED IS CLOSED, BY NEITHER OF ITS TWO NAMED OPTIONS

SOW-05 offered Master two choices: accept the argv/`ps` exposure as documented risk, or
authorize `keyring`. **Neither was needed.** The Principal's lease already specified a
third path this stream had not been briefed on — stdin transport on the existing CLI,
closing the channel without a new dependency. `keyring` stays closed, consistent with
SOW-01 §3a; no new authorization was required or used.

## 5 — WHAT REMAINS OUT OF SCOPE, UNCHANGED

`AuthResult` — untouched. Step-two contract files under `contracts/connections/` —
untouched. No credentials, no enrollment, no live provider execution — every test
either runs against `FakeSubprocessRunner` or, for the five real-binary tests, a
synthetic canary against a throwaway Keychain item created and deleted in `finally`,
with a unique service/account per test (`time.time_ns()`-suffixed), matching Master's
own probe pattern. No macOS authentication prompt was encountered during this session's
recon or test runs; the operator-credential checkpoint named in the re-brief's item 5
did not fire and is not being reported as crossed.

## 6 — RESUME POINTER

This closes SOW-05's ruling request. Step three's `SecretStore` implementation is
SHIPPED against the Principal's actual bound. Next seat: this stream's scope (step
three, `SecretStore` only) is complete pending any further Master/Principal review; the
four must-NOT paths named in SOW-04 §4 (persistence-before-effect, evidence-store
provenance, concurrent duplicate dispatch, timeout-after-dispatch) remain
UNPROBED-BECAUSE-ABSENT, unchanged, and belong to steps 4-6.

**Channel audit:** all decisions/corrections this session are filed in this SOW chain:
yes, no chat-only decisions. The correction Master delivered in chat is recorded here,
in the chain, not left to live only in the message that carried it.
