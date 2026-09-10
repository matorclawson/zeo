---
sow: runtime-unattended-bridge
n: 27
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 26
resolved_by: "ruling: RULING-442"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master's ruling on SOW-26 (RULING-442 Amendment 1, filed 9126c153) with the four binding conditions, and the immediate follow-up instruction: 'wire it... construct Courier and NativeTargets in bridgeWatchCommand and carry it through to invocation' -- the two conditions that had justified leaving them nil (open classifier defects, an unsettled correlation key) both closed this round"
binds: [operator-runtime-restoration]
done_when: "root's isolated CI (including its own expanded independent harness against the courier classifier) runs green against this exact committed head, and the Principal-route proposal (this rev's own restaufwand) is ruled -- neither is true yet"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: ddd89ff9
last_head_work_repo: 0acff5499b8a31698c74601db28441fbb70c79ef
ledger:
  - claim: ruling-442-amendment-1-implemented-against-all-four-binding-conditions
    state: SHIPPED
    commit: "zero-employee@0acff5499b8a31698c74601db28441fbb70c79ef"
    check: "Condition 1 (never read by any authority-path function, enforced and tested): tests/test_bind_native_session.py's test_refused_bind_leaves_the_principal_authority_record_byte_identical and test_binding_a_non_principal_seat_leaves_the_principal_authority_record_untouched both read _load_principal_authority_record directly before and after a bind attempt (refused and successful respectively) and assert byte-identical equality -- not merely that the refusal happened. Condition 2 (the refusal lives in bind_native_session itself): NATIVE_SESSION_BINDABLE_SEAT_TYPES is checked inside bind_native_session (relay.py), before any write, not only in the bind-native-session CLI wrapper (cli.py), which carries no policy of its own. Condition 3 (default-deny allow-list): NATIVE_SESSION_BINDABLE_SEAT_TYPES enumerates {master, sparring, stream} explicitly; a principal seat_type -- or any future SeatKind value never added to this set -- is refused by the allow-list's own absence, not by a principal-specific carve-out. Condition 4 (rebind preserves prior value, appended): test_rebind_archives_prior_value_appended_never_overwritten proves a rebind appends the displaced binding into native_session_history (never overwritten) and that a SECOND rebind appends a second entry, growing the history rather than truncating it."
    gate: "python3 -m py_compile + ruff format + ruff check on relay.py, schemas/relay.py, cli.py, tests/test_bind_native_session.py (all clean); the test file is committed for root's isolated execution, never run on this host, per this stream's own standing correction (SOW-23)"
  - claim: courier-and-nativetargets-wired-into-bridgewatchcommand-carried-through-to-invocation
    state: SHIPPED
    commit: "zero-employee@0acff5499b8a31698c74601db28441fbb70c79ef"
    check: "bridgeWatchCommand now requires --claude-binary, pins it via this package's own proven executableReference (terminal_prepare.go, content-hashed, never PATH-resolved), and constructs a real *nativecourier.Runner (Config: ClaudeBinary/Deadline/MaxBudgetUSD/GuardRoot, the latter derived from --store-root via a new courierGuardRootFor, mirroring fenceRootFor's own established pattern) and a real unattendedbridge.ListAgentsNativeTargetResolver (Config mirrors the courier's, SettingsRoot from listAgentsSettingsRootFor) whose CorrelationKey is NativeSessionNameCorrelationKey(relayNativeTargetLookup{authority}) -- the RULED shape, never RuntimeAddressCorrelationKey. Both are assigned to BoundTerminalDriver.Courier/.NativeTargets, and CourierCalls is wired to a real CourierCallStore rooted at courierCallRootFor(--store-root) -- the SAME single-send-per-dispatch guard built and proven in this stream's earlier commit (2927a7b), now actually reachable from the production watch loop rather than only from a fake-backed test. go build ./... and go vet (scoped to cmd/zeo, internal/lifecycle, internal/unattendedbridge, internal/nativecourier) both clean."
    gate: "go build ./... && go vet (scoped) && gofmt -l ."
---

# SOW — runtime-unattended-bridge · Rev 27 · RULING-442 Amendment 1 shipped; courier wired through to invocation

## A. What shipped

RULING-442 Amendment 1 (`9126c153`) implemented in full against its four
binding conditions -- see the ledger for exactly how each was met and
tested, not merely intended. `bridgeWatchCommand` now constructs a real
`nativecourier.Runner` and a real `ListAgentsNativeTargetResolver` wired
with the ruled `NativeSessionNameCorrelationKey`, carried through to
`BoundTerminalDriver.Courier`/`.NativeTargets`/`.CourierCalls` -- the two
conditions that had justified leaving these nil (open courier classifier
defects, an unsettled correlation key) are both closed. A stray, untracked
build artifact (`./zeo`, a Mach-O binary left over from an earlier `go
build ./...` in this worktree) was found and deliberately left untracked
and uncommitted -- not source, not staged, not this stream's to clean up
unilaterally in a shared worktree.

## B. What was deliberately NOT touched

The other seat's own in-flight files (`internal/nativecourier/classify.go`,
`classify_test.go`) were modified in this shared worktree at the start of
this round and landed via their own commit before this rev's own commit --
confirmed via `git status --short` before and after staging, with explicit
pathspec used throughout (`git add -- <eight files, named>`), never a bare
`git add -A`.

## C. Restaufwand (1) -- the Principal-seat gap

Per Master's direct follow-up: RULING-442 Amendment 1's own exclusion of
`principal` rows from `bind_native_session()` is deliberate and correct,
not an oversight -- but the project's actual goal is a three-seat runtime
(Master, Sparring, Principal), and the route that serves the other two
structurally cannot serve Principal. A separate, reviewed route for
Principal communication is required before the three-seat goal can be
claimed. This stream's own next SOW (proposal, not implementation) is that
route -- explicitly not a widened allow-list, not a second field under
another name, and not an ambient path.

**Until that route exists and is ruled, the correct claim is "two of three
seats (Master, Sparring) have a delivery route," not "the unattended
bridge is done."**

## Resume pointer

Next act: file the Principal-route proposal as its own rev, `status:
RULING-REQUESTED`, before any of it is built -- matching the SOW-25/26
discipline this exact pattern was just ruled successfully under.

**Channel audit:** all decisions, findings, and this scope statement are
filed in this SOW chain — yes, this rev.
