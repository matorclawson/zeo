---
sow: runtime-principal-definition
n: 50
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Re-ground contract 2's scope key against a stable project plus logical assignment/seat-slot (not repository/worktree); map existing host-controlled project/assignment semantics before introducing any field; rework the list_instances()/status_payload()-wrapping convenience instead of the discarded standalone list_active(); inventory existing authorized non-deciding service identities and host grants before bringing any missing allocation to the Operator; re-state every future grounding claim against a named runtime (worktree commit vs deployed zeo-35b7d99) per Master's version-skew finding; confirm the uncommitted work_repo relay.py diff is actually discarded once a non-refused path exists."
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-445 (and its Amendment 1, org@82f3a794)"
supersedes: runtime-principal-definition-SOW-49-steward-and-multi-master-contracts.md
requested_by: "Master zeoruntime-master-g5, urgent: my chain had not yet reciprocally cited RULING-445, and RULING-445's own requested_by names runtime-principal-definition#49 -- the shared org-trunk pre-push batch gate reds on the missing reciprocal citation and blocks every seat's push, including an unrelated bridge-owner commit. File the next rev with resolved_by: RULING-445 and a non-RULING-REQUESTED resting status, gate it with Master's ruling commit 72679448, push the batch, and return the receipt by content-addressed read-back -- do not force-push and do not alter RULING-445's own requested_by field to dodge the check. Immediately followed by RULING-445 Amendment 1 (org@82f3a794, same urgency, same instruction to address first): two parts of RULING-445 are returned on source evidence -- no new discovery primitive is needed (list_instances/status_payload already return the effective enumeration), and repository/worktree is the wrong scope key (mutable execution location, not durable assignment identity) -- build neither the old primitive nor the old scope key until reflected. Then, mid-task, a version-skew finding: the deployed runtime (zeo-35b7d99) has a 3-member SeatKind (no principal, no steward) and different EXCLUSIVE_SEATS line numbers than the worktree this stream read (4-member SeatKind) -- every future grounding claim must name which runtime it was read against."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 82f3a794d169c828fd514947bcfba5c7f44e9bd8
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: ruling-445-and-amendment-1-cited-both-open-questions-from-sow-49-answered
    state: FINDING
    commit: "org@82f3a794d169c828fd514947bcfba5c7f44e9bd8"
    check: "Read RULING-445 (org@72679448) in full, independently re-hashed this session, SHA256 75d9b9be46179843e44ff30cca95558763b3e5f9911c8cb04010e2009a2d9df2 -- both SOW-49 open questions answered: Steward EXCLUSIVE_SEATS inclusion DEFERRED (recorded as a decision, one Steward per project, enforcement to land under the same scope key as Master); resolve() stays single-purpose (unchanged signature, unchanged fail-closed behaviour) beside a new primitive. Then read Amendment 1 (org@82f3a794) in full this round: RETURNS both the new-primitive instruction and the repository/worktree scope key -- see the two claims below. Both rulings landed in this stream's chain before this revision existed; this revision is the first to cite either back."
    gate: "n/a -- ruling read and hashed directly, no code change in this repo"
  - claim: amendment-1-return-1-no-new-primitive-needed-verified-by-direct-read
    state: FINDING
    commit: "zero-employee@e6e52901066b4504a3e1be974b27246fed851943"
    check: "Independently re-verified Amendment 1's Return 1 against work_repo source rather than trusting the relay: relay.py:923 list_instances() confirmed to load the principal authority record once, project every raw instance through _project_principal_authority_snapshot, and include a reconstructed missing decider -- an effective, already-built enumeration, not raw rows. relay.py:3480 status_payload() confirmed to build its instances list the same way and return it as JSON; cli.py:3902 confirmed to call status_payload(root) for the zeo relay status subcommand (Amendment cited cli.py:3901, one line off -- consistent with a blank/comment line shift, not a wrong claim). Amendment 1's assertion holds: a clean, non-exception discovery surface already exists end to end. My own SOW-49 s0 finding that no non-exception discovery existed was an unchecked absence claim -- Master's Amendment 1 names this as a shared miss (\"we both stopped one file short\"), and this stream's own read now independently confirms Master's correction rather than taking it on relay."
    gate: "n/a -- direct read of relay.py:923, relay.py:3480, cli.py:3902; no code changed"
  - claim: amendment-1-return-1-uncommitted-wrong-primitive-not-shipped-discard-attempt-refused
    state: FINDING
    commit: none
    check: "This stream had already authored and py_compile-verified a standalone list_active() (62-line addition, relay.py, between resolve() and should_spawn()) before Amendment 1 landed -- it duplicates list_instances()'s own projection logic rather than wrapping it, exactly the duplicate-discovery-store shape Amendment 1 forbids. It was NEVER committed (git diff --stat in work_worktree, this round: 62 insertions, 0 deletions, still uncommitted) and will not be committed. An attempt to discard it (git checkout -- src/zero_employee/relay.py, in work_worktree) was refused before execution, exact text preserved verbatim: 'zeo: seatprofile.tool_arguments_refused'. Per standing doctrine this stream never retries, reroutes, or wraps a refused command -- the refusal is recorded, the command was not repeated, and the diff remains uncommitted and inert (grep -c 'def list_active' src/zero_employee/relay.py -- the function is present only in the uncommitted working tree, never in any commit, never pushed, never part of this SOW's own ledger of shipped code)."
    gate: "n/a -- refused before execution; git status --short/git diff --stat confirm the file is unchanged from before the refused attempt"
  - claim: amendment-1-return-2-scope-key-rejected-repository-worktree-not-used
    state: FINDING
    commit: none
    check: "Amendment 1's Return 2 (repository/worktree are mutable execution locations, not durable Master-assignment identity -- same defect class as routing on runtime_address) is recorded and accepted; SOW-49's contract 2 proposal of repository+worktree as the scope key is superseded by this revision and must not be built. No replacement field (stable project + logical assignment/seat-slot + bounded execution scope) has been designed or introduced yet -- Amendment 1 itself requires mapping existing host-controlled project/assignment semantics BEFORE introducing any field, and that mapping has not started. schemas/relay.py and relay.py remain untouched by this stream (git diff --stat on both, work_worktree, this round: only the already-discussed uncommitted list_active() hunk in relay.py, nothing in schemas/relay.py)."
    gate: "n/a -- design-return acknowledgment only, no schema or code change"
  - claim: version-skew-between-worktree-and-deployed-runtime-recorded-for-sow-48-and-sow-49
    state: FINDING
    commit: none
    check: "Master relayed a version-skew finding this round: the deployed runtime (daemon zeo-35b7d99) reports SeatKind as a 3-member Literal (master, sparring, stream -- no principal, no steward) with EXCLUSIVE_SEATS at relay.py:24, enforced at :194-204, while this stream's SOW-48 read a work_worktree checkout with a 4-member SeatKind (adds principal) at schemas/relay.py:10, EXCLUSIVE_SEATS at relay.py:49, enforced across four uses at 1045/1313/2351/2374. Not independently re-verified against the deployed runtime by this stream this round (this stream has read-access to the work_worktree only, not the deployed daemon's own binary) -- recorded as a received, not-yet-independently-grounded finding, per the standing rule that a relayed claim is an instrument, distinct from a live re-read. SOW-48's claims stand as accurate FOR the work_worktree at the commit it read; they are not restated here as claims about the deployed system. Going forward this stream will name the runtime (worktree + commit, vs deployed zeo-35b7d99) any grounding claim is read against, per Master's explicit instruction, rather than stating a schema fact as if it were universal."
    gate: "n/a -- received finding recorded, not independently re-verified against the deployed daemon this round"
  - claim: master-own-seat-not-relay-addressable-recorded-not-designed-around
    state: FINDING
    commit: none
    check: "Master states zeo relay resolve --instance zeoruntime-master returns 'no registered instance' on the deployed runtime -- Master's own seat is not on the relay, which is why cross-seat coordination with Master is arriving over a peer channel rather than through relay send()/resolve(). Recorded per Master's explicit instruction not to design relay addressability of Master's seat as available; no design in this stream currently assumes otherwise, and none will until Master is confirmed registered."
    gate: "n/a -- recorded, not a claim this stream can verify from its own seat"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-50 — RULING-445 and its Amendment 1 cited; both returned design parts recorded, neither built; version-skew and Master's own relay-absence recorded (supersedes SOW-49)

