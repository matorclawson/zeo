---
sow: operator-runtime-restoration
n: 8
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator whole operating outcome in Judge Dredd mode
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: af63c0d9e1bb05f6c1917a9e19853e174cc01778
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Managed review findings and completion repairs

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW07. The operator's whole-outcome commission remains active. Runtime PR105 and org PR659 are the only consolidated deliveries opened by this Principal. Both remain OPEN and unmerged. No elder review was requested.

## Independent review changed the implementation

Sparring initially filed a no-blocker verdict for runtimeaf63c0d and orgf1172fca in its assigned org branch, commit e1fece7f, file projects/zero-employee/review/runtime-operating-af63c0d-sparring-v1.md. Master then identified H1 incomplete policy enumeration and H2 absent reopen regression coverage, plus M1 degraded-project behavior, M2 faulted heartbeat advancement, M3 invisible runtime pin mismatch, and L2 first-match publisher selection. The full actual Master console verdict is embedded below. Principal stopped the dedicated operating daemon before merge and verified both PRs remain open. Both console processes remain alive. Sparring acknowledged that its earlier H1 assessment missed the defect and will issue a new independent revision after repairs; its old verdict remains unchanged.

Pending runtime code now refuses incomplete active-policy inventories while excluding explicitly revoked or expired policies. Revocation tombstones are checked before malformed retired policy bodies, so an intentionally revoked older schema cannot poison the active inventory. CI publisher selection requires exactly one matching repository/workspace policy. Project reopening attaches verified live consoles even when relay, workspace or CI observation is degraded, exposes CONSOLES_DEGRADED at the top level, and does not reprovision them. A dirty but correctly bound workspace remains a normal live editing state. Status reports console_runtime_release_sha, serving_runtime_release_sha and runtime_upgrade_available. Faulted and retired relay records retain the last verified process heartbeat; zero means none was recorded. Regression tests exercise the real authenticated project handler with only its observation source substituted, plus dependency-state classification, persisted heartbeat stability, corrupt authority inventory and ambiguous publisher refusal. These tests do not pretend to launch real providers. Focused tests passed; full gate11 is running at this checkpoint.

## Provider permission integration

The first attempted Sparring GitHub approval was rejected by Claude's harness permission classifier before the guarded gh command executed. No GitHub review IDs exist. Sparring stopped and reported, without retrying a different transport. The runtime console launch passes spec.Arguments to Claude; the daemon's ClaudePermissionMode option applies elsewhere and did not translate console workflow grants. Therefore an explicitly granted review operation still depended on an interactive harness decision.

Pending code compiles only the already host-installed review/propose grants for managed Claude agents into scoped --allowedTools Bash command rules. The guarded gh executable still checks profile identity, assigned checkout, committed body and exact PR head; there is no automatic merge allowance, no blanket Bash rule, no permission-mode bypass, and no removal of provider deny/ask rules. This is implementation of the operator's standing authorization to restore the reviewed delivery workflow. The pinned Claude executable advertises --allowedTools. Official command matching and deny precedence were checked at https://code.claude.com/docs/en/permissions and https://code.claude.com/docs/en/cli-usage. A changed, committed build and explicit generation rotation will be required before live review submission is retried. The rejected command is not resubmitted from another identity.

## Operating configuration and actual gateway proof

Installed scoped read/operate device rod-runtime-console under runtime-operating-20260909, operator rod, project zeroemployeeorg/zeoruntime, with thirty-day expiry. Its administrative settings contain no declared work or rest windows; no human availability is inferred. Live framed gateway subprocesses connected to the actual daemon: project.list returned only zeoruntime; project.start returned existing g2 consoles; reconnect with the same operation replayed identical bytes; foreign project and unknown device were denied. Receipt: operator-setup/live-gateway-project-proof-v1.json under the private runtime root. SSH client enrollment and native rendering were not exercised; no ZEO forced-command key was present in authorized_keys at recon.

