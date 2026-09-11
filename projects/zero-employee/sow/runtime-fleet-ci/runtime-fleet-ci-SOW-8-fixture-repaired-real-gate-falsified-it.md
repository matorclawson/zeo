---
sow: runtime-fleet-ci
n: 8
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 1
issue_first: false
supersedes: runtime-fleet-ci-SOW-7-single-read-fix-and-r1-closed.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, relaying Principal's real isolated gate failure (request 08fe4d65) against 03415a5
last_head_sow_repo: e803120ddaafd01a930a4e34adb092688b8db61c
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
ledger:
  - claim: fixture-repaired
    state: SHIPPED
    commit: zero-employee@a7cdd03
    check: "internal/localci/receipt_digest_test.go: HeadSHA changed from strings.Repeat(\"h\",40) (not hex) to strings.Repeat(\"c\",40) (valid hex, distinct from BaseSHA's \"b\"); Request.CreatedAt set to a fixed non-zero time.Date(2026,1,1,...UTC) instead of zero.UTC() (a no-op on a zero time.Time); Receipt gained StartedAt (same fixed time) and CompletedAt (fixed time + 1 minute, not before StartedAt). Re-audited the ENTIRE fixture field-by-field against every predicate in Plan.Validate/Request.Validate/Receipt.Verify (model.go, read in full this rev) per Principal's falsifier's named blind spot ('any later fixture defect not yet reached') -- no further zero-value or wrong-alphabet field found. go build -buildvcs=false ./internal/localci/... and go vet on the same both clean. go test explicitly NOT run, per Master's direct instruction this rev and RULING-435's standing boundary."
    gate: "go build -buildvcs=false ./internal/localci/... && go vet ./internal/localci/... (go test explicitly withheld both by RULING-435 and by this rev's direct instruction not to self-check via host execution)"
  - claim: unrun-test-claim-corrected
    state: FINDING
    commit: "none — a self-correction of language, not a code change"
    check: "none — human_needed: stated plainly per Master's direct instruction. SOW-6 and SOW-7 both described TestReceiptDigestMatchesLegacyInlineComputation as 'pinning' the byte-equality claim. It had never executed. A test that has never run is a hypothesis, not a pin -- withholding execution under RULING-435 was correct; describing an unrun test's claim as proven was not. This SOW's own ledger entries above are worded to reflect only what was actually verified: static field-by-field re-audit against the read model.go source, not test execution, and not a repeated claim that the test proves anything until Principal's isolated worker actually runs it."
open_questions: []
restaufwand_detail: |
  Standing by for Principal's repeat isolated gate against a7cdd036. If it
  passes, TestReceiptDigestMatchesLegacyInlineComputation becomes a real pin
  for the first time; if it fails again, the exact failure and line will be
  reported and repaired the same way, not argued with. R1 closed (SOW-7),
  R3 confirmed (SOW-5), R4 blocked-on-Principal (SOW-5) -- all unchanged.
---

# Fixture repaired against a real, verified gate failure; an overclaim corrected

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW-7. Principal's real isolated full gate ran candidate `03415a5`
and failed exactly once, in this stream's own new test:
`TestReceiptDigestMatchesLegacyInlineComputation`,
`receipt_digest_test.go:98`, `ci.request_invalid`. Everything else in the
suite passed — Python 1188/1 skip, and every enumerated Go package except
`localci`, including the peer-owned `nativeci` and `terminalactivation`.
Master verified all three defects directly in the bytes before relaying
them, rather than passing along a description.

## The three defects, and the fix

1. `HeadSHA: strings.Repeat("h", 40)` — `h` is not in `[a-f0-9]`
   (`shaPattern`, `model.go:21`); `Request.Validate` (`model.go:87`)
   rejected it. `BaseSHA`'s own `strings.Repeat("b", 40)` was already valid
   hex, which is exactly why the asymmetry read as fine at a glance. Fixed
   to `strings.Repeat("c", 40)` — valid hex, and deliberately a different
   digit than `BaseSHA` so the two fields still exercise two genuinely
   distinct values rather than coincide.
2. `request.CreatedAt = request.CreatedAt.UTC()` — `.UTC()` on a zero
   `time.Time` returns a zero `time.Time`; it was never a real timestamp.
   `Request.Validate` rejects `CreatedAt.IsZero()`. Fixed to a fixed,
   deterministic non-zero value, `time.Date(2026, 1, 1, 0, 0, 0, 0, time.UTC)`
   — deterministic rather than `time.Now()`, since nothing about this test's
   claim needs wall-clock time.
3. The `Receipt` literal set no `StartedAt`/`CompletedAt`, both defaulting
   to zero. `Receipt.Verify` (`model.go:111`) rejects `StartedAt.IsZero()`
   and `CompletedAt.Before(StartedAt)`. Fixed: both set from the same fixed
   time, `CompletedAt` one minute after `StartedAt` — non-zero and
   correctly ordered.

All three repaired in one pass, per the direct instruction, rather than
risking a second isolated-gate round trip on a partial fix.

## Re-audit against the falsifier's named blind spot

Principal's falsifier is explicit that its own blind spot is "any later
fixture defect not yet reached." Read `internal/localci/model.go` in full
this rev (not from memory) and traced every field the fixture sets against
every predicate in `Plan.Validate`, `Request.Validate`, and
`Receipt.Verify`: schema strings, `namePattern`/`shaPattern`/`digestPattern`/`repoPattern`
matches, the `CheckName` prefix and length bounds, `WorkerBinary`'s exact
string match, `Commands` non-empty/length bounds, `TimeoutSeconds`'s range,
the `Colima` file-reference shape (unchanged from `localci_test.go`'s own
already-proven `/usr/bin/true` pattern), `Executor`'s exact string,
`Image`/`WorkerSHA256`/`PlanDigest` cross-matches between `Plan` and
`Receipt`, `LogDigest`/`LogBytes` against the actual written blob, and the
`PASSED`/`ExitCode` pairing. No further zero-value or wrong-alphabet field
found. This is a static re-audit against the read source, not a test run —
named as such, not overstated.

## The lesson, stated plainly per direct instruction

SOW-6 and SOW-7 both described this test as "pinning" the byte-equality
claim. It had never executed. **A test that has never run is a hypothesis,
not a pin.** Withholding execution under RULING-435 was, and remains,
correct — nothing about the boundary was wrong. What was wrong was the
language: reporting an unrun test's assertion as though it had already
proven something. This rev's own ledger entries are worded to reflect
exactly what was actually done — a careful static re-audit — and exactly
what remains outstanding — Principal's isolated worker actually running it.

## Verification and boundary

`go build -buildvcs=false ./internal/localci/...` and `go vet` on the same
— clean. `gofmt -l` clean. **`go test` was not run**, per this rev's direct
instruction not to self-check candidate tests on this host, on top of
RULING-435's standing boundary. Git tree state checked before commit:
`git status --short` showed only this stream's own file modified (plus an
untracked peer SOW file in the sow_worktree, left untouched); `git diff --cached --name-only`
confirmed the single file before commit.

Candidate head for Principal's repeat isolated gate:
**`a7cdd036b8aa1075418f1b546cb37ab0300f1535`** on `master/zeoruntime-repo2`.

All decisions/ruling-requests this session are filed in the SOW chain: yes
— none new this rev beyond what is recorded above.