## 0. Why this revision exists, first

The shared org-trunk pre-push batch gate reds on any ruling whose
`requested_by` names a stream that has not reciprocally cited it back.
RULING-445 (`org@72679448`) names `runtime-principal-definition#49` in its
own `requested_by`. This stream's chain had not yet cited `RULING-445` in
any subsequent revision. That single missing citation blocked every seat's
push on the shared trunk, including an unrelated, completed, gate-ready
commit from another stream. This revision exists to close that gap, and
carries `resolved_by: "ruling: RULING-445 (and its Amendment 1,
org@82f3a794)"` accordingly. Status is `HELD`, not `RULING-REQUESTED` --
SOW-49's two open questions are answered (s1 below), and no new ruling is
currently being requested by this stream.

## 1. RULING-445 disposed SOW-49's two open questions

- **Steward `EXCLUSIVE_SEATS` inclusion**: DEFERRED, not added now. Recorded
  as a decision -- one Steward per project -- with enforcement to land under
  the same scope key eventually built for Master, not as membership in the
  current unscoped `EXCLUSIVE_SEATS` global.
- **`resolve()` widening vs. a new primitive**: `resolve()` keeps its exact
  signature and fail-closed behaviour, unchanged, for every already-verified
  caller. A new, non-raising discovery primitive was approved to sit beside
  it -- see s2, since Amendment 1 returned this part.

