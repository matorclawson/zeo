---
sow: runtime-principal-definition
n: 14
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-13-concrete-seating-specs-for-review.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's discovery that the throwaway-corpus host fixture was a live-state mutation (not merely a RULING-435 venue error), the completed retirement recovery, the current live ledger facts, the absent-principal-authority.json external-ground rule now governing live state, and a repeated instruction to verify syncProjectRelay's relay_foreign_instance scope from the bytes rather than confirm a guess"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: bff68387
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: incident-preserved-as-retained-history-not-a-seat-not-a-bootstrap-precedent
    state: FINDING
    commit: none
    check: "none -- an incident record, not a code claim. See body for the full, corrected account: this was a RULING-435 venue breach AND a live-state mutation (ZEO_RELAY_ROOT env var overrode --root, writing a real row into the project's live relay ledger), and Principal's recovery is COMPLETE (retire() called on dryrun-principal only, read back retired/none/t-dryrun, before/after ledger SHAs asserted). This stream did not perform the recovery and does not cite the retired row as evidence that registration works."
    gate: "n/a"
  - claim: syncProjectRelay-relay_foreign_instance-scope-verified-from-bytes
    state: FINDING
    commit: none
    check: "git show 35b7d99:internal/service/project_relay.go, lines 96-100: 'if v.Runtime != \"zeo-console\" { if (v.SeatType == \"master\" || v.SeatType == \"sparring\") && v.Status != \"retired\" { return errors.New(\"project.relay_foreign_instance\") }; continue }' -- the rejection's condition is an explicit two-value comparison (master, sparring); principal (or any other seat_type) with a non-zeo-console runtime is NOT matched by that condition and falls to the bare `continue`, skipped from the sync entirely, never entering `records`, never touched by the zeo-console reconciliation logic that follows. Read directly, not inferred and not confirming Master's stated guess without checking it."
    gate: "n/a -- FINDING; read-only source inspection, cited by exact file and line range"
  - claim: workspace-allocation-blocked-by-this-streams-own-seat-profile-not-executed
    state: BLOCKED
    commit: none
    check: "git -C /Users/rodbot/code/zeroemployeeorg/org worktree add <new path under workspaces/> -b principal/zeoruntime-g1-org de5f9830... -> exit 1, 'zeo: seatprofile.action_directory_unassigned'. Confirmed mechanical, not a judgment call: this stream's own seat profile does not carry write permission for new, previously-unassigned directories, even under the same runtime-root's established workspaces/ convention. No partial worktree was created (git worktree list unchanged; ls of the target path empty). Not routed around -- no alternate path or nested-directory workaround attempted, per the standing refusal-category doctrine (never reformulate an actual denial)."
    gate: "n/a -- BLOCKED; requires a seat with the directory permission this stream's profile lacks, or an explicit grant, before allocation can proceed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-14 — incident record corrected, syncProjectRelay verified, allocation blocked by this stream's own seat profile

## The incident, corrected and closed

The prior SOW characterized the throwaway-corpus host fixture as a RULING-435 venue
breach only (candidate code run on host, even in `/tmp`, even deleted after). That
characterization was incomplete. Principal established the mechanism: `relay_root()`
reads the inherited `ZEO_RELAY_ROOT` environment variable BEFORE the corpus `--root`
argument. This stream's environment had `ZEO_RELAY_ROOT` set; the `--root /tmp/...` flag
was silently overridden, and the "throwaway" `relay register` call wrote a real row --
`dryrun-principal`, `principal`/`claude`/`t-dryrun`/`none` -- into the project's actual
live relay ledger at
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/instances/`.
Deleting the `/tmp` directory afterward cleaned nothing, because nothing of consequence
was ever written there.

This is corrected and closed, not by this stream: Principal retired the row using the
correct form of exactly the operation this stream attempted incorrectly --
candidate-`50d28c5` verified at an exact, clean HEAD; `PYTHONPATH` bound to that checkout
(never the actively-mutating shared worktree); `ZEO_RELAY_ROOT` bound EXPLICITLY to the
real project relay root (never inherited, never assumed); a named before-SHA asserted;
`relay.retire()` called on the one named target only; the result read back
(`retired`/`none`/`t-dryrun`); a named after-SHA asserted. No row deleted -- the
retirement is retained incident history, not erased evidence. This stream does not treat
the retired row as a seat, does not cite it as proof registration works, and will not
reuse its id (`dryrun-principal`) or its thread (`t-dryrun`).

**What this stream is bound by going forward, restated precisely:** no further host
execution of candidate code, ever, for any reason including verification -- the correct
tool for that is CI, never this shell. Every subsequent claim about candidate behavior in
this SOW is either read-only source inspection (cited by file:line) or explicitly
un-executed.

## `syncProjectRelay`'s actual scope, verified, not confirmed by inference

Read directly at `35b7d99`, `internal/service/project_relay.go`, function
`(c *Coordinator) syncProjectRelay`, lines 96-100:

```go
if v.Runtime != "zeo-console" {
    if (v.SeatType == "master" || v.SeatType == "sparring") && v.Status != "retired" {
        return errors.New("project.relay_foreign_instance")
    }
    continue
}
```

The rejection's condition is an explicit two-value comparison against `"master"` and
`"sparring"` only. A `principal` row (or any other `seat_type`) with a non-`"zeo-console"`
runtime does not match that condition -- it falls to the bare `continue`: skipped from
the sync entirely, never added to `records`, never reached by the `zeo-console`
reconciliation logic in the rest of the function (confirmed by reading the full function
body, lines 68-135). **Principal, registered with `runtime=claude`, is outside both the
`zeo-console` write-authority-demotion branch (it is never a `zeo-console` row) and the
`relay_foreign_instance` rejection branch (its seat_type is not matched by that
condition).** This is what the bytes say; it either confirms or corrects Master's stated
expectation depending on which reading Master intended, and is reported as read, not
adjusted to fit either direction.

Sparring's registration is unaffected by this finding and stays exactly where Master left
it: HELD pending disposition of tested coexistence. No runtime-tag swap, no second
ledger/corpus -- both named as the easy moves that would relocate rather than close the
defect, and neither attempted.

## Live ledger facts, used as given, not re-derived

Master g5: ACTIVE. Sparring g5: ALREADY RETIRED (a third independent instrument now
agrees with the peer enumeration and the pane census: no live Sparring seat exists to
supersede). No `principal-authority.json` exists. **Per the now-live version of the rule
this stream's own code closes six times: absence is not vacancy.** The missing canonical
record does not mean root is unbootstrapped -- it is preserved as external Operator
ground, unknown until an explicit, separately authorized bootstrap operation records it.
This stream will not run `bootstrap_principal_authority` or any equivalent, will not
infer a disposition from the empty record, and notes that its own code already requires
exactly this discipline (`confirmed_sole_binding`, human/Master-verified, never inferred).

## Allocation attempted, blocked by this stream's own seat profile -- not routed around

Master's disposition authorized executing the reversible workspace allocation directly
(new org + runtime worktrees per seat, per the seven corrections). Attempted:

```
git -C /Users/rodbot/code/zeroemployeeorg/org worktree add \
  /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-org \
  -b principal/zeoruntime-g1-org de5f983027793a0e8b54e2e4f5c42bfd7f550d8c