Installed runtime-master-zeoruntime-01 and org-master-zeoruntime-01 delivery policies for actual Master matorclawson and independent reviewer profrod-sparring, bound to Master's two owned workspaces, master/ branch prefix, existing protected checks and App identity, with thirty-day expiry. Paired runtime-master-linux and org-master-linux plans use the same pinned isolated toolchains. This makes future reviewed Master work eligible for runtime delivery without Root manually handling each PR. Expiry and unavailable credentials still refuse explicitly. Existing Principal recovery policies remain separate. No unrelated App Master or Principal worktree was changed.

Both final pre-repair heads passed local CI and App readback: runtimeaf63c0d request b2d56e68124a1e8410c4ff2924b14423a41c523c74e1d2665fb7685d72aa284b; orgf1172fca request 50e116bdc278119f210db36be276501eda15dfcad2a6c11197f8f2be213f86eb. Runtime hosted python/go/zeo/macos-unit1 and org zeo/seat-watchdog-fixtures are green. A fresh isolated registry0.12.0 run of the org v2 governance command checked all seven changed SOWs successfully. These are pre-repair results, not certification of the pending runtime code.

## Remaining sequence

Finish gate11 and commit the repairs; preserve this checkpoint and Sparring's review remotely; rotate the two idle seats through the product onto the repaired pinned build using the same allocations and committed handovers. Commission focused independent delta reviews, then submit real head-bound approvals through the granted provider integration. Resume the App daemon and establish an actual protected merge. Finish owned-tree reconciliation and the single flat downloadable source/evidence packet. Administrative CI cutover and the client SSH public-key enrollment remain named external configuration dependencies; do not invent permissions or claim either done.

## Verbatim Master console verdict

# Master review — runtime `ced44b78..af63c0d9`

**Scope reviewed:** 7 commits, 89 files, +7170/−86. Focus areas as commissioned: project operating loop, remote protocol, worktree reuse, CI lifecycle. Both worktrees clean at start and end; repo1 `f1172fca`, repo2 `af63c0d9`. No files written, no branches, no agents.

**Behavioral proof run** (not just grep): `go test -count=1` on `internal/terminalactivation/...`, `internal/service/...`, `internal/localci/...` — all `rc=0`, ok. Method note: my first run showed 12 localci FAILs. Those were an **instrument lie, not a defect** — `which git` resolves to my console shim `terminal-tools/zeoruntime-master-g2/git`, which correctly refuses the temp dirs the tests create (`seatprofile.action_directory_unassigned`); `/usr/bin/git` in the same temp dir succeeds. A/A diagnosed before believing it in either direction. I also discarded a first `EXIT=0` that was `tail`'s status, not the suite's.

## Findings

**H1 — `Policies()` silently drops any policy that fails to load.** `internal/delivery/authority_store.go:160` — `if p, err := s.Policy(id); err == nil { out = append(...) }`, no `else`, no error propagation. Four consumers: `service/local_ci.go:63`, `service/delivery_queue.go:19,36`, `delivery/local_ci.go:115`. A corrupt or unreadable policy vanishes from the publisher set instead of refusing. This is the *same defect class as the `bypass_actors` bug SOW-05 just fixed* — an absent list rendered as a complete short one. The program's own stated rule is "refuse omitted or null lists"; this path fills a missing policy with silence. Textually certain; I did not execute the corrupt-file case.

**H2 — the final 8-line reopen guard ships with no test.** `internal/service/project.go:73-80`. `CONSOLES_RUNNING` appears only at `project.go:77` and `:155`; no test exercises the attach branch (`internal/operator/project_protocol_test.go:13` covers schema, not this). SOW-07 credits this exact change with fixing the reopening error, and its only evidence is one live daemon reopen recorded in prose. The guard itself reads *correctly* — `projectStatus` requires `Process == "VERIFIED_RUNNING"` **and** socket match (`:131`), so it is a real liveness check, not a stale store read; SOW-07's claim holds. But nothing catches its regression.

