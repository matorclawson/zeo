---
sow: runtime-principal-definition
n: 21
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-20-preflight-run-principal-blocked-by-accepted-35-launch-blocked-by-tool-permission.md
requested_by: "Master zeoruntime-master-g5: the bounded provider_check.go role-map fix, then the second bounded assignment that the role-map fix alone does not unblock Sparring registration -- project_relay.go's relay_foreign_instance still rejects any active non-zeo-console master/sparring row, and a coherent allowlisted compatibility fix or explicit transition evidence was required, named before registration is released, with no runtime tag substitution, no shadow ledger, and no weakening of the check itself"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: dc2c94aac25594e6a8fbe0e4581712a5e15f9cac
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: provider_check-role-map-accepts-principal-unknown-seat-still-refused
    state: SHIPPED
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "gofmt -l internal/terminalactivation/provider_check.go internal/terminalactivation/provider_check_principal_test.go -> clean; go build ./internal/terminalactivation/... -> exit 0; go vet ./internal/terminalactivation/... -> exit 0. TestVerifyClaudeAgentContextAcceptsPrincipalAndStillRefusesUnknownSeat (authored, not executed by this stream per RULING-435) proves both halves against the existing, reused restorationFixture helper: a legitimate principal spec passes VerifyClaudeAgentContext, and an unknown seat value still fails it."
    gate: "compile and static-analysis only on this host (RULING-435 forbids test EXECUTION, not authoring or compiling); the isolated CI harness is the actual behavioral gate for this claim, not run by this stream"
  - claim: relay_foreign_instance-allowlisted-compatibility-fix-legitimate-accepted-unrecognized-still-refused
    state: SHIPPED
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "gofmt -l internal/service/project_relay.go internal/service/project_relay_foreign_instance_test.go -> clean; go build ./internal/service/... -> exit 0; go vet ./internal/service/... -> exit 0. The foreign-instance decision was extracted into a small, named, directly-testable predicate (isForeignRelayInstance), proven behavior-preserving at its one call site by direct comparison against the original inline condition before applying. TestIsForeignRelayInstanceAcceptsRecognizedRuntimeAndRefusesUnrecognized (authored, not executed) proves both halves plus three control cases: a sparring row on the allowlisted claude runtime is accepted; a sparring row on an unrecognized runtime is still refused; a retired row, a principal row, and a genuine zeo-console row are all unaffected by the change."
    gate: "compile and static-analysis only on this host; the isolated CI harness is the actual behavioral gate, not run by this stream"
  - claim: sparring-registration-still-not-coherent-until-a-live-transition-deploys-this-fix
    state: FINDING
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "none -- stated plainly, per instruction, rather than engineered around. Both fixes land in the candidate commit above. Neither has any effect on the currently running accepted-35 binary (PID 89190) until a new build compiling this commit is signed and deployed as a new accepted release -- the same held signing/native-custody boundary named throughout this chain. Sparring's registration remains not coherent to attempt before that transition: the running binary still enforces the unmodified checks, and attempting registration now would reproduce the exact failures this SOW just closed in the candidate, for real, against the live daemon."
    gate: "n/a -- disposition, not a runnable check; unchanged in substance from SOW-16, now with the code half actually written"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-21 — both Go-side seat-kind compatibility gaps closed in the candidate

## What shipped

Both gaps Master assigned are the same asymmetry: RULING-440 made `principal` first-class
on the Python `SeatKind` side; the Go side was never mirrored, in two separate places.

**`internal/terminalactivation/provider_check.go`** -- `VerifyClaudeAgentContext`'s
seat-to-agent-name map now includes `"principal": "zeo-principal"`, alongside the
existing `master`/`sparring` entries. Minimal, one-line addition; the check itself is
unchanged in shape and still refuses anything the map does not name.

**`internal/service/project_relay.go`** -- `syncProjectRelay`'s `relay_foreign_instance`
rejection now consults an explicit, named allowlist
(`recognizedNonConsoleRuntimes = map[string]bool{"claude": true}`) before refusing an
active, non-`zeo-console` master/sparring row. The decision itself was extracted into a
small, directly-testable predicate, `isForeignRelayInstance`, proven behavior-preserving
at its one call site by explicit comparison against the original inline condition
(De Morgan's on the seat-type disjunction, matched term for term) before the extraction
was applied -- not assumed equivalent, checked.

Both changes are additions to an allowlist, never a removal or weakening of a check --
satisfying the hard constraint named for both assignments: no runtime tag substitution,
no shadow ledger, no bypass. An unrecognized seat or runtime is refused exactly as
before.

## Both regressions prove two halves, not one

Per the exec-defect regression discipline named in the assignment: a fix proving only
"the legitimate case now works" is indistinguishable from deleting the check. Both new
tests (authored and statically checked -- `gofmt`, `go build`, `go vet` -- never executed
by this stream, per RULING-435) prove the SECOND half explicitly:

- `TestVerifyClaudeAgentContextAcceptsPrincipalAndStillRefusesUnknownSeat` -- a legitimate
  `principal` spec passes; an unknown seat value still fails, using the existing, reused
  `restorationFixture` test helper rather than a new one.
- `TestIsForeignRelayInstanceAcceptsRecognizedRuntimeAndRefusesUnrecognized` -- a
  `sparring` row on the allowlisted `claude` runtime is accepted; a `sparring` row on an
  unrecognized runtime is still refused; three control cases (a retired row, a
  `principal` row, a genuine `zeo-console` row) confirm nothing else changed.

## Still not coherent to seat Sparring on this -- stated plainly

Both fixes exist only in this candidate commit. **Neither has any effect on the running
accepted-35 binary** until a new build compiling them is signed and deployed -- the held
signing/native-custody boundary, unchanged. Sparring's registration is still not coherent
to attempt: the live daemon enforces the unmodified checks regardless of what the
candidate now contains. This is the same disposition SOW-16 already recorded, with its
code half now actually written rather than only described.

## Location and commit record

`zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201` (work_repo, worktree
`master-zeoruntime-repo2`, branch `master/zeoruntime-repo2`), four files, explicit
pathspec, none of the several peer-stream files concurrently dirty in that shared
worktree touched or included. Local commit only -- RULING-437 governs the work_repo
unchanged; the earlier same-session push was to the SOW/governance repo specifically, on
Master's explicit one-time diagnostic instruction, and does not extend to code. Nothing
pushed here.
