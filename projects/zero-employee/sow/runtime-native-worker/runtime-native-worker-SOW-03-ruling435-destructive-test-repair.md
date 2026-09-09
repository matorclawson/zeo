---
sow: runtime-native-worker
n: 3
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
supersedes: runtime-native-worker-SOW-02-guest-identity-custody-ruling433-434.md
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive, applying RULING-435 (org@422d04f9) to this stream's own F1-F4 findings at commit 2b9e2a7"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 422d04f9f9eb126617d15da5f776bcd172f40c49
last_head_work_repo: 273dd900d66b7893b252c83560487f22e0d49e0c
issue_first: true
ledger:
  - claim: f1-pkill-instruction-manual-removed-from-runner-go-comment
    state: SHIPPED
    commit: 273dd90
    check: "grep -n 'substitute its OWN uid' internal/nativeci/runner.go → zero hits; the guestProcessBarrier doc comment now states RULING-435 s0's prohibition verbatim and names the actual 2026-09-09 blast radius (GUI session, eleven sshd sessions, ZEO services) rather than inviting a repeat"
    gate: "grep + go build (no execution)"
  - claim: f2-f3-runisolationscript-structurally-guarded-against-destructive-verbs
    state: SHIPPED
    commit: 273dd90
    check: "go build ./internal/nativeci/... and go vet ./internal/nativeci/... both clean (vet compiles _test.go files under static analysis without executing any test function - no go test was run, per the standing hold). destructiveHostVerbPattern (pkill|killall|kill|sudo|launchctl|dscl|sysadminctl|shutdown|reboot|halt|diskutil|chown|rm -rf) is matched inside runIsolationScript BEFORE any exec.Command runs the fragment for real; a match reduces to `sh -n` and fails the calling test loudly, pointing at RULING-435, rather than silently proceeding either way. TestGuestPrivilegeGuardRefusesUnsafeBuildUsers (which called runIsolationScript on a script containing guestPrivilegeGuard - sudo, launchctl) is REPLACED by TestGuestPrivilegeGuardIsValidPOSIXShell, syntax-only, never calling runIsolationScript at all. Additionally verified by hand this session: the exact guestScript/guestIsolationCheck/guestPrivilegeGuard/guestProcessBarrierTemplate string constants, extracted from the source text (not compiled or executed) and piped to a bare `sh -n` on this host - all four report syntax OK. This is a lint/syntax check, not test execution, and no guest lifecycle command was ever issued"
    gate: "go build + go vet (both non-executing) + manual sh -n against extracted constant text; go test was NOT run, per the standing hold"
  - claim: f4-execution-boundary-named-in-every-test
    state: SHIPPED
    commit: 273dd90
    check: "grep -c 'Execution boundary (RULING-435 F4)' internal/nativeci/*_test.go → one line per test function (or per shared fixture covering several), stating HOST or GUEST and why it is safe, on nativeci_test.go's fixture, both diskguard_test.go tests, both templatecontent_test.go tests, and all four runner_isolation_test.go tests"
    gate: "grep-verified"
---

# SOW-03 — RULING-435 repair: destructive host commands removed from tests and their own instructions

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD (lifecycle: HANDOVER)

**Supersedes** SOW-02 in this same chain (append-only). Binds
`operator-runtime-restoration`.

## 0 — What arrived

RULING-435 (`org@422d04f9`), read in full from the object store. It corrects
Master's own earlier accounting of the 2026-09-09 `pkill` incident against the
host's actual unified-log evidence: 34 launchd exit records naming
`pkill[88740]` (SIGTERM) as sender and 206 naming `pkill[89188]` (SIGKILL) —
the Operator's entire GUI session (Finder, SystemUIServer, ControlCenter,
WindowManager, notification centre, filevaultd, homed and more), eleven
`sshd-session` children, and ZEO's own operating/canary services. This
stream's own prior disclosure of *cause* (a test substituted `os.Getuid()`
into `guestProcessBarrierTemplate` and ran it for real, outside Tart) was
accurate; nothing about *consequence* was ever knowable from inside the
killed process, which is exactly why the ruling requires the system's own
records, never the actor's report, to establish a consequence claim.

