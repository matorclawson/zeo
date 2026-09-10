---
sow: runtime-unattended-bridge
n: 31
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 30
resolved_by: "ruling: RULING-442"
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "RULING-442 Amendment 3 (ruling/RULING-442-receiver-structured-result-submission-contract.md lines 307-334), raised by Principal EVIDENCE msg_eed55c4d-1b03-4683-af05-44e233eb77e9: Amendment 2's 'accept the coupling' option is REJECTED -- 'a design in which a routine tmux restart demands a change of who decides is not an unattended runtime; it is a manual runtime with extra steps.' Required of this stream: 'Propose the bounded SAME-AUTHORITY RECOVERY CONTRACT, with EXACT COUNTEREXAMPLES, for review before build... At minimum: a stale authority generation must refuse; a mismatched prior binding must refuse; and the audit record must make an exercised rebind reconstructable after the fact.' Master's direct instruction this round: start it this round, do not defer to a new session -- it depends on nothing in flight and root's v3 review does not gate it."
binds: [operator-runtime-restoration]
done_when: "Master rules on this proposal -- ruling recorded in a superseding SOW rev (or a further ruling amendment) with status != RULING-REQUESTED, after which this stream builds the ruled shape, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 6ea68ba9
last_head_work_repo: 5f831f0db655f5e0ba0baa8a44f2d4734cf18f96
ledger:
  - claim: same-authority-recovery-contract-proposed-with-three-exact-counterexamples-not-built
    state: FINDING
    commit: "none — a design proposal awaiting ruling, no relay.py/schemas/relay.py/cli.py file modified against it"
    check: "See this SOW's own body for the full proposal, grounded by direct reading of src/zero_employee/relay.py's actual bind_native_session (lines 1315-1423), bootstrap_principal_authority (1426-1584), and promote_principal_authority (1587-1710) this round -- confirmed no decider_native_session_name field or authority-generation concept exists anywhere in relay.py/schemas/relay.py yet (grep, zero matches), so this proposal extends SOW-28's still-unbuilt design rather than a live one. No code was written against it."
    gate: "none — design, not implementation"
---

# SOW — runtime-unattended-bridge · Rev 31 · RULING-442 Amendment 3, the bounded same-authority recovery contract, proposed

Per Amendment 3 and Master's direct instruction, this is the proposal, not
the implementation. Nothing below has been built. It extends SOW-28's own
still-unruled design (§1-4 there) by exactly one new write path, reuses
SOW-28's field names and write-surface discipline unchanged, and does not
touch `bind_native_session()` or its allow-list at all.

## 1 — What this adds, and what it deliberately does not touch

**One new function, `rebind_decider_native_session()`, in
`src/zero_employee/relay.py`, alongside `bootstrap_principal_authority`/
`promote_principal_authority`.** It writes `decider_native_session_name`/
`decider_native_session_bound_at` (SOW-28 §1's own proposed fields, not yet
built) **without any authority-bearing write** -- `decider_instance_id`,
`decider_write_authority`, every other `_DECIDER_ADDRESS_FIELDS` entry, are
read and asserted unchanged by this call, never touched by it. This is the
field-separation Amendment 2 already established and Amendment 3 explicitly
preserves: "the per-seat routing field and the decider field remain
distinct" -- this proposal keeps that distinction and adds nothing that
merges them.

**`bind_native_session()` is unchanged, again.** `principal` stays excluded
from `NATIVE_SESSION_BINDABLE_SEAT_TYPES`. This function is a second,
narrower door for exactly one seat_type's own decider-record field, not a
relaxation of the first door.

## 2 — The two guards, grounded in the record's own real shape

Read directly this round: the canonical principal-authority record
(`_empty_principal_authority_record`, schema 2) carries no explicit
numeric generation field today -- only an append-only `history: []` list,
each entry already tagged `"event": "bootstrap"` or `"event": "promote"`
(the only two write sites that append to it). **No new field is needed for
the first guard; it is a computed fact over data already written:**

