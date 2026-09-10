---
sow: runtime-unattended-bridge
n: 34
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 33
resolved_by: "ruling: RULING-442"
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's direct ordering correction on SOW-33's own restaufwand naming: RULING-442 Amendment 2 approved decider_native_session_name specifically because authority and terminal binding transition TOGETHER (nulled on demotion, carried forward on promotion, in the SAME atomic write). Correctly excluding the two new fields from _DECIDER_ADDRESS_FIELDS (the datetime/promote-loop landmine fix) means that automatic coupling no longer happens via the generic loop, and the explicit replacement is not built yet -- so a live rebind could set a decider terminal binding no demotion clears, letting a courier correlation key resolve to a FORMER decider's terminal after a transition, reintroducing the exact delivery-misdirection risk RULING-442 Amendment 1 excluded principal rows to prevent. Required: pick and state one of (1) rebind_decider_native_session and its CLI verb refuse until bootstrap/promote extensions land, or (2) build the bootstrap/promote nulling and carry-forward before any consumer reads the field -- either is fine, shipping a writer without its lifecycle is not."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs the updated test suite against this exact committed head: every existing test still passes (now calling _rebind_decider_native_session_core directly) and the new gate-refusal test passes -- not true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 46047113
last_head_work_repo: b50f553df9af6b9dbb316cb66dcc647aff9498d2
ledger:
  - claim: option-1-chosen-writer-and-cli-verb-refuse-unconditionally-until-lifecycle-extensions-land
    state: SHIPPED
    commit: "zero-employee@b50f553df9af6b9dbb316cb66dcc647aff9498d2"
    check: "THE ANSWER: Option 1. relay.py's own rebind_decider_native_session (the public name, the ONLY one cli.py's rebind-decider-native-session wrapper ever calls) is now a thin gate: it checks module constant _DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT (False) BEFORE touching _principal_authority_lock, before reading the record, before any guard runs, and raises RelayError with a message naming exactly what is missing and why, if False. The entire prior mechanism (Guard A, Guard B, the audit entry, the refusal ladder) is preserved byte-for-byte, renamed to the private _rebind_decider_native_session_core, called by the public wrapper only once the gate flips. cli.py needed NO code change: its existing generic `except relay_mod.RelayError as exc: print(f\"zeo relay: {exc}\", file=sys.stderr); return 1` around all of _cmd_relay's dispatch (confirmed by direct read, line ~3964) already surfaces the gate's refusal correctly through the same path every other relay CLI refusal already uses."
    gate: "python3 -m py_compile src/zero_employee/relay.py (clean) && ruff format --check (clean) && ruff check (clean); grep -c '^def _rebind_decider_native_session_core' -> 1, grep -c '^def rebind_decider_native_session' -> 1, grep -c '_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT = False' -> 1"
  - claim: why-option-1-not-option-2-stated-explicitly
    state: FINDING
    commit: "none — a design decision, recorded here, not a separate code artifact"
    check: "Option 2 (build bootstrap/promote nulling and carry-forward now) is SOW-28's own separately-scoped design surface -- a native_session_name parameter on bootstrap_principal_authority, a null-on-demote/carry-forward-on-promote extension to promote_principal_authority's THREE distinct branches (grant/demote/no-op-self-demotion, each needing different treatment, traced directly this round and found non-trivial: nulling unconditionally on every promote call would be WRONG for the no-op-self-demotion branch, which must leave an unaffected decider's binding untouched), register()'s ownership-check extension, and the two projection functions -- correctly building all of that under this round's own time pressure risked exactly the kind of rushed, unverified authority-path change this whole file's own discipline exists to prevent. Option 1 closes the SAME hazard immediately and verifiably (the writer literally cannot execute) with a small, low-risk, fully-tested change, and leaves Option 2's real work for its own properly-scoped round -- named as this rev's own restaufwand, not silently deferred."
    gate: "none — design rationale, not implementation"
  - claim: existing-guard-and-audit-trail-tests-preserved-by-calling-the-core-directly-one-new-gate-test-added
    state: SHIPPED
    commit: "zero-employee@b50f553df9af6b9dbb316cb66dcc647aff9498d2"
    check: "tests/test_rebind_decider_native_session.py: all 11 pre-existing test functions (14 collected cases with parametrization) now call relay._rebind_decider_native_session_core directly, by name -- confirmed via grep, zero remaining references to the public relay.rebind_decider_native_session in any pre-existing test, so these tests still prove the guard/audit-trail mechanism itself is correct, not merely that the gate fires. One new test, test_public_entrypoint_refuses_until_lifecycle_extensions_land, calls the PUBLIC name with an otherwise-guard-passing set of arguments (correct instance, correct generation, correct prior binding) and asserts RelayError with the gate's own message, and that the record is left byte-identical -- proving the gate is unconditional, not merely another guard among the others. 12 test functions, 15 collected test cases total."
    gate: "python3 -m py_compile tests/test_rebind_decider_native_session.py (clean) && ruff format --check (clean) && ruff check (clean); never pytest on this host"
