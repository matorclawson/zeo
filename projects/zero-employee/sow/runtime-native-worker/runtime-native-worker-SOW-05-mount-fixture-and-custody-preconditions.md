---
sow: runtime-native-worker
n: 5
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-04-sparring-r1-r7-and-publication-seam.md
restaufwand: 10
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: repair the Linux gate's fixture defect, and add runtime custody-precondition admission checks from forensic evidence"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d2722e1db6d9c89690585096ad57b7c73b63674b
last_head_work_repo: ec9c1e8f677f6aa807a37dcf5bee610a73cd811b
issue_first: true
ledger:
  - claim: mount-fixture-repaired-production-default-unchanged-and-confirmed-on-macos
    state: SHIPPED
    commit: 1bdefb6
    check: "Principal's real isolated gate against 1059fe52 failed exactly one test (TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock, exit 97) because /sbin/mount does not exist on the Linux gate image. Fixed: the sanitized half's env allowlist now carries a MOUNT_BIN resolved live by a new hostMountBinary(t) helper (checks /sbin/mount, /bin/mount, /usr/bin/mount by real os.Stat, in that order, on whatever host runs the suite) rather than hardcoding a macOS-only path; production's own guestIsolationCheck default (${MOUNT_BIN:-/sbin/mount}) is UNCHANGED. Independently re-verified this session on this real macOS host: `ls -la /sbin/mount /usr/bin/mount /bin/mount` finds exactly /sbin/mount present, confirming the production default is correct for the actual macOS Tart guest target by direct read, not inherited from Master's report"
    gate: "go build -buildvcs=false ./internal/nativeci/... and go vet ./internal/nativeci/... (both non-executing); go test was NOT run, per the standing hold - Principal's isolated worker is the verifying instrument"
  - claim: guest-custody-preconditions-verified-at-every-admission-never-assumed
    state: SHIPPED
    commit: 9876fde
    check: "New guestCustodyPreconditions shell fragment, prepended first in guestScript's composition, checks four facts every run: the root RPC launchd daemon plist exists (exit 88 if not), the legacy admin user-agent's disabled-marker exists (exit 87 if not), the legacy admin user-agent's own plist is ABSENT (exit 86 if still present), and admin's passwordless-sudo grant is ABSENT (exit 85 if still present) - directly answering the forensic finding (native-forensic-state-v1.json) that RULING-434's identity persisted on the stopped template while RULING-433's custody layer did not. All four paths are overridable via ZEO_-prefixed env vars for testing only; production's execTartGuestScript sets none of them, so the guest always checks the real hardcoded paths. TestGuestCustodyPreconditionsRefuseOnAnyMissingFact exercises all five cases (fully migrated passes; each of the four facts individually missing refuses at its own distinct exit code) against scratch t.TempDir() fixtures, never against a real host's /Library or /etc"
    gate: "go build -buildvcs=false ./internal/nativeci/... and go vet ./internal/nativeci/... (both non-executing) + manual sh -n against the extracted, fully-assembled guestScript text (2482 bytes, custody+isolation+privilege+rest concatenated exactly as production assembles it) - syntax OK. go test was NOT run"
  - claim: admission-refusal-never-mints-a-failed-receipt-confirmed-by-code-reading
    state: SHIPPED
    commit: 9876fde
    check: "grep -n 'errors.As(runErr, &completed)' internal/nativeci/runner.go, read alongside executeTart's own cmd.Run() call: a guestCustodyPreconditions or guestPrivilegeGuard refusal surfaces as a plain *exec.ExitError, never wrapped into *completedExecution, so Store.run's own type-check correctly fails to match and the receipt stays UNKNOWN rather than being minted as a candidate FAILED - documented explicitly in executeTart's own doc comment this round, not merely true by accident of the surrounding code's shape"
    gate: "grep + code reading; the existing architecture already had this property, this round documents it and adds the custody-precondition call sites that exercise it"
  - claim: enumerate-not-summarise-already-the-shape-of-every-check-this-stream-writes
    state: FINDING
    commit: 9876fde
    check: "Master's 'each check reports its own result, no aggregate exit code may stand as success' was cross-checked against every existing guest-side fragment in this package: guestIsolationCheck (exit 97, one fact), guestPrivilegeGuard (exits 96-90, seven distinct facts), guestProcessBarrier (exit 89, one fact), and the new guestCustodyPreconditions (exits 88-85, four distinct facts) all use `set -eu` plus an explicit `|| exit N` per check, so the FIRST failing fact terminates the whole script immediately under its own unique code - this is attribution-by-construction, the opposite of the aggregate-exit-0-over-missing-files defect named in Principal's own first diagnostic. No code change was needed to satisfy this instruction; it is recorded as a FINDING (a verified property) rather than claimed as a fix that did not need to happen"
    gate: "code reading against every exit-code call site in internal/nativeci/runner.go"
  - claim: independent-static-safety-checker-confirms-this-package-clean
    state: FINDING
    commit: c0880ba
    check: "python3 scripts/check_test_host_safety.py --files internal/nativeci/runner_isolation_test.go internal/nativeci/nativeci_test.go internal/nativeci/diskguard_test.go internal/nativeci/templatecontent_test.go -> 'check_test_host_safety: clean - 4 test file(s) scanned, no destructive host verb reachable via a direct exec/subprocess route.' This tool (runtime-test-safety-guard's own, landed this session at c0880ba, static-AST-only per its own execution-boundary header) was run read-only against this stream's OWN files as an independent second instrument, not authored or tuned by this stream to pass"
    gate: "python3 scripts/check_test_host_safety.py --files <this package's four test files> (static analysis only, executes nothing - explicitly permitted under the standing 'lint/syntax checks that do not execute candidate code' boundary)"
