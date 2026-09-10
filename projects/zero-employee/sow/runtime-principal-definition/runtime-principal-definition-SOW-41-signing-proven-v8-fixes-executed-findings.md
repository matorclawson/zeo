---
sow: runtime-principal-definition
n: 41
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-40-signing-executed-partial-new-failure-mode.md
requested_by: "Master zeoruntime-master-g5, the full arc this round: settings file correction (canonical checkout, not this stream's worktree) superseded before execution by root's independent proof that the existing signed artifact is already valid (do not rerun signing); sign-zeo-binary-v4.sh authored fixing two static-review findings, accepted; transition-v7 authored to consume the proven baseline as pinned constants rather than a script-record; v7 then EXECUTED (not merely reviewed) by root, finding two classes of defect -- verify_signed_binary silently accepted four false-pass shapes (a nonzero exit from openssl/-dvvv/DR-extraction with output still trusted, and DR-extraction succeeding with empty stdout read as a clean pass), and a present-but-merely-self-consistent signing-record.json bypassed every pinned check entirely; root further found the harness's own happy-path fixture always wrote a record, so the record-absent branch that actually runs in the real deployment was never exercised end to end. v8 required: exit-0 checks on every subprocess call, non-empty parsed fields required before comparison, command evidence preserved, a new record-absent-successful-transition fixture, and a new record-present-wrong-artifact-refusal fixture, retaining all 18 prior transition behaviour checks."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 06eba5d523dc849e7eae82e52b43b81f89794ad4
last_head_work_repo: 435adc92daf14af28cf6c2e33e951a0a95ff4c6a
issue_first: true
ledger:
  - claim: settings-and-signature-confirmed-unchanged-from-prior-round
    state: FINDING
    commit: none
    check: "Settings file read at the canonical checkout (cfe536a9..., exact match). Signature independently re-proven by this stream against the live artifact (strict verify exit 0, equals-form extraction exit 0, exact fingerprint 18518F30...). Both facts carried forward from this stream's own immediately-prior round, unchanged, not re-derived a third time this round."
    gate: "n/a -- carried forward, already independently verified"
  - claim: sign-zeo-binary-v4-accepted-two-fixes
    state: FINDING
    commit: "zero-employee@fafddbf9f7ba711f039a3419f85e96038122dcc2"
    check: "Master's review: v4's stderr/stdout capture into the retained CERT_DIR, and the SIGNER_SCRIPT_COMMIT/BINARY_SOURCE_COMMIT split with the explicit build-manifest binding, accepted as static corrections. The original signed artifact remains independently proven and there is no signing repeat -- these were instrument fixes, and the ground was never in question."
    gate: "n/a -- review outcome, no code claim to re-verify"
  - claim: transition-v7-authored-then-executed-found-defective-not-deployed
    state: FINDING
    commit: "zero-employee@fafddbf9f7ba711f039a3419f85e96038122dcc2"
    check: "v7 was authored consuming the proven baseline as pinned constants (correct in shape) but EXECUTED by root under isolated CI, not merely reviewed, and found to accept four distinct false passes in verify_signed_binary -- a nonzero exit from openssl, from codesign -dvvv, and from Designated Requirement extraction, in each case with the (empty or stale) output still trusted; and DR extraction succeeding with genuinely EMPTY stdout, scored as 'no cdhash found' rather than 'nothing was checked'. Separately, a present signing-record.json that merely agreed with itself bypassed every pinned digest and certificate check entirely. v7's own harness passed 22 tests while all four defects were live, because its happy-path fixture always wrote a signing record -- the record-absent branch that actually runs in the real deployment was never exercised end to end by that harness at all. v7 is NOT deployed; its bytes are untouched, append-only, superseded by v8 below."
    gate: "n/a -- execution occurred under root's isolated CI, not this stream's; findings relayed and independently addressed"
  - claim: transition-v8-authored-fixes-verified-directly-not-full-suite
    state: SHIPPED
    commit: "zero-employee@435adc92daf14af28cf6c2e33e951a0a95ff4c6a"
    check: "scripts/phased-daemon-transition-v8.py (779 lines) and its harness (644 lines), ruff format/check clean, python3 -m py_compile clean, v7 confirmed byte-identical/untouched. verify_signed_binary now checks .returncode == 0 explicitly on the codesign --verify, --extract-certificates, openssl fingerprint, -dvvv, and DR-extraction calls, in that order, BEFORE examining any output, and requires the parsed fingerprint/TeamIdentifier/Identifier/DR-text to be non-empty before comparison -- silence is never scored as a pass. Phase 0's signing-record branch is removed: independent, pinned verification now runs UNCONDITIONALLY regardless of record presence; a present record is cross-checked against the independent result as a bonus confirmation, and disagreement aborts rather than being treated as a tie-breaker. The harness adds a record-ABSENT successful-transition fixture (the branch that will actually run in the real deployment, never reachable by v7's own fixture) and a record-PRESENT-but-pinned-baseline-disagrees refusal fixture (proving a self-consistent record cannot smuggle the wrong artifact past staging), plus four explicit adversarial cases for the exact false-pass shapes root found live. All prior transition behaviour checks retained. This stream directly exercised the ten new/critical tests (both new end-to-end fixtures plus all four TestVerifySignedBinary v8 cases plus the four pre-existing ones) from the file's own final committed location -- all ten pass. The full suite, including the 18 prior behaviour checks, was NOT run by this stream; root executes it under isolated CI."
    gate: "ruff format --check && ruff check && python3 -m py_compile, plus a direct, targeted run of the ten new/critical tests only (not the full suite) -- all clean/passing"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-41 — v7 executed and found defective; v8 fixes both defect classes (supersedes SOW-40)