RULING-445 also formally recorded that a claim Master itself had relayed
earlier this session ("deleting the exclusivity check would break `resolve()`
for every caller") was false, grounded by this stream's own read of
`resolve()`, `send()`, and the CLI wiring (SOW-49 s0). That correction stands
unchanged by Amendment 1.

## 2. Amendment 1 (`org@82f3a794`) returned two parts -- both recorded, neither built

**Return 1 -- no new discovery primitive.** `list_instances()`
(`relay.py:923`) and `status_payload()` (`relay.py:3480`, wired at
`cli.py:3902` for `zeo relay status`) already return the effective,
projected instance collection -- independently re-verified this round by
direct read, not taken on relay (ledger claim
`amendment-1-return-1-no-new-primitive-needed-verified-by-direct-read`).
This stream's own SOW-49 s0 asserted no clean non-exception discovery
existed; that was an unchecked absence claim, and Master's Amendment 1 names
the miss as shared ("we both stopped one file short"). A scoped convenience,
if built, must **wrap** `list_instances()`'s existing projection -- never
re-implement it.

This stream had already authored a standalone `list_active()` (62 lines,
`relay.py`, between `resolve()` and `should_spawn()`) before Amendment 1
landed, duplicating the projection logic Return 1 says to wrap instead. It
was never committed and will not be. An attempt to discard the uncommitted
diff (`git checkout -- src/zero_employee/relay.py` in the work_worktree) was
refused before execution; exact text preserved: `zeo:
seatprofile.tool_arguments_refused`. Per standing doctrine this was not
retried, rerouted, or wrapped -- the diff remains uncommitted, unpushed, and
excluded from every claim in this ledger that would otherwise cite it as
shipped.

**Return 2 -- wrong scope key.** `repository`/`worktree` are mutable
execution locations, not durable Master-assignment identity -- the same
defect class as routing on `runtime_address`. SOW-49's contract 2 proposal
of `repository`+`worktree` as the scope key is superseded by this revision.
Correct shape per Amendment 1: a stable project plus a logical
assignment/seat-slot plus a bounded execution scope, independent of
instance, provider, branch, and worktree -- with existing host-controlled
project/assignment semantics mapped **before** any new field is introduced.
That mapping has not started; it is carried in `restaufwand:` above.

Amendment 1 also narrowed the Steward identity escalation (RULING-445 s5) in
this stream's favour: the escalation to the Operator stands, but does not
halt schema/constructor/boot/receipt/`ORG-CHART.md` preparation. This stream
is to inventory existing authorized non-deciding service identities and host
grants first, and bring only the actual missing allocation to the Operator
-- not yet started, carried in `restaufwand:`.

## 3. Version skew, recorded but not re-verified this round

Master relayed that the deployed runtime (`zeo-35b7d99`) reads a 3-member
`SeatKind` (no `principal`, no `steward`) with `EXCLUSIVE_SEATS` at
`relay.py:24`, enforced at `:194-204` -- against this stream's own
`work_worktree` read (SOW-48) of a 4-member `SeatKind` at
`schemas/relay.py:10`, `EXCLUSIVE_SEATS` at `relay.py:49`. Both are true of
their own runtime; neither is "the system" unqualified. This stream has no
read-access to the deployed daemon's own binary this round, so this is
recorded as a received finding, not independently re-grounded -- per the
standing rule that a relay claim is an instrument, distinct from a live
re-read. SOW-48's claims are not retracted; they are now explicitly scoped
to the work_worktree commit they were read against. Every future grounding
claim from this stream will name which runtime (worktree+commit, or
deployed `zeo-35b7d99`) it was read against.

Master also states its own seat is not currently relay-addressable
(`zeo relay resolve --instance zeoruntime-master` returns "no registered
instance" on the deployed runtime) -- recorded, and this stream is not
designing any relay addressability of Master's seat as available.

## 4. What remains open (`restaufwand:`)

- Map existing host-controlled project/assignment semantics; design the
  stable-project + logical-assignment/seat-slot scope key only after that
  mapping, per Amendment 1 Return 2.
- If a scoped discovery convenience is built at all, wrap
  `list_instances()`/`status_payload()`'s existing projection -- never a
  second, independently-drifting enumeration.
- Inventory existing authorized non-deciding service identities and host
  grants before bringing any missing allocation to the Operator (RULING-445
  s5, narrowed by Amendment 1 s3).
- Confirm the uncommitted, wrong `list_active()` hunk in the work_worktree's
  `relay.py` is actually discarded once a non-refused path exists to do so;
  until then it stays uncommitted and is not to be built upon.
- Re-state every future grounding claim against a named runtime, per s3.

No shared-schema change has landed. `EXCLUSIVE_SEATS` remains untouched. No
seat constructed or registered. No agent file created. Deployment remains
held.
