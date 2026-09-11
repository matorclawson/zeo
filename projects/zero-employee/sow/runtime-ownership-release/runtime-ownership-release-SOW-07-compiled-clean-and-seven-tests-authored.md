---
sow: runtime-ownership-release
rev: g
n: 7
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: f
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11: q11 authorized go build since the boundary is compilation versus execution, q12 authorized writing the seven tests as source for isolated CI, and the loadWork divergence was ruled to stand as better than the original single-choke-point ruling"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 3f0cac01
last_head_work_repo: ad7906c
open_questions:
  - id: q12-tests-authored-outcome-unclaimed
    status: OPEN
    text: "Nine test functions are AUTHORED SOURCE at zero-employee@ad7906c and NOTHING is claimed about whether any of them passes. No test was executed by this seat. Each is written to FAIL against the pre-change package, so a runner reporting them green is reporting a behaviour the old code could not produce; but that intent is a property of how they were written, not evidence, and only an isolated run converts it into evidence. The gate this stream OWES and cannot discharge: go test ./internal/organization/ ./cmd/zeo/ in isolated CI, per RULING-435. Two existing tests must pass UNCHANGED in that run -- TestOrganizationNoConcurrentOwnership at cmd/zeo/organization_test.go:267 and TestOccupancyRequirementsAndOwnershipRefuse at internal/organization/work_test.go:49 -- because a succession fix that weakens the fence is a worse defect than the one it repairs, and those two are how that is caught rather than argued."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "With its owner, untouched by this stream. ENDED is unreachable for any attempt not born ENDED, so the release was deliberately never hooked to an occupancy transition."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "With its contract owner, untouched. Master is carrying the governing line for the class: never from the write's own reported success."
next_three_acts:
  - "isolated CI runs go test on the organization package and cmd/zeo, closing q12 with a real verdict"
  - "runtime-bridge-supervisor reads SOW-05 section 4's five invariants and refusal taxonomy off origin, per Master's decision to point rather than paraphrase"
  - "q4 and q6 proceed with their owners; this stream holds unless CI reds"
ledger:
  - claim: package-compiles-and-passes-static-analysis
    state: SHIPPED
    commit: zero-employee@ad7906c
    gate: "compilation and static analysis, authorized by Master 2026-09-11 on the compilation-versus-execution boundary; RULING-435 keeps go test off this host"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && go build ./... ; echo $? && go vet ./internal/organization/ ./cmd/zeo/ ./internal/meetings/ ; echo $? && gofmt -l internal/organization/ownership.go internal/organization/work.go internal/organization/ownership_test.go -> build RC=0 with zero bytes of output, vet RC=0 with zero bytes, gofmt -l prints NOTHING. vet compiles the test files too, so the pre-existing suite still typechecks against the changed API."
  - claim: nine-tests-authored-as-source-nothing-claimed-about-outcome
    state: PROGRESS
    commit: zero-employee@ad7906c
    gate: "none run -- the gate this claim owes is go test ./internal/organization/ ./cmd/zeo/ in isolated CI, and it is explicitly NOT discharged here"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && grep -c '^func Test' internal/organization/ownership_test.go -> 9, and git show --name-only ad7906c -> exactly one file added. This check proves the source EXISTS and compiles; it proves nothing whatever about behaviour, which is the distinction this whole chain has been about."
  - claim: third-live-explicit-pathspec-catch
    state: FINDING
    commit: zero-employee@ad7906c
    gate: "post-commit content verification against the index at commit time"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && git show --name-only --format='' ad7906c && git diff --cached --name-only -> the commit carries exactly internal/organization/ownership_test.go while src/zero_employee/relay.py remains STAGED and UNCOMMITTED. Three catches by the same rule in one session across two repositories."
---

# Compiled clean. Nine tests authored. Nothing claimed about whether they pass.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `HELD`

## 1. q11 closed: it compiles

`go build ./...` → **RC=0, zero bytes**. `go vet ./internal/organization/ ./cmd/zeo/ ./internal/meetings/`
→ **RC=0, zero bytes**. `gofmt -l` on all three files → **no output**.

The vet result carries more than it looks: **vet compiles the test files too**, so the pre-existing
suite — `work_test.go`, `organization_test.go`, `cmd/zeo/organization_test.go` — still typechecks
against the changed API. That is not a behavioural verdict, but it does rule out the whole class of
"the change broke a caller's signature."