## What is unchanged from the prior round

Settings file and signature proof: both already independently confirmed by
this stream, carried forward unchanged. `sign-zeo-binary-v4.sh` accepted as
a static correction — the original signed artifact was never in question
and there is no signing repeat.

## v7 — authored correctly in shape, executed, found defective

v7's design (consume the proven baseline as pinned constants, re-prove
before downtime) was the right shape, but two real defects in its
*implementation* were found by root actually **executing** the harness,
not by review:

1. **`verify_signed_binary` scored silence as success**, four ways: a
   nonzero exit from `openssl`, from `codesign -dvvv`, and from Designated
   Requirement extraction each still had their output examined and trusted
   as if the command had succeeded; and DR extraction succeeding with
   **empty** stdout was read as "no cdhash found" rather than "nothing was
   checked at all." The purest form of the pattern named three times this
   session now: absence treated as a positive result.
2. **A present `signing-record.json` bypassed every pinned check** as long
   as it agreed with itself — inverting the whole point of pinning, since a
   forged or stale-but-self-consistent record is exactly the case those
   digests exist to catch.

**The finding under the finding:** v7's own harness passed 22 tests with
all four defects live, because its happy-path fixture *always* wrote a
signing record — the record-absent branch, the one that actually runs in
the real deployment, was never exercised end to end by that harness at
all. A fixture that cannot reach the branch it exists to protect produces
a green suite over an open hole.

**v7 is not deployed. Its bytes are untouched.**

## v8 — both defect classes fixed, append-only

- Every subprocess call in `verify_signed_binary` now has `.returncode`
  checked explicitly, before its output is examined at all; every parsed
  field must be non-empty before comparison. Command evidence (stdout,
  stderr, exit code) is included in every abort message.
- Phase 0's signing-record branch is gone. Independent, pinned verification
  now runs **unconditionally** — record or no record. A present record is
  cross-checked against the independent result as a bonus confirmation
  only; disagreement aborts.
- Two new fixtures close the coverage gap that hid v7's defects: one builds
  the environment with **no** signing record and proves the fallback path
  reaches success on its own (the branch that matters); the other builds a
  record that agrees with itself but disagrees with the pinned baseline,
  proving it is refused **before any staging** — no backup, no candidate
  binary, plist still original.
- Four new adversarial cases reproduce root's exact four false-pass shapes.
- All 18 prior transition behaviour checks retained unchanged.

**Verified directly, not via the full suite:** this stream ran the ten
new/critical tests (both new end-to-end fixtures, all eight
`TestVerifySignedBinary` cases) from the file's own final committed
location — all ten pass. The full suite, including the 18 prior checks, is
**root's to run under isolated CI**, not re-executed here.

## Holds, unchanged

Nothing executed toward any real daemon, plist, or binary. `v4`, `v6`, `v7`
all confirmed untouched — append-only held throughout even under pressure
to iterate quickly. No permission-mode setting anywhere. Sparring-classifier
denial HELD. Launch remains HELD; any eventual launch still requires fresh
preflight against `zeoruntime-sparring-g6-v2.spec` (`a3ef3d1c...`). 31
consoles + `93826` + `24803` + `dryrun-principal` untouched. No authority to
standby Principal.

## Location and commit record

v8 authored and committed locally to the work_repo
(`zero-employee@435adc92daf14af28cf6c2e33e951a0a95ff4c6a`), not pushed.
This SOW committed locally to the sow_repo, not pushed, per RULING-437.
Nothing executed against real state.