```python
def _decider_authority_generation(record: dict[str, Any]) -> int:
    """The count of AUTHORITY-BEARING events (bootstrap or promote) in the
    record's own history -- never raw len(history), so that a rebind's own
    audit entry (see §3) does not itself change what callers check against.
    Zero drift risk from unrelated history growth: only the two functions
    that already change WHO decides can ever advance this number."""
    return sum(1 for e in record["history"] if isinstance(e, dict) and e.get("event") in ("bootstrap", "promote"))
```

**Guard A — expected authority generation (counterexample 1).** The caller
supplies `expected_authority_generation: int`, read from a PRIOR call that
loaded the record (the same "read, then act only if nothing moved
underneath you" pattern this file already uses for atomic-replace
concurrency, applied here at the semantic layer instead of the file layer).
`rebind_decider_native_session` refuses unless
`expected_authority_generation == _decider_authority_generation(record)`,
checked under `_principal_authority_lock`, fresh, at write time. **This is
deliberately a check on WHO DECIDES, not on every record mutation** -- a
rebind never advances this counter (§3), so back-to-back rebinds do not
spuriously invalidate each other's callers merely for having read the
record at different moments; only an actual bootstrap or promotion between
the caller's read and this write trips it.

**Guard B — expected prior binding (counterexample 2).** The caller
supplies `expected_prior_native_session_name: str | None`, and the function
refuses unless it equals `record.get("decider_native_session_name")`
exactly, checked in the SAME locked read. **This is a distinct check from
Guard A on purpose:** because a rebind does not advance the authority
generation, two racing rebind calls (no promotion involved at all) would
both pass Guard A -- Guard B is what catches that race, by requiring each
caller to name the exact value it believes it is replacing, the identical
compare-and-swap discipline `bind_native_session`'s own `rebind=True`
path uses for the per-seat field, now applied to the decider field.

**Both guards must pass. Neither substitutes for the other** -- a
promotion invalidates Guard A even if Guard B would have matched by
coincidence; a racing rebind invalidates Guard B even though Guard A still
matches, because no promotion occurred.

## 3 — The audit trail (counterexample 3)

A successful rebind appends ONE new entry to the SAME `history` list
`bootstrap`/`promote` already write to -- never a second, separate log,
never overwriting the two fields it changes without a durable trace of
what they were:

```python
{
    "event": "decider_native_session_rebind",
    "instance_id": instance_id,
    "prior_native_session_name": expected_prior_native_session_name,
    "new_native_session_name": native_session_name,
    "authority_generation_at_rebind": expected_authority_generation,
    "at": now.isoformat(),
}
```

Tagged with its own `"event"` value, distinct from `"bootstrap"`/
`"promote"` -- `_decider_authority_generation` (§2) filters it out by
construction, and any reader walking `history` can reconstruct, for any
point in time, exactly which `native_session_name` the decider field held
and under which authority generation it was changed, the same
reconstructability `bind_native_session`'s own `native_session_history`
append already gives the per-seat field (RULING-442 Amendment 1 condition
4). The write is one atomic `_save_principal_authority_record` call --
the two field changes and the audit entry land together or not at all,
mirroring every other authority-record write in this file.

## 4 — Full refusal ladder (mirrors `bind_native_session`'s own proven shape)

1. `native_session_name` non-empty, no whitespace -- refused before any
   lock is taken, the same validate-before-touching-state discipline every
   receiver-facing write in this file already holds.
2. Record must be bootstrapped (`record["bootstrapped"]` true) -- nothing
   to rebind for a project with no decider at all.
3. `instance_id == record["decider_instance_id"]` -- the caller must name
   the ACTUAL current decider; refused otherwise, independent of and in
   addition to Guard A (defense in depth, not a substitute for it).
