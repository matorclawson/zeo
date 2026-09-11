---
sow: runtime-principal-definition
n: 60
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-11'
updated: '2026-09-11'
done_when: "Master or Principal rules on the recovery proposal in s2 (accept, amend, or reject) and separately rules on the mechanical-enforcement proposal in s4 -- both dispositions recorded in a superseding SOW or ruling this stream can cite by path. Neither ruling licenses this stream to execute anything; any actual promote_principal_authority() call remains a distinct, separately-authorized act this SOW does not request."
restaufwand: "Await ruling. No relay artifact touched, no seat authority mutated, no test executed, by this stream, pending disposition."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- filing the escalation; not itself resolving one"
supersedes: runtime-principal-definition-SOW-59-harness-v3-and-v12-approval-packet.md
requested_by: "Master zeoruntime-master-g5, two-part: (1) standing instruction, effective immediately, overriding any test guidance in this stream's commission -- no pytest, no go test, no behavioral execution of any kind on this host under the managed ZEO_RELAY_ROOT; (2) the live principal registry is contaminated -- principal-authority.json reads bootstrapped:true, decider_instance_id:'p-second', write_authority:'workspace-write', runtime:'codex', every binding null, a single bootstrap history entry -- caused by relay_root() prioritizing the process ZEO_RELAY_ROOT over corpus/tmp_path, so tests/test_relay.py's _bootstrap_live(root, instance_id='p-second') wrote LIVE authority state instead of an isolated tmp_path. Four hard prohibitions: do not delete p-second; do not invent or hand-bootstrap a replacement Principal; do not import a guessed prior snapshot; do not treat a test principal as operational authority, not as a baseline, not as an example, not as a shape to copy. Do not unset/override/repoint ZEO_RELAY_ROOT, do not bypass a hook, do not touch any relay artifact. Propose the EXACT SUPPORTED RECOVERY, with audit continuity and a real authorized role binding, BEFORE any seat authority mutation -- a proposal, not an act. Also answer: what, mechanically, distinguishes a real seated Principal from this fixture -- and if the answer is 'the bindings would be populated,' say how that is ENFORCED at bootstrap rather than merely expected, since a record with every binding null was accepted as bootstrapped. Governance-only and source checks remain permitted; isolated CI remains authorized for behavioral proof (elsewhere, not on this host). Source only, commit locally, do not push."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: be5dda5a2bed125bfb8032e252661f6cae8da27b
last_head_work_repo: e54594131e227a0999ecbefd53835b695889ac08
issue_first: true
ledger:
  - claim: contamination-independently-verified-not-taken-on-relay
    state: FINDING
    commit: none
    check: "Read /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/principal-authority.json directly: bootstrapped:true, decider_instance_id:'p-second', decider_write_authority:'workspace-write', decider_runtime:'codex', decider_last_known_status:'active', and all eight _DECIDER_ADDRESS_FIELDS (decider_runtime_address, decider_conversation_id, decider_repository, decider_worktree, decider_branch, decider_stream, decider_current_sow, decider_base_sha) null; history is exactly one bootstrap entry at 2026-09-10T22:10:12.736674Z. sha256 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db, matching Master's claim exactly and matching the preserved evidence copy at runtime-principal-boot-20260910-v2/live-principal-authority-p-second-v1.json byte for byte. Independently read tests/test_relay.py:604-611 (_bootstrap_live, calling relay.bootstrap_principal_authority with instance_id defaulting to 'p-live', overridden to 'p-second' at line 771) and relay.py's relay_root() (line 191): `if configured := os.environ.get('ZEO_RELAY_ROOT'): ... return root` -- returns the env-configured path UNCONDITIONALLY before ever consulting the corpus argument a test passes in, confirming the exact mechanism: a test run in a process carrying a live ZEO_RELAY_ROOT writes live state regardless of the tmp_path corpus the test itself constructed."
    gate: "shasum -a 256 on the live file and the preserved copy, direct read of relay_root()/test_relay.py -- all run this round, read-only"
  - claim: contamination-broader-than-the-one-record-additional-fixture-rows-found-not-acted-on
    state: FINDING
    commit: none
    check: "The SAME live relay root's instances/ directory also contains p-second.json (seat_type principal, status active, matching the canonical record exactly), p-live.json (seat_type principal, status RETIRED, write_authority none, runtime literally 'attacker-runtime' -- almost certainly an adversarial/security test fixture, already demoted within its own test scenario), dryrun-principal.json (seat_type principal, status retired), and test-1.json (seat_type stream, status active, runtime_address 't1'). None of these besides p-second currently hold decider_instance_id in the canonical record. Read only; none touched, none flagged for action in this SOW's own recovery proposal (s2), which is scoped to what Master named -- surfaced here as corroborating evidence that the ZEO_RELAY_ROOT test-isolation defect is systemic, not a single incident, and as context for whoever eventually audits the instances/ directory as a whole."
    gate: "cat on each file, this round, read-only"
  - claim: existing-supported-recovery-mechanism-identified-by-reading-relay-py-not-invented
    state: FINDING
    commit: none
    check: "Read bootstrap_principal_authority() (relay.py:1570) and promote_principal_authority() (relay.py:1768) in full. bootstrap_principal_authority is a ONE-TIME, PERMANENT operation -- it raises unconditionally if record['bootstrapped'] is already true, by design, 'even after every subsequent transition'; the record's own history[0] cites p-second forever, and this can never be undone or repeated by calling this function again. promote_principal_authority is the function its OWN docstring names as the mechanism for 'every transition after the first': it requires an ALREADY-REGISTERED, ALREADY-ACTIVE principal instance (_load_instance_raw + status=='active' check) and derives the new decider's ENTIRE address block (all eight _DECIDER_ADDRESS_FIELDS) from that instance's own registered row via `new_address = {field: getattr(inst, ...) for field in _DECIDER_ADDRESS_FIELDS}` -- never from caller-supplied values, since promote_principal_authority itself takes no runtime/address parameters at all. When the canonical record already names an active decider (p-second does), promotion additionally REQUIRES supersedes_instance_id to equal that current decider, and both facts land in one atomic write, with the prior bootstrap history entry preserved, never deleted or edited."
    gate: "n/a -- direct source read, function bodies quoted precisely, no code executed"
  - claim: mechanical-gap-named-precisely-nothing-currently-requires-bindings-to-be-non-null-anywhere
    state: FINDING
    commit: none
    check: "Checked all three layers a real binding could be enforced at: register() (relay.py:1015) takes worktree/branch/repository/stream/conversation_id/current_sow/base_sha ALL as optional (=None) keyword arguments, with no validation requiring any to be set for any seat type including principal. bootstrap_principal_authority() (relay.py:1570) likewise takes them all optional and validates only confirmed_sole_binding, write_authority's enum membership, and instance_id's syntax -- nothing about the address fields' presence. promote_principal_authority() derives the new decider's address block from whatever the ALREADY-registered instance row happens to hold -- if THAT row was itself registered with null address fields (register() permits this unconditionally), promotion would faithfully copy those nulls forward into fresh canonical authority just as bootstrap did. Conclusion, stated precisely as asked: nothing mechanically distinguishes a real seated Principal from a null-bound fixture at ANY of the three layers today -- confirmed_sole_binding and confirmed_reviewed_handoff are human-ATTESTED booleans, never mechanically-verified claims about what the binding fields actually contain. This is the gap; see s4 for the proposed fix, not yet built or requested to be built."
    gate: "n/a -- direct source read of all three functions' full parameter lists and bodies, no code executed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-60 — principal registry contamination: recovery proposed, mechanical gap named, nothing touched (supersedes SOW-59)

