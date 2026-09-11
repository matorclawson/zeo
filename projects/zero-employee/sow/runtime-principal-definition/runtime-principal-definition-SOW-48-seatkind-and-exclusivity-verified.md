---
sow: runtime-principal-definition
n: 48
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-47-steward-role-inventory-read-only.md
requested_by: "Master zeoruntime-master-g5: two source findings to VERIFY, not record as fact. First, src/zero_employee/schemas/relay.py:10 reportedly has no Steward SeatKind -- confirm at that line. Second, relay.py:49's EXCLUSIVE_SEATS reportedly contains master and sparring, with register checking those peers and resolve rejecting multiple active instances -- confirm both the constant and the two call sites. If the second holds, record precisely that a parallel-Masters model is structurally blocked, not merely unimplemented, and that removing the exclusivity check alone is insufficient since resolve's own rejection means addressing itself assumes uniqueness -- what the model needs is explicit scoped identity and addressing design. Record only; do not design, implement, or touch EXCLUSIVE_SEATS. Report the exact line references and what is actually found, including if the reports are wrong or narrower than stated."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 27045df8a2384bab8a2f6ecd44113b44753637a5
last_head_work_repo: b50f553df9af6b9dbb316cb66dcc647aff9498d2
issue_first: true
ledger:
  - claim: seatkind-has-no-steward-confirmed-exact
    state: FINDING
    commit: "zero-employee@b50f553df9af6b9dbb316cb66dcc647aff9498d2"
    check: "src/zero_employee/schemas/relay.py:10, read directly: SeatKind = Literal[\"master\", \"sparring\", \"stream\", \"principal\"]. Exactly four members, no fifth. \"steward\" does not appear anywhere in this Literal or, greped across the file, anywhere else in schemas/relay.py. Claim CONFIRMED TRUE, exact quote matches the report. The gap is deeper than a missing agent file, as flagged: SeatInstance.seat_type: SeatKind (line 28) means a Steward instance could not even validate against this schema today, before any registry or agent-definition question is reached."
    gate: "grep -n SeatKind src/zero_employee/schemas/relay.py -- direct read, no interpretation"
  - claim: exclusive-seats-and-three-call-sites-confirmed-with-one-correction
    state: FINDING
    commit: "zero-employee@b50f553df9af6b9dbb316cb66dcc647aff9498d2"
    check: "relay.py:49, read directly: EXCLUSIVE_SEATS: frozenset[SeatKind] = frozenset({\"master\", \"sparring\"}). Exact match to the report. CORRECTION to the report's own count: not two call sites but four uses across three functions. register() (def at 983) checks EXCLUSIVE_SEATS TWICE -- an advisory, non-authoritative pre-lock wait loop at line 1045 (explicitly commented as not the source of truth, can be stale), and the actual authoritative, lock-protected, atomic check at line 1313 that is what genuinely refuses registration. resolve() (def at 2266) checks it once, at line 2351: if seat_type in EXCLUSIVE_SEATS and len(active) > 1: raise RelayError(f\"multiple active {seat_type} instances (fail closed): {ids}\") -- exact match to the report's description, fail-closed on discovering more than one active instance regardless of how it happened. A fourth, previously uncited use exists in should_spawn() (def at 2357, line 2374): if seat_type not in EXCLUSIVE_SEATS: return True; return not resolve(corpus, seat=seat_type) -- a third consumer, not re-implementing the check but deferring to resolve()'s own enforcement, its docstring explicitly documenting that principal is deliberately excluded and this function never answers who holds deciding authority. \"principal\" is confirmed, by direct read of two separate inline comments (near line 1337 and near line 2362), deliberately excluded from EXCLUSIVE_SEATS by design -- its own exclusivity is enforced elsewhere, via RULING-440's canonical authority record, not by a per-instance-row peer scan."
    gate: "grep -n EXCLUSIVE_SEATS relay.py, function-boundary mapping via awk, and direct reads of all four call sites -- no interpretation beyond what the code states in its own comments"
  - claim: consequential-finding-recorded-precisely-not-designed
    state: FINDING
    commit: none
    check: "Recorded exactly as instructed, no design or implementation attached: a parallel-Masters model is structurally blocked today, not merely unimplemented -- register()'s own gate is not the only enforcement point. resolve() independently, fail-closed, raises RelayError the moment it observes more than one active instance of an exclusive seat, regardless of how that state arose -- deleting register()'s check would not open the door to a working parallel-Masters model, it would let registration succeed while resolve() (the function every other effective reader depends on, per its own RULING-440 Amendment 1 docstring) then breaks for every caller trying to address either instance, which is a worse failure mode than the current block, not an improved one. What the model would actually need, named as a gap and not proposed: explicit scoped identity and addressing -- some way for a caller to say WHICH of several legitimate concurrent master instances it means, which SeatInstance.instance_id already carries as a field but which resolve()'s own multiple-active-instance guard currently treats as an error condition rather than a selector. No design attempted. EXCLUSIVE_SEATS not touched -- confirmed by git status/diff on the file, empty."
    gate: "n/a -- finding recorded, no code proposed or changed; git diff -- src/zero_employee/relay.py confirmed empty"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-48 — SeatKind and EXCLUSIVE_SEATS verified at the exact bytes; one correction, one consequential finding (supersedes SOW-47)