---

# SOW-05 — Linux gate fixture repair and forensic-evidence-driven custody admission checks

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: HANDOVER)

**Supersedes** SOW-04 in this same chain (append-only). Binds `operator-runtime-restoration`.

## 0 — The Linux gate failure, and why it was a fixture defect

Principal's real isolated full gate ran against `1059fe52` and failed exactly
one test in the entire suite (Python 1168/1168, every other Go package
green): `TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock`,
exit 97. Master's own read of the bytes confirmed the mechanism:
`guestIsolationCheck`'s `${MOUNT_BIN:-/sbin/mount}` default fired correctly
on Linux, where `/sbin/mount` does not exist and `/usr/bin/mount`/`/bin/mount`
do - the exact inverse of Darwin. **The fail-closed refusal worked exactly as
designed; the test asserted `REACHED` in an environment production is right
to refuse.**

Fixed at the test, not the production check: a new `hostMountBinary(t)`
helper resolves the running host's REAL mount binary by direct `os.Stat`
(never assumed), and the sanitized boundary's `env -i` allowlist now carries
that value as `MOUNT_BIN`. Production's `execTartGuestScript` sets no such
override and never will - the guest always gets the hardcoded, macOS-pinned
default, confirmed this session by this stream's own independent read on a
real macOS host (`/sbin/mount` present, the other two absent), not inherited
from Master's report of the same fact.

## 1 — Custody preconditions, from the forensic clone's own evidence

Master's read of `native-forensic-state-v1.json` (a read-only forensic clone
of the STOPPED provisioning template, original untouched) found a real split:
RULING-434's identity persisted (`zeobuild` uid 502, a real `gui/502` Aqua
login domain, `admin` at uid 501 - RULING-434 §4.1 satisfied IN FACT) while
RULING-433's entire custody layer did not (no root RPC launchd daemon; the
legacy admin user agent still live, never disabled; `admin`'s passwordless
sudo grant still present). **"A provisioning step that reported success and a
provisioning step that persisted are different facts, and from the host they
look identical."**

