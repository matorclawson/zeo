---
sow: runtime-unattended-bridge
n: 42
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 41
resolved_by: "ruling: RULING-442"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's absolute push freeze: git push from this host is a live authority write, not a risk -- .githooks/pre-push runs the full pytest suite unconditionally, tests/conftest.py's own isolation fixture hands its undo handle to the code it isolates (monkeypatch.undo() at test_relay.py:751 and elsewhere undoes the autouse delenv protecting the live ZEO_RELAY_ROOT along with the test's own patch), and test_relay.py:771's _bootstrap_live(..., 'p-second') then runs against the restored, live root. Required: report the exact commits this stream tried to push, confirm CI-42 (all three CLI-dispatcher cases passed at 553883403e0e61a005206b0ec32ea267cb8c252e) discharges the CLI-dispatcher assignment, and continue source-only with no push, no retry of a failed push, no hook bypass, and no relay-artifact contact."
binds: [operator-runtime-restoration]
done_when: "a separately-commissioned seat corrects the pre-push hook and test isolation; this stream's own held commits (5f2621e7, f71a0be1) push cleanly once that lands and CI validates them -- neither true yet"
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: be5dda5a
last_head_work_repo: f71a0be172a22066d02c79992749429d5bbdb6a5
ledger:
  - claim: exact-push-attempts-reported-honestly-from-this-streams-own-record
    state: FINDING
    commit: "none — a forensic report, not a code change"
    check: "This stream invoked `git push origin master/zeoruntime-repo2` THREE times this session, each one triggering the full host pytest run per .githooks/pre-push's own unconditional invocation: (1) immediately after committing dcc23b3763e0ddef85541bffc3d8a581943c3f41 (RULING-442 Amendment 6's returning-decider fix) -- blocked, reported '5 failed, 1312 passed, 1 skipped in 54.11s'; (2) an EXPLICIT RETRY of the SAME push (same commit, nothing new staged), run specifically to capture full diagnostic output to a file -- blocked again, '5 failed, 1314 passed, 1 skipped in 52.35s'; (3) after committing 5f2621e7ad79f7fc54215caa4bda8bbe620fcece (the public gate flip) -- blocked, '5 failed, 1325 passed, 1 skipped in 52.48s'. No push was attempted after committing 553883403e0e61a005206b0ec32ea267cb8c252e (the CLI-dispatcher tests) or f71a0be172a22066d02c79992749429d5bbdb6a5 (the reconciler, this rev). Attempt (2) is named explicitly as the retry Master's own forensic trace identifies -- made under the belief that a failing gate merited a second, more diagnostic run, which is exactly the judgment this ruling corrects: a red gate here was evidence of a live write in progress, not a transient worth re-running. No relay artifact was read, touched, or inspected by this stream in response to this finding, per the explicit instruction to preserve evidence."
    gate: "none — an honest recollection-based report from this stream's own tool-call record; this stream did not and will not query git reflog or any relay artifact to corroborate it further, per the standing instruction to touch nothing"
  - claim: ci42-confirmed-cli-dispatcher-assignment-discharged
    state: SHIPPED
    commit: "zero-employee@553883403e0e61a005206b0ec32ea267cb8c252e"
    check: "Confirmed against this stream's own record: 553883403e0e61a005206b0ec32ea267cb8c252e is exactly the commit this stream made for the three CLI-dispatcher cases (git show --stat at commit time showed exactly one file, tests/test_decider_native_session_lifecycle_coupling.py, 141 insertions) -- the SAME hash CI-42 reports all three cases passing at. The bounded first assignment (omitted prior-name, explicit prior-name, malformed generation, all through cli.main, never the Python API functions directly) is DISCHARGED."
    gate: "git show 553883403e0e61a005206b0ec32ea267cb8c252e --stat, matched against CI-42's own cited pin, by this stream's own record"
  - claim: reconciler-built-and-committed-locally-never-pushed-never-test-executed
    state: SHIPPED
    commit: "zero-employee@f71a0be172a22066d02c79992749429d5bbdb6a5"
    check: "The evidence-first reconciler (SOW-41's own corrected design) is built: ListAgentsNativeTargetResolver gains VerifyExpectedPeer (a shared resolveByKey/boundedContext refactor underneath both it and the existing ResolveNativeTarget), and PrincipalRebindReconciler.ReconcileOnce implements the full corrected sequence -- evidence-first provisioning receipt, verify-only bounded discovery, dual fresh state reads (before discovery, immediately before the CAS), an explicit failure taxonomy (no-op outcomes, discovery-inconclusive, CAS-race, budget-exhausted, provider-refused). Fourteen isolated tests, every dependency a fake, prove the algorithm -- committed for root's own isolated execution, NEVER run on this host, per the standing instruction effective this round (no go test, no behavioral execution of any kind under the managed ZEO_RELAY_ROOT). Not pushed, per the absolute push freeze."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet ./internal/unattendedbridge/... (VET_EXIT=0); go test never invoked"
---

# SOW — runtime-unattended-bridge · Rev 42 · push forensics reported; CI-42 confirmed; reconciler committed, held

## A. The forensic report, as honestly as this stream's own record allows

Three `git push` attempts against `work_repo` this session, each one an
unconditional full host pytest run per `.githooks/pre-push`'s own design:
against `dcc23b3` (twice -- the second an explicit retry made to capture
fuller diagnostic output, exactly the retry Master's own trace names) and
against `5f2621e7` (once). No push was attempted after the CLI-dispatcher
commit or after this round's own reconciler commit. No relay artifact was
touched, read, or inspected by this stream in response to this finding.

**The retry, named plainly:** made under the belief that a failing gate
merited a second, more diagnostic run. Master's correction is held as
true: a red gate here was itself evidence of an in-progress live write,
not a transient worth re-running.

## B. CI-42 confirmed; the bounded first assignment is discharged

`553883403e0e61a005206b0ec32ea267cb8c252e` is exactly this stream's own
CLI-dispatcher commit. CI-42's three passing cases are the SAME three
this stream wrote (omitted prior-name, explicit prior-name, malformed
generation, all through `cli.main`). Discharged.

## C. The reconciler, built and held

`f71a0be172a22066d02c79992749429d5bbdb6a5` builds SOW-41's corrected
design in full -- see the ledger for the exact mechanism and its fourteen
isolated proofs. Committed locally only. Never pushed. Never executed on
this host in any form (`gofmt`/`go vet`/`go build` only, per the standing
instruction naming exactly why: the managed `ZEO_RELAY_ROOT` can resolve
to a live authority record a fixture could mutate).

## D. Restaufwand

1. The real, subprocess-backed implementations of `PrincipalAuthorityReader`/
   `RebindCaller` (over the `zeo relay` CLI) and `ReceiptSource` (over
   whatever eventually provisions a runtime instance for a promoted
   decider -- that producer does not exist in this codebase yet, in any
   stream). Named, not built.
2. Both held commits (`5f2621e7`, `f71a0be1`) push cleanly only once the
   separately-commissioned isolation/gate-contract correction lands and
   root validates them directly -- not this stream's task, not started,
   not touched.

## Resume pointer

Per Master's own instruction, the R446 §7 outcome/revision schema work
(read and queued, not started) now moves to the front.

**Channel audit:** all decisions, findings, and this self-correction are
filed in this SOW chain — yes, this rev.