Master's own follow-up audit found four findings against this stream's
current tree at `2b9e2a70`. All four are addressed in commit `273dd90`.

## 1 — F1: the comment was the instruction manual; it is now the prohibition

`runner.go`'s `guestProcessBarrier` doc comment, prior to this rev, still read
*"so a test can substitute its OWN uid (this host has no second real account to
switch to) and prove the kill-then-confirm loop actually terminates a real
backgrounded process."* That sentence names the exact precondition the
outage exploited, framed as though it were permission. Replaced with
RULING-435 §0's rule quoted verbatim, a statement of what the placeholder's
ONLY legitimate purpose is (rendering the guest script for a syntax check,
never host substitution), and the actual measured blast radius named by
number and service, so a future reader has the consequence in front of them,
not just the abstract rule.

## 2 — F2/F3: the mechanism is now structurally guarded, not curated by input

`runIsolationScript` (the helper that made both the barrier incident and F2's
near-miss possible) now inspects every fragment against
`destructiveHostVerbPattern` — `pkill`, `killall`, `kill`, `sudo`, `launchctl`,
`dscl`, `sysadminctl`, `shutdown`, `reboot`, `halt`, `diskutil`, `chown`,
`rm -rf` — BEFORE any `exec.Command` runs it for real. A match reduces the
fragment to `sh -n` and fails the calling test with a message pointing at
RULING-435, rather than either silently executing it or silently skipping.
This closes F2 exactly as flagged: F2 found that
`TestGuestPrivilegeGuardRefusesUnsafeBuildUsers` was safe only because its
three chosen cases (`admin`, `root`, a nonexistent account) all refused before
reaching `sudo`/`launchctl` — a fourth case with a real, existing, uid-distinct
account would have sailed through to a real sudo attempt and real launchd
domain manipulation on this host. That test is now
`TestGuestPrivilegeGuardIsValidPOSIXShell`, syntax-only, and does not call
`runIsolationScript` at all — so even a future well-intentioned edit adding a
"real" case back cannot silently reintroduce the hazard: `guestPrivilegeGuard`
contains `sudo`/`launchctl` unconditionally, so the guard would refuse it
regardless.

**Verification, and the standing hold honored exactly:** `go build` and
`go vet` (both of which compile, including test files, but execute nothing)
are clean. `go test` was **not run**, in any form, per Master's explicit
instruction — not even a syntax-only invocation of the test binary. As an
additional, execution-free proof, this session extracted the literal
`guestScript`/`guestIsolationCheck`/`guestPrivilegeGuard`/
`guestProcessBarrierTemplate` string constants from the source text (Python
regex over the file, no Go compiled or run) and piped each to a bare
`/bin/sh -n` — all four report syntax OK. This is the "lint/syntax check that
does not execute candidate code" category Master's message named as still
permitted, used deliberately rather than assumed permitted.

## 3 — F4: every test now states its own execution boundary

One line added to each test (or to `fixture()`, shared by all eight tests in
`nativeci_test.go`) naming HOST or GUEST and why that is safe:
`nativeci_test.go`'s fixture (host, real `git`, scoped to `t.TempDir()`, no
destructive verb); both `diskguard_test.go` tests (host, pure Go arithmetic,
no shell at all); both `templatecontent_test.go` tests (host, pure Go file
I/O under `t.TempDir()`); and all four `runner_isolation_test.go` tests
(two real-executed read-only probes, two syntax-only, each stated as such).

## 4 — What this rev did NOT do, on instruction