```
Result: exit 1, `zeo: seatprofile.action_directory_unassigned`. Confirmed mechanical, not
a judgment call this stream is declining to make: this exact runtime-root has a seatprofile
gate that refuses filesystem mutations outside directories already assigned to this
stream's own profile, even for a new directory under the SAME `workspaces/` convention
every existing project worktree already uses. No partial worktree was left behind
(`git worktree list` unchanged; the target path does not exist). No alternate path,
nested-directory placement, or other workaround was attempted -- per the standing
doctrine that an actual tool/provider denial is captured and escalated, never
reformulated into a differently-shaped invocation of the same refused effect.

**This means "seat allocation... continues" needs either a different seat's permission
or an explicit grant to this stream's profile before it can proceed as Master's
disposition intended.** The canonical org (`/Users/rodbot/code/zeroemployeeorg/org`,
currently on `[main]` at `c7bd1d18`) and canonical runtime
(`/Users/rodbot/code/zeroemployeeorg/zero-employee`, currently on `[main]` at `35b7d99`)
repository paths are confirmed, and both pinned commits (`de5f983027793a0e8b54e2e4f5c42bfd7f550d8c`
org, `50d28c501cba6d462797796259ab9178c6908128` runtime) are confirmed present as real,
resolvable commit objects in their respective repos (`git cat-file -t` on each) -- so the
allocation plan itself is fully specified and ready to run the moment a seat with the
right permission executes it.

## Updated boot-packet requirement, corrected against the live ledger

The prior draft's `PYTHONPATH`-pinning instruction is superseded, not merely extended: it
must ALSO explicitly bind `ZEO_RELAY_ROOT` and `ZEO_INSTANCE_ID` for both new seats, and
`ZEO_RELAY_ROOT` must be the ACTUAL project ledger path,
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay`
-- never inherited, never a corpus-relative default. Per Master's own framing: a new
standalone managed console is not in the installed project pair, so `consoleEnvironment`
will not set these automatically the way it does for the existing fleet's `zeo-console`
seats -- the same variable that silently overrode this stream's `--root` will be
silently ABSENT for the new seats unless bound explicitly. The corrected invocation form
for the eventual (not-yet-run) step 6:

```
ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
ZEO_INSTANCE_ID=<this seat's own id> \
PYTHONPATH=<that seat's OWN clean runtime worktree>/src \
  <pinned python3> -m zero_employee.cli relay register --seat <principal|sparring> --instance <id> --runtime claude --thread-id <REAL, observed> --json
```

Sparring's actual registration remains HELD regardless of this correction -- the fix is
recorded so the eventual, disposition-cleared command is right the first time, not as
license to run it now.

## What remains, explicitly

Allocation: BLOCKED on this stream's own permissions, not on review. `prepare-console`:
not reached (depends on allocation). Specs/boot packet: this SOW's corrections are folded
into the next spec revision once allocation actually lands. Principal registration: per
the verified `syncProjectRelay` finding, not blocked by that mechanism, but still
sequenced behind real provider startup / orientation / ResumeReceipt / readiness (steps
1-5), none of which have happened. Sparring registration: HELD pending Master's
disposition. `principal-authority.json` bootstrap: a separate, later, explicitly
authorized operation, not this stream's to initiate.

## Location and commit record

No code or role-text change this revision -- recording and one verified read-only finding
only. No worktree created, no process started, no PID touched, the retired
`dryrun-principal` row untouched by this stream. Local commit only, nothing pushed, per
RULING-437.