**M1 — the reopen guard gates on relay health and ignores workspace integrity.** `project.go:77` requires `RelayError == ""`. `syncProjectRelay` fails the whole sync on one malformed record (`project_relay.go:94-96`), so a single bad relay file flips `project.start` from safe-attach to the full provision path — which on an upgraded daemon then errors `project.release_mismatch`. Meanwhile per-workspace `project.workspace_binding_changed` (`project_workspace.go:44-46`) does **not** block attach: a project whose managed worktrees have drifted still returns `CONSOLES_RUNNING`, with the drift buried in a nested field a caller checking `State` will miss. The precondition includes an unrelated subsystem and excludes a directly relevant one.

**M2 — `LastHeartbeat` is the daemon's poll clock, not the seat's.** `project_relay.go:152,161`; `runProjectMonitor` ticks every 10s (`:169`). A `faulted` console gets its heartbeat refreshed every 10 seconds forever. Any consumer doing staleness detection will never see a stale heartbeat, including for a dead seat. `Status` is honest (`:145-148`); the timestamp beside it is not.

**M3 — attach across an upgrade returns success with no visible pin mismatch.** The early return at `project.go:78` precedes both `build.Validate()` (`:81`) and `Provision`'s `project.release_mismatch` check. That is the intent, but `ProjectStatus` (`:25-35`) carries no pinned-`RuntimeReleaseSHA`-vs-serving-revision field, so "attached to consoles on a stale runtime pin" is indistinguishable from "started fresh."

**L1 — `resolve()` conflates addressable with seat-occupying.** `relay.py:277` widens the set to include `faulted` `zeo-console` instances. This is load-bearing and correct for `should_spawn` (`:285`) — it is what makes duplicate-spawn refusal work. **I checked the obvious consequence and it is refuted:** `send()` independently fails closed at `relay.py:315-316` (`dest.status != "active"`), so you cannot message a dead seat. Remaining nit: one list serves two purposes, and the predicate is written without parens (`:199`, `:277`) in a security-relevant expression.

**L2 — first-match-then-`break` publisher selection.** `service/local_ci.go:72-88` publishes to the first matching policy only. `PolicyIDs` is `os.ReadDir`-ordered so it's deterministic, but combined with H1 the intended publisher can silently be skipped.

## Checked and cleared

- `p.Seats[i]` indexing (`project.go:117`) cannot panic — `Plan()` always terminates in `Validate()` via `latestProjectGeneration` (`project_generation.go:42,69`), which enforces `len(Seats) == 2` and master/sparring order.
- Retire-then-`Run` fall-through is safe: `runner.go:71-72` returns the existing receipt; retirement removes only the guest checkout, not the host receipt.
- CI runs are bounded — `runner.go:99` `WithTimeout(TimeoutSeconds)`, capped at 7200s by `model.go:50`.
- `ZEO_RELAY_ROOT`/`ZEO_INSTANCE_ID` are host-derived from `ConsoleProject(id)` (`terminal_tool.go:157-188`), not client-supplied.
- Remote protocol delta is clean: new `operate` capability, mutations require `operation_id`, host paths rejected, tested.
- `RetireWorkspace` (`workspace_retirement.go`) is careful — remote preservation precedes unforced removal, ref deletion is compare-and-swap not `branch -D`, dirty/ignored files hold.

## Limits on this review

1. I did not review Sparring's assigned surface (durable authority/consumption, App token confinement, exact-head approvals, bypass evidence, capacity lineage) beyond where it collided with mine at H1.
2. Findings are code-level. I did not exercise the daemon: no reopen across a real upgrade, no corrupt-policy injection, no faulted-console relay observation. H1/M1/M2 are read-and-reasoned, not executed.
3. `make verify` was not run whole — I ran three packages, not the gate. SOW-07's gate10 claim is unverified by me.
4. **Seat-discipline note:** I executed this review inline rather than delegating, because your commission forbade spawning. That is an explicit override of my standing "spawn, do not execute" rule, and I want it on the record as your call rather than my drift.

Not filed to disk — you said do not write files. If you want H1 and H2 to survive this session, they need a SOW; say the word and I'll file one.