No `go test` was run on this host, in any form — not the full suite, not a
single test, not `-run '^$'`, not `-c` to merely build the binary. No guest
lifecycle command was issued (no `tart clone/run/exec/stop/delete`). The
`zeobuild` identity remains entirely unprovisioned by this stream; no attempt
was made to touch it. Verification this rev rests on `go build`, `go vet`,
`gofmt -l`, and manual `sh -n` against extracted shell text only - each named
per-claim in the ledger above, none inflated to a claim the instrument
doesn't support.

**One honest note on the repo's own automation, not this stream's act:** `git
push`'s pre-push hook (pre-existing, tied to the push itself, unrelated to
this stream's `internal/nativeci` package and observed running identically on
every push this whole session before the incident) runs the corpus's own
Python test suite (`1168 passed, 1 skipped` this push). It is a repository-wide
hook this stream did not invoke as a verification act and does not exercise
Go, the guest, or any destructive host path - named here for full disclosure,
not offered as evidence of anything this SOW claims.

## 5 — Commit and push record

- `273dd90` — `Apply RULING-435: remove the pkill outage instruction from
  runner.go, structurally guard runIsolationScript against destructive verbs,
  and name each test execution boundary` (5 files, 130 insertions, 48
  deletions). Pushed to `origin/master/zeoruntime-repo2`.
- `git diff --cached --name-only` read before the commit: five paths, all
  within `internal/nativeci/`, all owned by this stream. No peer file
  (`internal/delivery/**`, `internal/localci/frozen.go`,
  `internal/service/fleet_ci.go`) appeared staged or was touched. The peer's
  `2032f196` (B1-B4, R2, amendment 7 streaming) is a direct, untouched
  ancestor of the pushed tip.

## 6 — Nothing found beyond Master's own F1-F4

This stream re-read `runner.go`, `runner_isolation_test.go`,
`nativeci_test.go`, `diskguard_test.go` and `templatecontent_test.go` in full
against RULING-435 §4's scope (signals, uid/gid/name kills, filesystem
destruction outside `t.TempDir()`, account/group/launchd mutation) and found
no fifth instance. `retirement.go`'s `retireGuest`/`ForceRetire` and
`recovery.go`'s `observeTart` all reach the guest only through `tartCommand`
(a HOST-side invocation of the `tart` CLI itself - `clone`/`set`/`run`/
`exec`/`stop`/`delete`/`list`), never through `runIsolationScript`, and carry
no test that executes them for real against a live guest in this seat (none
exists to boot). Nothing in this stream's Go test files sends a signal, kills
by uid/name, or mutates an account/launchd domain against the HOST outside
what F1-F4 already named and this rev fixed.

## 7 — restaufwand (superseding SOW-02 §3, only the delta stated)

SOW-02 §3 items 1-8 stand unchanged (Sparring's adversarial forge test,
Principal's `zeobuild` provisioning and proof, the `maxUnresolvedNativeVMs`
behavioral proof, the publication interface gap, a first real signed
receipt, the git-fence re-run, R5/R6/R7, RULING-433's own duplicate-heading
typo). Added by this rev:

9. **Re-verify this rev's own git-independent tests actually pass once `go
   test` is permitted again** — `go build`/`go vet`/`sh -n` prove they
   compile and that the embedded shell is syntactically valid; none of that
   proves `TestGuestIsolationCheckMountUnavailableRefuses` etc. still produce
   the exit codes they assert, since this session could not run them. Low
   risk (no logic changed in the passing tests, only comments and the newly
   syntax-only `TestGuestPrivilegeGuardIsValidPOSIXShell`/existing
   `TestGuestProcessBarrierIsValidPOSIXShell`), but unproven is unproven and
   is named as such rather than assumed.

## 8 — Resume pointer

Report this SOW's head to Master (done in the accompanying message). The
standing holds are unchanged by this rev: no `zeobuild` provisioning, no
guest lifecycle command, no `go test` on this host, by this stream, until
Master/Principal lift the narrower holds RULING-433/434/435 each name.
