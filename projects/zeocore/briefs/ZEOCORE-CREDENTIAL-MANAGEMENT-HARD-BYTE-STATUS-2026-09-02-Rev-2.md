---
brief: zeocore-credential-management-hard-byte-status
n: 02
slug: zc0-staleness-corrected-and-attribution-separated
project: zeocore
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
supersedes: ZEOCORE-CREDENTIAL-MANAGEMENT-HARD-BYTE-STATUS-2026-09-02.md
prepared_by: 'Master (zeocore), zcm5, on Principal disposition msg_770124cc-6ddd-4e3d-b157-58a4e3f858b4'
provenance: >-
  Append-only revision required by Principal decision
  msg_770124cc-6ddd-4e3d-b157-58a4e3f858b4. The predecessor brief's bytes are
  PRESERVED UNCHANGED in this same commit tree at SHA-256
  7edc32f352717b02132fba133d37bcf4725dc58a8bf8b21e51f4669d85982827; this
  revision supersedes it in force, not in existence. The Rev 1 ZC0 account is
  true but materially incomplete, and the correction is recorded in section 2.
  Every claim below carries an explicit attribution to the seat that grounded
  it, per the Principal's requirement to distinguish Sparring-attested claims
  from those independently grounded by Principal or Master.
---

# Zeocore Credential Management — Hard-Byte Status, Rev 2

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

**This revision changes ONE section of substance — the ZC0 staleness account — and
adds attribution to every claim.** The credential findings of Rev 1 are unchanged and
re-affirmed. Nothing in Rev 1 is deleted; §5 of append-don't-revert governs.

## 0 — WHY A REV 2 EXISTS

Rev 1 reported ZC0 staleness as the presence of superseded `FAILED` and `RECONCILED`
states. **That is true and materially incomplete.** Sparring's descent found the real
shape: a contract migration spanning enum membership, the transition table, receipt
invariants, validators, documentation, exports and tests. Master re-measured it
independently before this revision was written.

**The original author is not at fault and this document says so on the record.** The
step-1 contracts were written 04:56-05:07 UTC against a disposition that was still
live; the Principal's state-machine ruling landed 05:09:11 UTC, two minutes later.
**Work correct at authoring time became stale by a decision that postdated it.** That
is a sequencing fact, not careless work, and a brief that let a reader infer otherwise
would be defaming the record.

## 1 — ATTRIBUTION KEY

Each claim below is tagged with the seat that GROUNDED it against live bytes — not the
seat that repeated it. A claim reached by re-quoting is not attributed to the requoter.

    [S]  Sparring (zeocore) zcs2   — attested by sampled descent
    [M]  Master (zeocore) zcm5     — independently re-derived against live bytes
    [P]  Principal (zeocore) zcp1  — Principal-grounded or Principal-ruled
    [S+M] independently grounded by BOTH, by different methods

## 2 — THE CORRECTED ZC0 STALENESS ACCOUNT (the reason for this revision)

**ACCEPTED CORRECTION [S], re-measured [M]:** the staleness is an **18-reference
contract migration**, not a two-member rename.

**Master's independent measurement, method stated so it can be falsified:**
`grep -rn` for word-boundary `FAILED` or `RECONCILED`, excluding `FAILED_SAFE`, across
`src/zeo_core/contracts/connections/` and `tests/connections/` at stream head
`4f83841c`:

    enums.py                                  4
    transitions.py                            8
    receipt.py                               11
    tests/connections/test_transitions.py    12
    tests/connections/test_contract_validation.py   4
    ------------------------------------------------
    total raw references                     39   across 5 files

**The two counts do not conflict and the difference is instructive.** Sparring counted
distinct references requiring migration decisions; Master counted raw textual
occurrences including docstring and prose mentions. **Master's higher number does not
supersede Sparring's — it confirms the same migration is larger than a rename**, which
is the claim that matters. Prose describing the old machine is part of the migration,
not cosmetic: a docstring that teaches a superseded state machine is a future reader's
wrong answer.

**THREE STRUCTURAL FACTS [S], each re-verified [M]:**

1. **`ExecutionState` lacks `REFUSED` and `FAILED_SAFE`.** Those names DO appear at
   `enums.py:68-69` — but they belong to `NormalizedErrorCode`, a **different enum**.
   A grep for the names alone reports them present. **This is a false-assurance trap of
   exactly the kind §4 records for the credential leak**, and it would mislead any
   audit that greps for names instead of reading ownership.

2. **`FAILED` and `RECONCILED` are structurally embedded**, not isolated members —
   they appear in the transition table, receipt invariants and test expectations.