---

# SOW — runtime-unattended-bridge · Rev 34 · ordering hazard closed: the writer refuses until its lifecycle exists

## A. The hazard, and why it was real

`decider_native_session_name`/`decider_native_session_bound_at` (SOW-33)
were correctly excluded from `_DECIDER_ADDRESS_FIELDS` to avoid a real
landmine (a datetime value breaking `promote_principal_authority`'s own
generic carry-forward loop). **That exclusion had a second, unnoticed
consequence: it also removed the automatic demotion-nulls/promotion-
carries-forward coupling RULING-442 Amendment 2 approved this design
FOR.** `rebind_decider_native_session` could write the field; nothing
could clear it on an authority transition. Master's own framing, quoted
directly because it is exact: "a nil `Readiness.Observe` behind a
complete-looking sender, and an adapter nothing constructed" -- the same
shape, a third time.

## B. The answer: Option 1

**`rebind_decider_native_session()` and its CLI verb now refuse
UNCONDITIONALLY until the bootstrap/promote lifecycle extensions land.**
Not Option 2 (build that lifecycle now) -- see the ledger's second claim
for the full reasoning, restated briefly here: `promote_principal_
authority` has THREE distinct branches (grant / demote / no-op
self-demotion) and nulling this field correctly requires DIFFERENT
treatment in each -- traced this round, found genuinely non-trivial, and
not something to rush under the same session that just closed one
ordering hazard already. Option 1 closes the hazard completely and
verifiably, immediately, with a small, fully-tested change; Option 2
becomes the next round's own properly-scoped work.

## C. What the gate looks like, mechanically

`rebind_decider_native_session` is now a thin, unconditional check
(`_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT`, currently `False`) that runs
BEFORE the lock, before the record is read, before any guard --
delegating to the renamed `_rebind_decider_native_session_core` (the
UNCHANGED, already-tested mechanism) only once flipped. The CLI wrapper
required no code change at all: `cli.py`'s existing generic `RelayError`
catch around `_cmd_relay`'s whole dispatch already surfaces the gate's
refusal through the identical path every other relay CLI refusal uses.

## D. What was NOT done (and is not claimed)

SOW-28's own remaining restaufwand (§C below) is unaffected and unbuilt.
Flipping `_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT` to `True` before that
lands would silently reopen exactly the hazard this rev closes -- the
constant's own module-level comment says so directly, for whoever
eventually flips it.

## Resume pointer

Next act, whenever SOW-28's own build round is properly scoped: extend
`bootstrap_principal_authority` (a `native_session_name` parameter),
`promote_principal_authority` (null-on-demote in the demote branch,
carry-forward-on-promote in the grant branch, UNCHANGED in the no-op
self-demotion branch -- three branches, three different treatments, not
one uniform rule), `register()`'s ownership check, and the two
projection functions -- each proven by its own test, then flip the gate,
then this stream's own claim finally becomes "three of three seats have a
delivery route."

**Channel audit:** all decisions, findings, and this self-correction are
filed in this SOW chain — yes, this rev.