`guestCustodyPreconditions` (new, prepended first in `guestScript`'s
composition, so nothing downstream is ever trusted before these four facts
are) checks each of the four, live, every run, by its own exit code (88/87/
86/85). This stream does not repair any of the four facts - Principal owns
provisioning, this stream owns refusing to run without it, per Master's
own instruction stated exactly that way.

## 2 — "Enumerate, do not summarise" - already the shape of this package's own checks

Cross-checked, not merely asserted: every guest-side shell fragment already
in this package (`guestIsolationCheck`, `guestPrivilegeGuard`,
`guestProcessBarrier`, now `guestCustodyPreconditions`) uses `set -eu` plus an
explicit `|| exit N` per individual fact, so the FIRST failure terminates the
whole script under ITS OWN unique code. This is the opposite shape from the
aggregate-exit-0-over-missing-files defect Master found in Principal's own
first diagnostic - no code change was required to satisfy this instruction
in this package; it is recorded honestly as a confirmed property (FINDING),
not claimed as a fix.

Separately confirmed by code reading: a custody or privilege-guard refusal
surfaces to `Store.run` as a plain, unwrapped `*exec.ExitError`, which its
`errors.As(runErr, &completed)` type-check correctly fails to match -
the receipt stays UNKNOWN, never a candidate-attributed FAILED. Documented
explicitly in `executeTart`'s own comment this round.

## 3 — Independent confirmation from a tool this stream did not write

`runtime-test-safety-guard`'s `scripts/check_test_host_safety.py` (static-AST
analysis only, landed this session) was run, read-only, against this
package's four test files: `clean - 4 test file(s) scanned, no destructive
host verb reachable via a direct exec/subprocess route.` A second instrument,
built independently, agreeing with this stream's own RULING-435 repair.

## 4 — Observed, not yet acted on: the digest-provenance seam has landed

`internal/delivery`'s commit `ec9c1e8` (`Publish the digest a store verified,
never one recomputed from a struct`) landed on this shared branch during this
same session - the fix Master ruled on after this stream's own escalation
(publishers must publish the signer's digest over the artifact actually
signed, never a recomputed one). This stream has NOT started the adapter:
Master's instruction was explicit ("do not write the adapter until that
lands") and this round's ask was the mount fixture and custody checks, not
the adapter itself. Noted here so the landing is on record and the next
instruction can act on it without this stream having pre-empted anything.

## 5 — Standing holds, unchanged, honored exactly

No `go test` was run, in any form, this round. No host runtime mutation. No
guest lifecycle command - the native guest stays stopped pending root-RPC
reconciliation; this stream issued nothing toward it. Verification rested on
`go build -buildvcs=false` (VCS stamping itself tripped the seat's own git
fence mid-session; disabled per Go's own suggested flag, not a weakening of
anything), `go vet`, `gofmt -l`, manual `sh -n` against extracted shell text,
and the independent static safety checker in §3.

## 6 — Commit and push record

- `1bdefb6` - mount fixture repair (2 files, 70 insertions, 8 deletions).
- `9876fde` - guest custody preconditions (2 files, 139 insertions, 1 deletion).
- Both pushed to `origin/master/zeoruntime-repo2`. `git diff --cached
  --name-only` read before both commits; both showed exactly this stream's
  own two files, nothing foreign.

## 7 — restaufwand (superseding SOW-04 §5, delta only)

SOW-04 §5 items 1-11 stand except item 10 (the adapter), whose blocking
condition (§1 of SOW-04) has now been resolved by the peer per §4 above -
building it is no longer blocked on the digest-provenance question, but this
stream awaits Master's instruction rather than starting unasked. Added:

12. **Live proof of `guestCustodyPreconditions` against the REAL forensic
    clone or a freshly re-provisioned template**, once Principal's
    re-provisioning (synchronized writes, post-restart enumerated readback)
    completes - this round's test fixtures prove the shell logic on scratch
    files; they cannot and do not prove the real template's real state.
13. **The publication adapter**, now unblocked per §4, pending Master's
    instruction to proceed.