## 0. The standing instruction, acknowledged

No `pytest`, no `go test`, no behavioral execution of any kind on this
host under the managed `ZEO_RELAY_ROOT`, effective immediately, overriding
any prior test guidance in this stream's own commission. This stream has
not run either this entire session for these artifacts -- `py_compile`
only has been the ceiling throughout (self-corrected once, earlier, and
held since) -- and continues to hold it now for a second, independent
reason: this host's `ZEO_RELAY_ROOT` is demonstrated live and writable.

## 1. The contamination, independently verified

`principal-authority.json` at the live relay root: `bootstrapped: true`,
`decider_instance_id: "p-second"`, every one of the eight
`_DECIDER_ADDRESS_FIELDS` null, one bootstrap history entry. Digest and
content match Master's relay exactly and match the preserved evidence
copy byte for byte. `p-second` is a test fixture name
(`tests/test_relay.py:771`); the mechanism is `relay_root()`
unconditionally returning the process `ZEO_RELAY_ROOT` before ever
consulting a test's own `tmp_path` corpus argument -- read directly, not
inferred. A matching `instances/p-second.json` row exists too, and the
same directory holds three further fixture-shaped rows
(`p-live` -- `runtime: "attacker-runtime"`, retired; `dryrun-principal`,
retired; `test-1`, a stream, active) -- none currently hold canonical
deciding authority, surfaced as corroborating evidence, not acted on.

## 2. The exact supported recovery -- a proposal, not an act