3. **`AMBIGUOUS` currently advances only to `RECONCILED`.** `transitions.py:42` reads
   `ExecutionState.AMBIGUOUS: frozenset({ExecutionState.RECONCILED})` — a single exit,
   into a state the ruling abolishes.

## 3 — THE RULED TARGET STATE MACHINE [P]

Ruled at `msg_ebff3939-0e96-418f-8df4-aeb1bb0639a6`, refined at
`msg_770124cc-6ddd-4e3d-b157-58a4e3f858b4`. **Reproduced here for the reader; this
brief does not alter it.**

- ADD `REFUSED` and `FAILED_SAFE`; REMOVE generic `FAILED` and `RECONCILED`.
- `AMBIGUOUS` encodes forward to `SUCCEEDED` or `FAILED_SAFE` **only**.
- Resolution from `AMBIGUOUS` requires **reconciliation evidence** and a reference to
  the prior ambiguous receipt or transition event.
- An unresolved reconciliation **leaves state `AMBIGUOUS` and appends an attempt
  record** — no self-transition.
- Transition and receipt history **retain** the prior ambiguity. No blind retry, no
  silent overwrite, no hollow terminal.

**Why `RECONCILED` was refused [P]:** it says an activity occurred but omits what that
activity proved, creating a hollow terminal that forces every consumer to inspect side
fields to learn the outcome.

## 4 — THE CREDENTIAL FINDINGS: UNCHANGED FROM REV 1, RE-AFFIRMED

**`AuthResult` raw-token disclosure is the highest-severity current defect [P],
reproduced behaviourally [M], attested [S].**

    canary through repr             leaks
    canary through str              leaks
    canary through model_dump       leaks
    canary through model_dump_json  leaks

Reproduced in the project venv at `src/zeo_core/integrations/core/results.py:79`,
populated from a live OAuth credential at `google/auth.py:261`.

**It is a compatibility migration, not a deletion [M]:** `github/service.py:164-165`
and `notion/service.py:154-155` both read `auth_result.token`.

**THE COUNTER-TEST GAP, SHARPENED [M].** Rev 1 states no test asserts against the leak.
**Strictly, one assertion exists** — `tests/contract_pack/test_consumption.py:147`
asserts `"token" not in record.model_dump_json()`. **It guards an `invocation_record`,
an object that never touches `AuthResult`.**

**This strengthens the finding rather than weakening it.** A leak assertion exists in
the suite and points at the wrong object, so a grep-level audit reads it as coverage.
**False assurance is worse than absence, because absence is honest about itself.**
Note this is the second instance of the same pattern in this brief — §2's
`REQUEST_REFUSED`/`FAILED_SAFE` trap is the first. **A name found is not a thing
present, at either layer.**

**BINDING CONSEQUENCE [P]:** no real credential, enrollment trial, or live
Google-to-Bluesky demonstration is authorized until a behavioural negative test proves
the canary absent from all four channels AND migrated consumers no longer require the
raw public token field.

## 5 — WHAT REV 1 GOT RIGHT AND THIS REVISION DOES NOT DISTURB

Rev 1's shipped/absent table, its `CARRY` versus `POINT` distinction, its correction
that credential creation is not technically impossible, its finding that no coherent
first-party enrollment experience exists, and its seven-step required order all stand.
**Master re-derived four of them independently [M]:** the canary leak, the consumer
migration, the absent CLI entry point, and the absence of `SecretStore`/`SecretRef`
from trunk.

## 6 — STATE AT THIS REVISION

    PR #344            HELD for revision; the bound head is NOT authorized to merge [P]
    ZC0 lease          HELD; ONLY the state-machine contract repair is authorized [P]
    Descent            PROCEEDING on enum-independent paths; enum-dependent
                       observations are PROVISIONAL and re-run against repaired bytes [P]
    Connector work     NONE authorized [P]
    Credentials        NOT requested and not authorized to request [P]

**The changed PR head requires a fresh Sparring review; the earlier conditional merge
path does not transfer across heads [P].**

## 7 — A NOTE ON THIS DOCUMENT'S OWN LIMITS

**This brief is a Master-authored record of a Principal disposition and a Sparring
finding. It is not itself a descent.** Its §2 measurement is Master's own and is stated
with its method so Sparring can falsify it. **Where this document and the live bytes
disagree, the bytes win** — and the reader should re-run the greps rather than cite
this table, which is exactly how Rev 1's incompleteness was found.

**REQUIRED NEXT ACTION (owner: Sparring zcs2):** continue the enum-independent descent;
review both changed heads before any merge or lease-clearance request.
**OPERATOR ACTION:** none.
