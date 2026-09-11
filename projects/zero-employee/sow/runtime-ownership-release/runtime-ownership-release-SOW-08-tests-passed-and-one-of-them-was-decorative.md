---
sow: runtime-ownership-release
rev: h
n: 8
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: g
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11: CI-55 closed q12 but found TestOwnershipRefusalNamesHolderAndSeparatesHeldFromUnwritable silently skipping under root, CI-56 reran it as nobody with a nonzero-UID assertion; directive to audit whether any other case depends on an environmental precondition that could quietly absent itself and to assert the precondition rather than trusting it"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 65acdf24
last_head_work_repo: d2f871d
open_questions:
  - id: q13-hardened-suite-not-rerun
    status: OPEN
    text: "The suite was changed after CI-55 and CI-56 and has NOT been re-run. Ten test functions now, up from nine after the split, and NOTHING is claimed about the new and changed cases. Three assertions changed meaning: TestOwnershipRefusalSeparatesHeldFromUnwritable now FAILS LOUDLY under root instead of skipping, so a root-running CI that was previously green on this file will now go RED -- that is the intended behaviour and Master should expect it rather than read it as a regression. Owed gate: go test ./internal/organization/ ./cmd/zeo/ as a NON-ROOT user."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "With its owner, untouched."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "With its contract owner, untouched."
next_three_acts:
  - "isolated CI reruns the organization suite as a non-root user, closing q13"
  - "CI-57's make verify against frozen head 6cd37e22 is read, which is the full-gate question this stream does not own"
  - "q4 and q6 proceed with their owners"
ledger:
  - claim: q12-closed-by-a-runner-this-seat-did-not-control
    state: SHIPPED
    commit: zero-employee@22b62bd7d45787bffeba0cfab5b8e44188ba22d5
    gate: "CI-55, the complete internal/organization suite"
    check: "CI-55 request a3f3b5f7e7c3acffe66f5e3dfb82adb7a91add81b524c9cd45e1bebf5797880a, log 36527 SHA256 2e54f075cf2d845352c8430edee21d727765e621692fd2c93edeba2223bed246 -> organization release, legacy regular-file recovery, reclaim-authority refusal, traversal and no-vacuum handover all passed. Evidence produced by a runner this seat did not control and cannot influence; this seat still executed no test."
  - claim: one-of-my-tests-was-decorative-and-i-wrote-the-skip
    state: FINDING
    commit: zero-employee@22b62bd7d45787bffeba0cfab5b8e44188ba22d5
    gate: "CI-56, the same test rerun as nobody with a nonzero-UID assertion"
    check: "CI-56 request 1d44464804a8eda6ac1419f3c0d38afc619bf6c7aff507fae3a1fc23fc431d8c, log 2197 SHA256 460690491df94d0657d8e0af4cd8afd9479f1afdedb9fc5e5af6868398bb418a -> passed WITHOUT SKIPS. The skip was authored by this seat at ownership_test.go, if os.Geteuid() == 0 then t.Skip; under root the one case distinguishing HELD from UNWRITABLE absented itself and the summary reported it the same colour as a pass."
  - claim: self-audit-found-two-further-assertions-that-examined-nothing
    state: PROGRESS
    commit: zero-employee@d2f871d
    gate: "none run -- owed gate is go test as non-root; compilation only is discharged here"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && go build ./... ; go vet ./internal/organization/ ; gofmt -l internal/organization/ownership_test.go ; grep -c 't.Skip' internal/organization/ownership_test.go -> build and vet RC=0 with zero output, gofmt silent, ZERO skips in the file. Proves the hardening compiles and that no case can silently absent itself; proves nothing about behaviour."
---

# The tests passed. One of them was decorative, and I am the one who made it so.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `HELD`

## 1. q12 closed, by someone else

CI-55 at `22b62bd7` ran the complete `internal/organization` suite and it passed. I authored those
tests claiming nothing about their outcome; the evidence was produced by a runner I did not control
and cannot influence. **That is the only reason the result means anything.** Had I run them myself
and reported green, the report would have been worth exactly what every self-graded green in this
program has been worth.

## 2. The finding, which is mine

`TestOwnershipRefusalNamesHolderAndSeparatesHeldFromUnwritable` **did not pass under CI-55. It
skipped.** I wrote the skip:

```go
if os.Geteuid() == 0 { t.Skip("the unwritable half is meaningless as root") }
```

That looked like care. It was the defect. **A process running as root cannot construct an unwritable
path, so the one case distinguishing `ownership_held` from `ownership_unwritable` — the exact
distinction the entire refusal taxonomy was built around — removed itself from the run, and the
summary printed it in the same colour as a pass.** Only a deliberate rerun as `nobody` (CI-56) found
it.

**It is the same disease this chain has been documenting all day, one layer further in.** A
`REFUSED` return read as nothing-written. A receipt boolean re-asserting what nothing re-derived. My
own `(empty = formatted)` over a `gofmt -l` that had just spoken. And now a skip read as a pass. The
instrument was honest every time; **the summary was the caption.**

## 3. The audit, and it found two more

Master asked whether any other case depends on a precondition that could quietly absent itself. Two
did, and neither involves permissions — which is what makes this a class rather than a root problem.

**The no-vacuum handover check carried its only assertion inside a loop body.** `for _, entry :=
range entries` over an empty directory executes nothing and the test passes. The whole point of that
test — that no `RELEASED` epoch ever appears in the chain — would have been satisfied by a chain with
no records at all. **A loop body is not an assertion when the loop can be empty.** It now asserts
exactly two epoch records exist before inspecting them.

**The record-id traversal test compared a tree snapshot before and after — against a root that
starts empty.** It compared `""` to `""` and reported success having examined nothing. Worse, and
this one generalises: **`snapshotTree` walks from a root, and a traversal by construction escapes
that root.** The detector's reach was fixed in advance while the attack's reach is chosen by the
attacker, so the deep cases — `../../Library/LaunchAgents/com.attacker.plist` — were outside what
the detector could ever see.

Both traversal tests now assert the **exact path the pre-change code would have written to**, with
the reach computed from the attack string so it follows the payload wherever the payload goes. The
one remaining snapshot is guarded against being vacuously empty.

I also added a probe asserting the `chmod` actually bit, because a filesystem that ignores mode bits
would let the unwritable case pass for the wrong reason — the same shape as the skip, one level down.

## 4. The fix is loudness, not passing

Per Master's framing, which is the durable part: **the nonzero-UID assertion makes the test unable to
skip silently, which is stronger than making it pass.** The env-dependent half is now split into its
own test that `t.Fatal`s under root with an instruction, while the half with no precondition
(the holder is named in the refusal) stands alone and runs everywhere.

**Consequence Master should expect rather than read as a regression: a root-running CI that was green
on this file will now go RED.** That is the test working. `q13` carries it.

## 5. Scope, not over-read

Package acceptance at `22b62bd`. **Not full product closure, not live release.** CI-57's `make
verify` against frozen head `6cd37e22` is the full-gate question and this stream does not own it.
`q4` and `q6` remain with their owners; live holds unchanged. Nothing executed by this seat; no
work-repo push.