`bootstrap_principal_authority()` is permanently spent: it refuses
unconditionally once `bootstrapped` is true, by explicit design, forever.
Re-bootstrapping is not merely undesirable here -- the function itself
will not do it. The existing, already-built mechanism for every
subsequent transition is `promote_principal_authority()`, and it is
exactly shaped for this recovery without modification:

1. **Register the real Principal as a normal, standby instance** via the
   existing `register()` path (seat="principal"), supplying its GENUINE
   `runtime`, `runtime_address`, `repository`, `worktree`, `branch`, and
   (where applicable) `stream`/`conversation_id`/`current_sow` -- real
   values, sourced from the actual, live, human/Master-verified seat
   about to hold authority, never copied from `p-second` (whose own
   fields are all null and are not used as a template) and never a
   guessed prior snapshot.
2. **Call `promote_principal_authority(corpus, instance_id=<real id>,
   write_authority=<the reviewed level>, confirmed_reviewed_handoff=True,
   supersedes_instance_id="p-second")`.** The function requires exactly
   this shape when an active decider already exists (it does:
   `p-second`) -- `supersedes_instance_id` must name it. The new decider's
   entire address block is then derived STRUCTURALLY from the just-
   registered real instance's own row, not supplied ad hoc by this call,
   and both facts (the new decider, the end of `p-second`'s tenure) land
   in one atomic write.
3. **Audit continuity is automatic, not an extra step**: `p-second`'s
   original bootstrap entry stays in `history[]`, unedited, forever --
   the promotion appends a new entry on top. The record then tells the
   true story: a contaminated first bootstrap, followed by an explicit,
   reviewed correction, both dated, neither erased.

This satisfies all four prohibitions by construction: `p-second` is never
deleted (its row and history entry are untouched); nothing is
hand-bootstrapped (bootstrap is never called again -- promotion is a
structurally different function with different preconditions); nothing is
imported from a guessed snapshot (the new binding is freshly registered,
live); `p-second` is never read as a template or baseline (its own null
fields play no role in what gets written for the real Principal).

**Not requested by this SOW:** performing steps 1-2. That is a distinct,
separately-authorized act.

## 3. What blocks this proposal from being actioned today, named plainly

`promote_principal_authority` requires the promoted instance's `status`
to be `"active"` and requires it to already exist as a real, registered
row (`_load_instance_raw`) -- meaning the real Principal must already be
seated and registered via the normal path BEFORE promotion can run. If no
such registration exists yet, that registration (step 1 above) is itself
the next concrete, reviewable act, still short of any seat-authority
mutation -- `register()` for a principal seat defaults to standby
(`write_authority: "none"` unless explicitly granted), so registering the
real Principal does not by itself grant it deciding authority; promotion
is the separate, explicit act that does.

## 4. The mechanical gap, named precisely, per the question asked

**Nothing currently distinguishes a real seated Principal from this
fixture, mechanically, at any layer.** Checked all three: `register()`
takes every address field as an optional keyword with no validation
requiring any of them for any seat type. `bootstrap_principal_authority()`
likewise validates only `confirmed_sole_binding`, the `write_authority`
enum, and `instance_id`'s syntax -- nothing about whether the address
fields are populated. `promote_principal_authority()` derives its address
block from whatever the already-registered instance row holds; if that
row itself has null address fields (which `register()` permits
unconditionally), promotion would faithfully carry those nulls into fresh
canonical authority exactly as bootstrap did here. `confirmed_sole_binding`
and `confirmed_reviewed_handoff` are human-attested booleans -- honest
about being attestations, not mechanically-verified claims about what the
binding fields actually contain.

**Proposed, not built, not requested to be built without a ruling:** a
`require()` at the point either `bootstrap_principal_authority()` or
`promote_principal_authority()` would grant `write_authority != "none"`,
demanding at minimum `runtime_address` and (`repository` or `worktree`)
be non-null and non-empty on the instance being granted authority --
converting "the bindings would be populated" from an expectation carried
by a human-attested flag into a structural precondition the function
itself refuses to bypass. This would not have prevented `p-second`'s
particular contamination (a test-isolation failure that never should have
reached this record at all -- the fix for THAT is `relay_root()`/test
harness isolation, out of this SOW's scope and not proposed here), but it
would prevent THIS SHAPE of record -- authoritative-looking, bound to
nothing -- from ever being accepted as bootstrapped or promoted again,
regardless of cause.

## 5. Discipline maintained

No relay artifact was written, edited, or deleted. No test was executed.
`ZEO_RELAY_ROOT` was read, never unset, overridden, or repointed. No hook
was bypassed. Nothing here treats `p-second`, `p-live`, `dryrun-principal`,
or `test-1` as operational authority, a baseline, an example, or a shape
to copy. This SOW proposes; it does not act. Committed locally only, not
pushed.
