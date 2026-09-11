---
sow: runtime-principal-definition
n: 68
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision on Packet 1 (accept/amend/refuse) and, separately, on Packet 2 (accept/amend/refuse) are each recorded, citable by path -- either may clear independently of the other. Neither packet is executed by this stream regardless of any ruling; execution is the Operator-reserved live-authority/persistence/launch holds' own concrete review, unaffected by this filing."
restaufwand: "Await two independent clearance decisions. No register(), no promote_principal_authority(), no retire(), no zeo relay/zeo seat CLI invocation, no registry file write, by this stream, under any disposition of this SOW."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- filing two proposals; not itself resolving either"
supersedes: runtime-principal-definition-SOW-67-cli-relay-precedence-containment-acknowledged.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal's decision (msg_5854fa27): retirement of test-1's unverified active authority before any fresh Principal promotion -- a recommendation, not live execution clearance. Framing that settles the operator's own posed impasse (proceed-despite-unknown vs. wait-for-attribution): do not turn missing attribution into an endless prerequisite, and do not call the registry clean -- test-1 stays UNKNOWN as to who wrote it; what gets retired is its unverified ACTIVE AUTHORITY, a different, narrower proposition that does not require knowing who wrote it. Assignment: prepare a finite exact-source before/act/after packet for each of two things, separately checkable -- test-1 retirement, and the proposed Principal promotion -- so a reviewer can clear one and hold the other; retire-then-promote is a sequence, not a transaction. Requirements on both: exact source, a before state with digests, the act as the precise operation, an after state that is independently verifiable. Retain Master g5 and all incident evidence; preserve everything, never delete history -- test-1's bytes and digest are evidence and must survive its own retirement, which is a state transition, not a removal. Distinguish explicitly: the native Principal (this project's own relay seat_type=='principal') and the external Principal binding (principal-zeroemployee-zep7-20260911-codex) are different things -- do not let the packet's language collapse them, the exact identity fork RULING-446 already closed. Still not authorized, unchanged: no live execution, no register, no promote, no registry repair, no service transition -- these remain the Operator-reserved holds' own concrete review. Source only, local commits, Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 2dbf5591bfa4c2dba3a022b2368c5592c31932be
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: packet-1-before-state-independently-verified-fresh-this-round
    state: FINDING
    commit: none
    check: "cat + shasum -a 256 on /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/instances/test-1.json, this round: status active, write_authority workspace-write, seat_type stream, runtime codex, runtime_address t1, every attribution field (repository/worktree/branch/stream/conversation_id/current_sow/base_sha) null, registered_at and last_heartbeat both 2026-09-10T17:12:08.268768Z. sha256 c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11. Read via plain filesystem access (cat/shasum), never the zeo CLI's relay or seat subcommands, consistent with the standing CLI-relay-precedence containment (SOW-67)."
    gate: "shasum -a 256 on the live file, run this round, read-only"
  - claim: packet-1-act-verified-against-retire-s-actual-source-not-assumed
    state: FINDING
    commit: none
    check: "Read relay.py's retire(corpus, instance_id) (def at line 2392) in full this round: under _principal_authority_lock, loads the instance, calls _commit_decider_lifecycle_if_current (a no-op for a non-principal seat_type, confirmed since test-1 is seat_type=='stream' and can never be a canonical decider), sets inst.status='retired' and inst.last_heartbeat=utcnow(), then save_instance(inst) -- EVERY OTHER FIELD (instance_id, runtime, runtime_address, registered_at, repository, worktree, branch, stream, conversation_id, current_sow, base_sha, write_authority, schema_version, seat_type) is left completely untouched by this function; nothing is deleted, nothing is overwritten except the two named fields. A provisioning teardown call follows outside the lock, in its own try/except, raising a distinct RelayError only if THAT step fails, never masking a successful retire(). No zeo seat/zeo relay CLI wrapper for this was located or would be used, per the standing containment (SOW-67); the packet's ACT is the library call directly, against an explicitly-passed, freshly-verified corpus root, never an inherited environment default."
    gate: "n/a -- direct source read of retire()'s full body, no code executed"
  - claim: packet-2-before-state-and-mechanism-independently-verified-fresh-this-round
    state: FINDING
    commit: none
    check: "principal-authority.json re-read and re-hashed this round: unchanged from every prior round this session, sha256 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db, bootstrapped true, decider_instance_id p-second, all eight decider address fields null. register()'s actual parameter-to-field mapping re-verified this round by reading its full ~443-line body (1015-1458), not assumed from the signature alone: there is no runtime_address keyword parameter -- a new instance's runtime_address is set to `thread_id if thread_id else (existing.runtime_address if existing else None)` (line ~1392 in the read span), so a genuine runtime_address must be supplied via the thread_id keyword, not a same-named one that does not exist. promote_principal_authority (def at 1768) re-confirmed to derive the new decider's entire address block from the ALREADY-REGISTERED instance's own row (_DECIDER_ADDRESS_FIELDS, via getattr(inst, ...)), never from arguments to promote_principal_authority itself, and to require supersedes_instance_id name the current decider (p-second) exactly when one exists. Master g5's own instance row independently re-read and re-hashed this round (sha256 d373553fc3d2303463573298f48131feed650b5a387d84507ebfe3506b28208a) -- confirmed present, active, untouched by anything in this packet, and named explicitly as NOT a candidate for any action in either packet."
    gate: "sed -n on register()'s and promote_principal_authority()'s full bodies, and shasum on principal-authority.json and zeoruntime-master-g5.json, all run this round"
  - claim: native-versus-external-principal-distinction-carried-precisely-not-merely-asserted
    state: FINDING
    commit: none
    check: "Packet 2 below refers to the promotion candidate exclusively as 'the native Principal seat (seat_type==\"principal\" in this project's own zero_employee relay schema)' and never as bare 'the Principal' where that could be read as the external binding. The external binding, principal-zeroemployee-zep7-20260911-codex, is named once, explicitly, as OUT OF SCOPE for both packets -- neither packet reads, writes, references as a value, or depends on it in any way. This stream did not independently verify the external binding's own existence or state (it is not this project's own relay registry and is out of this stream's read access as scoped), and makes no claim about it beyond naming it to keep the two concepts separate, per instruction."
    gate: "n/a -- a language/scope discipline applied to the packet text itself, not a runtime claim"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-68 — two separately-checkable recovery packets: test-1 retirement, native Principal promotion (supersedes SOW-67)

## 0. Reading the assignment precisely

Two packets, not one, each with its own BEFORE/ACT/AFTER, each clearable
or refusable without the other. Retirement and promotion share no
technical precondition -- `test-1` is `seat_type: "stream"` and can never
be a canonical principal decider, so its retirement has zero mechanical
bearing on `promote_principal_authority()`'s own preconditions. The
"retire-then-promote" sequence is a **risk-based recommendation**
(resolve the simpler, already-well-understood operation first; hold the
more consequential one to separate scrutiny), not a technical dependency
-- stated here so neither packet is misread as gating the other.

Neither packet is execution. Both remain source-only proposals under the
Operator-reserved live-authority/persistence/launch holds, unaffected by
whatever this SOW's own ruling decides.

---

## PACKET 1 — `test-1`'s unverified active authority, retired

### BEFORE (independently re-verified this round)
```
path:   /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/instances/test-1.json
sha256: c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11
{
  "base_sha": null, "branch": null, "conversation_id": null, "current_sow": null,
  "instance_id": "test-1", "last_heartbeat": "2026-09-10T17:12:08.268768Z",
  "registered_at": "2026-09-10T17:12:08.268768Z", "repository": null,
  "runtime": "codex", "runtime_address": "t1", "schema_version": 1,
  "seat_type": "stream", "status": "active", "stream": null, "worktree": null,
  "write_authority": "workspace-write"
}
```
`test-1` stays UNKNOWN as to who wrote it or why -- nothing in this
packet asserts an author, a cause, or a connection to any other
contamination. Only its currently-active authority is in scope.

### ACT (the precise operation, source-grounded)
```python
from zero_employee import relay
relay.retire(corpus=<explicitly-verified, non-inherited corpus root>, instance_id="test-1")
```
Read directly from `retire()`'s full body (`relay.py:2392`) this round:
under `_principal_authority_lock`, sets `status` to `"retired"` and
`last_heartbeat` to the call's own `utcnow()` -- **every other field is
left untouched**: `instance_id`, `runtime`, `runtime_address`,
`registered_at`, `repository`, `worktree`, `branch`, `stream`,
`conversation_id`, `current_sow`, `base_sha`, `write_authority`,
`schema_version`, `seat_type` all survive byte-for-byte. Nothing is
deleted. `write_authority` remaining `"workspace-write"` on a retired row
is inert, not an oversight: every consumer (`resolve()`, `list_instances()`,
`should_spawn()`) filters on `status` before ever considering
`write_authority`, so a retired row's stale authority label is never
actionable again -- the retirement is real once `status` flips, and the
label survives purely as historical record, exactly as instructed. Since
`test-1` is `seat_type: "stream"` (never a canonical decider), the
canonical-authority-record branch inside `retire()` is a confirmed no-op
for this call -- no other file is touched.

**Explicitly**: not `zeo seat retire test-1` or any `zeo relay`/`zeo seat`
CLI form -- the CLI-relay-precedence containment (SOW-67) stands
regardless of this packet's own disposition. If and when authorized, this
runs as a direct library call against an explicitly-passed, freshly
re-verified corpus root, never an inherited `ZEO_RELAY_ROOT`.

### AFTER (independently verifiable, not a predicted byte string)
A future reviewer confirms retirement by:
1. `status == "retired"` exactly (never any other value).
2. `last_heartbeat` is a well-formed ISO-8601 UTC timestamp strictly
   later than `2026-09-10T17:12:08.268768Z`.
3. Every OTHER field byte-identical to the BEFORE JSON above -- diffed
   field by field, not merely "looks similar."
4. No other file under the relay root changed as a side effect of this
   one call (no canonical `principal-authority.json` write, since
   `test-1` is not a decider) -- confirmed by re-hashing
   `principal-authority.json` before and after and finding it unchanged.

The exact resulting digest is not predicted here (the timestamp makes it
non-deterministic); the four checks above are what "independently
verifiable" means for this packet.

---

## PACKET 2 — the native Principal seat: registered, then promoted, superseding `p-second`

**Scope note, explicit:** "the native Principal" below means exclusively
this project's own `zero_employee` relay `seat_type=="principal"`. The
EXTERNAL oversight binding, `principal-zeroemployee-zep7-20260911-codex`,
is a distinct thing this packet does not read, write, reference as a
value, or depend on in any way -- named once, here, only to keep the two
apart, per instruction.

### BEFORE (independently re-verified this round)
```
path:   /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/principal-authority.json
sha256: 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db
bootstrapped: true, decider_instance_id: "p-second", decider_write_authority: "workspace-write",
decider_runtime: "codex", decider_last_known_status: "active",
all eight decider address fields (runtime_address, conversation_id, repository,
worktree, branch, stream, current_sow, base_sha) null.
history: [ { at: 2026-09-10T22:10:12.736674+00:00, event: "bootstrap", instance_id: "p-second", write_authority: "workspace-write" } ]
```
`bootstrap_principal_authority()` (`relay.py:1570`) is permanently spent
for this project -- confirmed by direct read: it raises unconditionally
whenever `record["bootstrapped"]` is already true, by explicit design,
"even after every subsequent transition." It will not be called again.
Master g5's own row (`zeoruntime-master-g5.json`, sha256
`d373553fc3d2303463573298f48131feed650b5a387d84507ebfe3506b28208a`,
re-verified this round, status `active`) is untouched by this packet and
named explicitly as out of scope for it.

