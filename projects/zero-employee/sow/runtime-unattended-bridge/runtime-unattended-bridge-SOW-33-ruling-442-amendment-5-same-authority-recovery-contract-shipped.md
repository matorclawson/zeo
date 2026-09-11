---
sow: runtime-unattended-bridge
n: 33
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 32
resolved_by: "ruling: RULING-442"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-442 Amendment 5 (ruling/RULING-442-receiver-structured-result-submission-contract.md, filed 308a5fc7): APPROVED, build it. Master's own message named all three of SOW-32's grounds correct (fresh-project case structurally safe, recovery-from-loss bound by a stated contract clause rather than a false code-level guarantee, the fourth counterexample tested against constructed history lists independent of any live migration function) and recorded, as its own admission, that Master's stated Amendment-4 mechanism (an automated migration function) was fiction -- SOW-32's direct read of relay.py found no such function exists. Instructed: build the function, the CLI wrapper, and the tests for all four counterexamples."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs the four new tests in tests/test_rebind_decider_native_session.py against this exact committed head and all pass, plus a behavioral check that rebind_decider_native_session never writes any authority-bearing field -- none of this is true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: b6fc17bd
last_head_work_repo: f120e4077ae31687b5a3a355519277e3dcc77dec
ledger:
  - claim: rebind-decider-native-session-built-with-generation-and-prior-binding-guards-and-a-reconstructable-audit-trail
    state: SHIPPED
    commit: "zero-employee@f120e4077ae31687b5a3a355519277e3dcc77dec"
    check: "relay.py gains _decider_authority_generation (counts history entries tagged 'bootstrap'/'promote', excludes the rebind's own distinctly-tagged entry by construction) and rebind_decider_native_session (Guard A on expected_authority_generation, Guard B on expected_prior_native_session_name, both read fresh under _principal_authority_lock, both required, neither substituting for the other; a successful call writes only decider_native_session_name/_bound_at plus one audit history entry carrying authority_generation_at_rebind, every authority-bearing field and every _DECIDER_ADDRESS_FIELDS entry copied through unchanged by the new_record dict literal's own explicit construction). The two new record fields are deliberately kept OUT of _DECIDER_ADDRESS_FIELDS (that tuple's generic consumers assume plain strings; decider_native_session_bound_at would be a datetime, breaking promote_principal_authority's own generic address-carry-forward loop) -- this round does not touch bootstrap_principal_authority's parameters, promote_principal_authority's derivation, register()'s ownership check, or the projection functions at all, named explicitly as SOW-28's own remaining, separately-scoped restaufwand, not silently assumed complete."
    gate: "python3 -m py_compile src/zero_employee/relay.py (clean) && ruff format --check src/zero_employee/relay.py (clean) && ruff check src/zero_employee/relay.py (clean); tests/test_rebind_decider_native_session.py committed for root's isolated execution, never run on this host, per this stream's own standing correction (SOW-23)"
  - claim: cli-wrapper-added-no-policy-beyond-flag-parsing
    state: SHIPPED
    commit: "zero-employee@f120e4077ae31687b5a3a355519277e3dcc77dec"
    check: "cli.py gains 'zeo relay rebind-decider-native-session --instance ID --expect-generation N [--expect-prior-name NAME] --session-name NAME [--json]', mirroring bind-native-session's own wrapper shape exactly -- parses flags, calls relay_mod.rebind_decider_native_session directly, adds no refusal logic of its own (the actual ladder lives in the function itself, per the same RULING-442 Amendment 1 condition-2 discipline bind-native-session's own wrapper already follows)."
    gate: "python3 -m py_compile src/zero_employee/cli.py (clean) && ruff format --check src/zero_employee/cli.py (clean) && ruff check src/zero_employee/cli.py (clean)"
  - claim: all-four-counterexamples-tested-plus-full-refusal-ladder-and-never-touches-authority-proof
    state: SHIPPED
    commit: "zero-employee@f120e4077ae31687b5a3a355519277e3dcc77dec"
    check: "tests/test_rebind_decider_native_session.py (14 tests): the three original counterexamples (stale authority generation refuses and leaves the record byte-identical, using a legitimate re-promote-same-decider call to advance the generation without a second instance; mismatched prior binding refuses and leaves the record byte-identical, proving Guard B catches a race Guard A's own matching generation would pass; an exercised rebind's own audit entry independently names its prior/new values and the generation it ran under, reconstructable after the fact) plus the required fourth (a directly-constructed 'migrated' history with count PRESERVED at 2 accepts expected_authority_generation=2; one with count CHANGED to 1 refuses a caller still holding 2 -- both against constructed history lists, per Amendment 4's own accepted design, never a live migration function). Plus: not-the-current-decider refuses; unbootstrapped project refuses; malformed native_session_name (empty/whitespace/trailing newline, parametrized) refuses before any write; an identical repeat is idempotent (no second audit entry); and a direct field-by-field proof that a successful rebind changes ONLY decider_native_session_name/_bound_at and appends exactly one history entry, every authority-bearing field and _DECIDER_ADDRESS_FIELDS entry byte-identical before and after."
    gate: "python3 -m py_compile tests/test_rebind_decider_native_session.py (clean) && ruff format --check (clean) && ruff check (clean); never pytest on this host"