## 1. Claim 1 — confirmed exactly

`src/zero_employee/schemas/relay.py:10`:

```python
SeatKind = Literal["master", "sparring", "stream", "principal"]
```

Four members. No `"steward"`. Confirmed true, exact quote. Deeper than a
missing agent file: `SeatInstance.seat_type: SeatKind` (line 28) means a
Steward instance could not even *validate* against this schema today.

## 2. Claim 2 — confirmed, with a correction on the count

`relay.py:49`:

```python
EXCLUSIVE_SEATS: frozenset[SeatKind] = frozenset({"master", "sparring"})
```

Exact match. **Correction to the report's own count:** not two call sites
but **four uses across three functions**:

- `register()` (983): an advisory, explicitly-non-authoritative pre-lock
  wait loop (1045, its own comment says it "can be stale... not to be
  trusted itself"), and the real, authoritative, lock-protected, atomic
  check (1313) — this second one is what actually refuses registration.
- `resolve()` (2266), line 2351: `if seat_type in EXCLUSIVE_SEATS and
  len(active) > 1: raise RelayError(f"multiple active {seat_type}
  instances (fail closed): {ids}")` — exact match to the report.
- `should_spawn()` (2357), line 2374 — a fourth use the report did not
  cite: defers to `resolve()`'s own result rather than re-checking
  independently.

`"principal"` is confirmed, by two separate inline comments read directly
(near 1337 and 2362), **deliberately** excluded from `EXCLUSIVE_SEATS` —
its own exclusivity lives in RULING-440's canonical authority record, not
a per-instance-row scan here.

## 3. The consequential finding, recorded — not designed

**A parallel-Masters model is structurally blocked, not merely
unimplemented.** `register()`'s gate is not the only enforcement:
`resolve()` — the function every other effective reader depends on, per
its own docstring — independently, fail-closed, raises the moment it
observes more than one active instance of an exclusive seat, regardless of
how that state arose. **Deleting `register()`'s check would not enable a
working parallel-Masters model — it would let registration succeed while
`resolve()` then breaks for every caller trying to address either
instance. Worse, not better.**

What the model would need, named as a gap, **not proposed**: explicit
scoped identity and addressing — a way for a caller to say *which* of
several legitimate concurrent instances it means. `SeatInstance.instance_id`
already carries that value as a field; `resolve()`'s own multiple-active
guard currently treats more than one as an error condition, never as
something to select among.

**No design attempted. `EXCLUSIVE_SEATS` untouched** — `git diff --
src/zero_employee/relay.py` confirmed empty this round.

## Holds, unchanged

No agent file, profile, spec, org-chart entry, or type created or edited.
No seat constructed, launched, or registered. Daemon-transition thread
untouched — SOW-46 remains its complete record. Sparring launch rejection,
new seat authority, supervisor install, and VM custody remain held.
`profile-check` standing requirement unchanged. 31 consoles + `93826` +
`24803` + `dryrun-principal` untouched.

## Location and commit record

Verification only — two claims checked at the exact cited bytes, one count
corrected upward, one consequential finding recorded without design or
implementation. Nothing written to `relay.py` or `schemas/relay.py`. Local
commit, nothing pushed, per RULING-437.