4. **Guard A** (§2) -- stale authority generation refuses.
5. **Guard B** (§2) -- mismatched prior binding refuses.
6. Identical repeat (`native_session_name == record.get("decider_native_session_name")`):
   idempotent, no write, mirroring `bind_native_session`'s own identical-
   repeat handling exactly.
7. Otherwise: THE deliberate act -- one atomic write, new
   `decider_native_session_name`/`_bound_at`, plus the §3 audit entry,
   every other `_DECIDER_ADDRESS_FIELDS` entry and every authority field
   (`decider_instance_id`/`decider_write_authority`/etc.) copied through
   UNCHANGED from the record just read.

**No `confirmed_*` review flag, unlike `bootstrap_principal_authority`/
`promote_principal_authority`.** This is a deliberate difference, not an
oversight: those two functions transition WHO decides and require a
human/Master-reviewed confirmation precisely because that decision cannot
be safely automated. This function never transitions who decides -- Guards
A and B ARE the safety, mechanically enforced on every call, which is what
lets ordinary terminal recovery run unattended at all (Amendment 3's own
charter point: requiring a confirmed review step here would just be the
rejected "accept the coupling" option wearing a flag instead of an
authority transition).

## 5 — Why an exercised rebind cannot quietly move the deciding seat's target

- **It cannot run without knowing the truth about both axes it guards.**
  A caller with stale knowledge of either WHO decides (Guard A) or WHAT the
  decider is currently bound to (Guard B) is refused, not silently
  overridden -- there is no path where "I didn't know" resolves to a
  write.
- **It cannot be aimed at a seat that is not the current decider.** Check
  3 (§4) refuses outright if `instance_id` disagrees with the record's own
  `decider_instance_id` at write time, regardless of what Guards A/B say.
- **It carries no authority.** This function never writes
  `decider_instance_id`/`decider_write_authority`/any other
  authority-bearing field -- the exact non-authority-bearing property
  Amendment 1 established for `native_session_name` generally (SOW-27's
  own tested condition 1), now asserted for this specific write path too:
  restaufwand names the test that must prove it (§6).
- **Every exercised call is reconstructable.** §3's audit entry means a
  later reviewer never has to trust that a rebind was legitimate -- they
  can read the exact prior value, the new value, and the authority
  generation it was exercised under, directly from the durable record.

## 6 — Restaufwand if ruled as proposed

Not built yet, named for the build round this ruling would unblock:

1. `rebind_decider_native_session()` in `relay.py`, `_decider_authority_generation()`
   helper, and `_DECIDER_ADDRESS_FIELDS`/schema unaffected (this function
   touches none of them).
2. A CLI wrapper (`cli.py`), mirroring `bind-native-session`'s own shape,
   requiring `--expect-generation`/`--expect-prior-name` explicitly --
   never defaulted, never inferred.
3. Tests proving the three counterexamples directly, each as its own test
   (never inferred from a positive case alone): a stale
   `expected_authority_generation` refuses and leaves the record
   byte-identical; a mismatched `expected_prior_native_session_name`
   refuses and leaves the record byte-identical; a successful rebind's own
   history entry is independently readable and correctly excluded from
   `_decider_authority_generation`'s own count.
4. A test proving this function never writes any authority-bearing field --
   the SAME byte-identical-authority-fields-before-and-after pattern
   SOW-27's own condition-1 tests already established for
   `bind_native_session`, applied here.
5. SOW-28's own remaining build items (§6 there) still stand, unaffected,
   alongside this one.

## Resume pointer

Blocked on Master's ruling on this proposal, same as SOW-28. If ruled as
proposed (or amended), the next act is building exactly the ruled shape --
nothing in §6 above starts before that. Until both SOW-28 and this rev are
ruled and built, the accurate claim remains SOW-27's own: two of three
seats have a delivery route.

**Channel audit:** all decisions, findings, and this escalation are filed
in this SOW chain — yes, this rev.