---

# SOW — runtime-unattended-bridge · Rev 33 · RULING-442 Amendment 5 shipped: same-authority recovery contract built

## A. What shipped

Per Amendment 5's direct instruction ("Build the function, the CLI
wrapper, and the tests for all four"), all three are built and committed
this round -- see the ledger for exactly what each claim proves, not
merely intends.

## B. The one scope decision made while building, stated plainly

`decider_native_session_name`/`decider_native_session_bound_at` do **NOT**
join `_DECIDER_ADDRESS_FIELDS`. Discovered while building, not before:
that tuple has two generic consumers (`promote_principal_authority`'s own
`{field: getattr(inst, field[len("decider_"):]) for field in
_DECIDER_ADDRESS_FIELDS}` loop, and `_validate_principal_authority_record`'s
str-or-null check), both shaped for the EIGHT EXISTING fields, which are
all plain strings. `native_session_bound_at` is a `datetime` on
`SeatInstance` -- joining the tuple would have made `promote_principal_
authority`'s generic loop try to carry a raw `datetime` into a record
this file's own validation (and `json.dumps`) both require a string for,
breaking `promote_principal_authority` the first time any promotion ran
after ANY rebind. This is exactly the kind of landmine "reuse the existing
mechanism" can hide -- traced through before committing, not after.

**Consequence, named explicitly, not hidden:** `bootstrap_principal_
authority`, `promote_principal_authority`, `register()`'s ownership check,
and the projection functions (`_project_principal_authority_snapshot`,
`_rebuild_decider_instance_from_record`) are **untouched** this round.
`decider_native_session_name` can only ever be set by
`rebind_decider_native_session()` itself until SOW-28's own remaining
build items land. A promotion or demotion occurring after a rebind makes
the field go **absent** from the record `promote_principal_authority`
writes (its `new_record` dict literal does not mention these two keys) --
`record.get()` reads that as `None`, the SAME "not bound" state as before
any rebind ever happened. **This is the SAFE failure direction** (a future
courier consumer finds no principal-seat native session and refuses,
never silently delivers to a stale, wrong terminal) **but it is
incomplete** -- SOW-28's own remaining restaufwand (§C below) is what
closes it.

## C. Restaufwand (1) -- SOW-28's own remaining build items, unaffected by this rev

Unchanged from SOW-28's own resume pointer: `bootstrap_principal_
authority`'s optional `native_session_name` parameter, `promote_
principal_authority`'s derive-from-promoted-instance / null-on-demotion
extension, `register()`'s ownership-binding check extended to a fourth
immutable component, and the two projection functions. None of this
started this round -- named as still-open, not silently assumed done.

## Resume pointer

Root's isolated CI is the next real verdict (`done_when` above). If it
reds, the fix (never a workaround) is this stream's own; if it passes,
SOW-28's own remaining build items (§C) are the natural next act toward
the actual three-of-three-seats goal.

**Channel audit:** all decisions, findings, and this scope statement are
filed in this SOW chain — yes, this rev.