### ACT (two steps, the second gated on the first, both source-grounded)

**Step 1 -- register the real Principal as standby** (no authority
granted yet):
```python
from zero_employee import relay
inst = relay.register(
    corpus=<explicitly-verified, non-inherited corpus root>,
    seat="principal",
    instance_id=<the real seat's genuine, human/Master-verified id -- NOT chosen or guessed by this stream>,
    runtime=<its genuine runtime>,
    thread_id=<its genuine live address -- register() has NO runtime_address parameter;
               this is what becomes runtime_address on the new row, confirmed by direct
               source read of register()'s own field-assignment line, not assumed from the signature>,
    worktree=<its genuine worktree>,
    branch=<its genuine branch>,
    repository=<its genuine repository>,
    base_sha=<its genuine current commit>,
    # write_authority intentionally omitted/None: register() cannot grant
    # a principal deciding authority directly -- bootstrap_principal_authority()'s
    # own docstring states this as a hard stop, confirmed by direct read.
)
```
**This packet supplies no concrete values for the bracketed fields.**
Guessing them would be exactly the "imported guessed prior snapshot"
this whole recovery thread has been refused from the start. Whoever
executes this must supply genuine, independently-verified values, not
this stream.

**Step 2 -- promote, superseding `p-second`:**
```python
relay.promote_principal_authority(
    corpus=<the same explicitly-verified corpus root>,
    instance_id=<the SAME instance_id registered in step 1>,
    write_authority=<the reviewed level -- a decision this packet does not make>,
    confirmed_reviewed_handoff=True,  # set only after an actual, explicit, reviewed decision to transition
    supersedes_instance_id="p-second",
)
```
Read directly from `promote_principal_authority()`'s full body
(`relay.py:1768`) this round: requires the promoted instance to already
exist and be `status=="active"` (satisfied by step 1); derives the new
decider's ENTIRE address block (`runtime_address`, `conversation_id`,
`repository`, `worktree`, `branch`, `stream`, `current_sow`, `base_sha`)
from that JUST-REGISTERED instance's own row via `getattr`, never from
arguments passed to this call -- so the address block is fixed by step 1,
not restated or re-guessable here. Requires `supersedes_instance_id` to
equal the record's current `decider_instance_id` when one exists, which
it does (`"p-second"`) -- satisfied exactly as written above.