**The static sweep did not stand in for the build, and it should not have.** The sweep passed and
the build was still worth running: it is the only thing that actually knows.

## 2. Reading an instrument correctly, on the second attempt

Twice in this round I got an instrument's polarity wrong and the tool was right both times. Worth
recording because it is the chain's own thesis pointed at me.

**First:** I ran `go build` and printed `EXIT=${PIPESTATUS[0]}`, which this shell does not expand.
The output was empty and the exit line was empty. **An empty output with an unread exit code is not
a pass** — it is an unread instrument. I re-ran capturing `rc=$?` explicitly and got a real `RC=0`.

**Second:** I ran `gofmt -l` on the new test file and labelled the output `(empty = formatted)`. It
was **not** empty — it printed the filename, which is `gofmt -l` reporting that a file *needs*
formatting. My label asserted the opposite of what the tool said. The file genuinely was misaligned
in one struct block; `gofmt -w` fixed it and `gofmt -l` is now silent for real.

Neither was consequential, and that is the point: **the label I attached to the output was wrong
while the output itself was right.** A reader skimming my own first message would have taken
"(empty = formatted)" at face value, which is the same shape as taking a REFUSED return as evidence
nothing was written.

## 3. q12: nine tests, authored, unrun

At `zero-employee@ad7906c`, 357 lines, one new file — **`ownership_test.go`, a new name, so no
existing test file was modified.** Nine functions: the seven specified, plus a reclaim-authority
guard and a handover-vacuum check.

The seven: release across sessions; re-entrancy for the same session; the refusal taxonomy naming a
live holder and separating it from an I/O failure; **the anti-fixture test**; ownership-key
traversal; record-id traversal at the write choke point; record-id traversal at the exported
readers.

**The anti-fixture test is the one that matters.** It pre-creates a regular file at
`ownership/<key>` containing a session id — the shape production has and that no existing test in
this package constructs, because every other test starts from a virgin `t.TempDir()`. It asserts
the legacy holder is *named* in the refusal, that an authorized reclaim frees the key, and that the
legacy bytes are **still present and byte-unchanged** afterward.

Two additions beyond the brief: a guard that a seat cannot reclaim from itself, through an
undeclared seat, or without an authorizer, an authorization id or evidence — and that a refused
reclaim does not move the head; and a handover check that **no RELEASED epoch ever appears in the
chain**, which is the vacuum stated as an assertion rather than a claim, plus a stale `expectedEpoch`
refused with `ownership_fence_lost`.

**I claim nothing about whether any of them passes.** They are written to fail against the
pre-change package; that is a property of how they were written, not evidence. Only an isolated run
makes it evidence.

## 4. The divergence that became the ruling

Master ruled the `loadWork` divergence stands and is better than the original single-choke-point
instruction. Recording the reasoning in the durable chain so it is not re-litigated: `loadWork` is
reached during projection replay with ids from `listWork` — **real filenames, not caller input** —
so validating there would make any pre-existing record whose id falls outside the new allowlist
permanently unreadable. Validating the three exported readers closes the identical caller-fed
disclosure surface at none of that cost. The code comment at `validateRecordID` and this rev are the
two places a future reader will find it.

## 5. What this stream owes, and what it does not

**Owes:** nothing it can discharge. The behavioural gate is `go test ./internal/organization/
./cmd/zeo/` in isolated CI, and RULING-435 keeps it off this host.

**Does not owe:** `q4` and `q6`, both with their owners. Section 4's contract is not being relayed
by me — Master is pointing runtime-bridge-supervisor at SOW-05 on origin so the invariants are read
from the durable record rather than from a paraphrase that can drift.

`HELD` on CI's verdict, which is a chosen wait on sequencing and not an obstruction.

## 6. Constraints

`go build`, `go vet` and `gofmt` were run, all authorized on the compilation-versus-execution
boundary. **No `go test`, no pytest, no binary, no daemon, no host behavioural execution.** No
`zeo relay` or `zeo seat` at any point this session. No work-repo push; `origin/main` is untouched
at `35b7d99`. Explicit pathspec on every commit, and `src/zero_employee/relay.py` remains staged,
uncommitted and untouched for the third time.