### AFTER (independently verifiable, not a predicted byte string)
1. `history[]` gains exactly ONE new entry (a promotion event, naming the
   new `instance_id` and `supersedes_instance_id: "p-second"`); the
   original bootstrap entry for `p-second` is **byte-identical, in
   position, unedited** -- diffed directly against the BEFORE JSON above.
2. `decider_instance_id` equals the new instance's id; every
   `decider_*` address field equals that instance's own row (re-read and
   compared field by field, not merely "populated").
3. `p-second`'s own instance row (`instances/p-second.json`) is
   untouched -- re-hashed and compared to its own already-recorded
   digest.
4. `zeoruntime-master-g5.json` re-hashed, unchanged.
5. `test-1.json` -- if Packet 1 has separately executed -- shows
   `status: "retired"` per its own AFTER checks; if Packet 1 has NOT
   executed, `test-1.json` is unchanged. Either state is valid for
   Packet 2 alone, since the two share no precondition.

No concrete AFTER digest is predicted, for the same reason as Packet 1
(a live timestamp) and additionally because Step 1's own field values are
not filled in by this packet.

---

## Discipline maintained across both

No `register()`, `promote_principal_authority()`, or `retire()` call has
been made by this stream. No `zeo relay`/`zeo seat` CLI invocation, per
the standing containment. No registry file read this round was written
to. Master g5's own row and all incident evidence (`p-second`'s bootstrap
history, `p-live`, `dryrun-principal`, the unexplained relay.py staging
from SOW-66) are named, cited, and left exactly as found -- nothing is
proposed to be deleted in either packet. Committed locally; Master
publishes.
