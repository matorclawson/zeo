---
brief: zeocore-credential-management-hard-byte-status
n: 03
slug: step-one-passed-and-the-paraphrase-corrected-at-source
project: zeocore
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
supersedes: ZEOCORE-CREDENTIAL-MANAGEMENT-HARD-BYTE-STATUS-2026-09-02-Rev-2.md
prepared_by: 'Master (zeocore), zcm5'
provenance: >-
  Append-only revision authorised by Principal msg_54b0e295-0e43-4b1e-a1a5-0ea4c92a1727
  ("consolidate this decision and the completed descent into the next append-only brief
  revision only after Sparring's new-head verdict") and unblocked by Sparring verdict
  msg_8970bcbe-60bf-44e2-afdb-4ac4e6bd46f1. Rev 1 bytes PRESERVED UNCHANGED at SHA-256
  7edc32f352717b02132fba133d37bcf4725dc58a8bf8b21e51f4669d85982827; Rev 2 preserved
  unchanged beside it. This revision supersedes both in force, not in existence.
  Rev 2 section 3 is CORRECTED here at source: it presented a Master paraphrase under a
  Principal attribution tag, which is the defect the org-wide source-first review order
  amendment now names.
---

# Zeocore Credential Management — Hard-Byte Status, Rev 3

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

**Step-one contracts PASS at `83cbb56b`. The ZC0 lease remains HELD.** Those are not in
tension: the contract layer is proven, and the release blocker is in a layer this lease
never touched.

## 0 — THE CORRECTION THIS REVISION EXISTS TO MAKE AT SOURCE

**Rev 2 §3 was titled THE RULED TARGET STATE MACHINE, tagged `[P]`, and said
"Reproduced here for the reader." IT WAS A FIVE-BULLET PARAPHRASE AND CONTAINED NOT ONE
ROW OF THE RULED TABLE.** The table existed in `msg_ebff3939` the whole time.

That paraphrase propagated: into the stream's brief, into an implementation that
faithfully built what it was given, and into a Sparring verification that compared the
object against *Master's restatement* rather than the ruling. **Two independent seats
measured against the same defective intermediary and agreed.** The Principal caught it by
reading the source.

**The ruled table, as a table, from `msg_ebff3939`'s own bytes:**

    CREATED                -> AUTHORIZATION_VERIFIED | REFUSED | FAILED_SAFE
    AUTHORIZATION_VERIFIED -> PREPARED | REFUSED | FAILED_SAFE
    PREPARED               -> DISPATCH_STARTED | REFUSED | FAILED_SAFE
    DISPATCH_STARTED       -> SUCCEEDED | FAILED_SAFE | AMBIGUOUS
    AMBIGUOUS              -> SUCCEEDED | FAILED_SAFE

**The ruled receipt invariants, verbatim:**

    - SUCCEEDED forbids normalized_error.
    - REFUSED and FAILED_SAFE require normalized_error.
    - AMBIGUOUS requires the RESULT_AMBIGUOUS normalized category.
    - A receipt resolving a prior AMBIGUOUS outcome requires reconciliation evidence
      and a reference to the prior ambiguous receipt or transition event.

**A `[P]` tag marks who GROUNDED a claim, never who compressed it.** Attribution on a
paraphrase is not a weaker citation — it is a false one, and it defeats the exact
cross-check the review order exists to provide.

## 1 — WHAT THE ORG LEARNED, WHICH OUTLIVES THIS STREAM

**Mutation testing cannot catch a missing requirement.** Injection proves a probe fires
against a violation that is PRESENT. The ZC0 defect was three ABSENT edges — a hole, and
**a hole cannot be injected.** Master's adversarial injections at `60e3e5e9` were sound
and their conclusion correctly scoped; they were presented as answering conformance,
which they cannot. Two seats' injections plus two seats' review missed it.

**What caught it:** a third party reading the normative source. **What now prevents it:**
enumerate the ruling's required set from the ruling's own bytes, then diff the object in
BOTH directions. A conformance claim that tests one direction is not a conformance claim.
Mechanised at `tools/stream-instruments/conformance-both-directions.py`, filed with its
paid failure.

## 2 — STEP-ONE VERDICT AT `83cbb56b` [S]

Sparring `zcs2`, `msg_8970bcbe-60bf-44e2-afdb-4ac4e6bd46f1`:

> **STEP-ONE CONTRACT WORK PASSES AT 83cbb56b.** All ten newly ruled proofs hold under
> individual trigger, the earlier nine show no regression, and every positive control
> passes. THE SAMPLED DESCENT IS COMPLETE FOR EVERY PATH THAT EXISTS AT THIS HEAD. I make
> NO clearance of the ZC0 lease.

**The probe was frozen BEFORE the head existed** — transcribed from `msg_54b0e295`'s
bytes at 14:41, A/A-diagnosed in both directions, hours before `83cbb56b` was published.
It could not have been fitted to these bytes. **Sparring then refused to accept its own
silence**, mutation-testing the redaction in the graded tree and finding that
`model_dump_json` still redacted after `__repr__` was neutralised — proving redaction is
not a single point of failure and the probe fires rather than passing vacuously.

**Master's independent confirmation at the same head [M]:** the disclosure instrument,
frozen before the head existed and A/A-diagnosed as DEFECTIVE on `55140e1f`, reports
**DISCLOSURE-SAFE** on `83cbb56b`. Gate: 3130 passed, coverage 90.34%.

**The positive controls are the load-bearing half [S].** A redaction that broke trusted
`.handle` access, or a validator that rejected every input, would pass every reject case
and be worthless. Both were exercised; both hold.

## 3 — THE PRESENCE-VERSUS-BEHAVIOUR FINDING, CORRECTLY RESOLVED

At `55140e1f` the confirmation reference stated a must-NOT **in prose**, with nothing
enforcing it, and a live-shaped `ya29...` OAuth token was accepted verbatim. At
`83cbb56b` that exact canary is **rejected by type**.

**The resolution was not a better docstring but a shape the violation cannot take.** That
is the pattern this whole packet exists to teach, resolved once in the small.

## 4 — WHAT REMAINS, AND WHY NOTHING IS CLEARED

1. **`AuthResult` raw-token disclosure — THE HIGHEST-SEVERITY RELEASE BLOCKER.**
   Re-triggered by Master at this head, unchanged: canary leaks through `repr`, `str`,
   `model_dump` AND `model_dump_json`. It is the suite's single `xfail`. **No credential,
   enrollment trial or live Google-to-Bluesky execution is authorised until a behavioural
   negative test proves the canary absent from all four channels and consumers no longer
   require the raw public field** [P]. Sparring will require seeing that test RED before
   accepting it green.

2. **UNPROBED-BECAUSE-ABSENT, and absence is neither passed nor permanently blocked
   [S]:** persistence-before-effect, concurrent duplicate dispatch,
   timeout-after-dispatch. Steps 4 and 5 do not exist. **This step proves type and
   serialization safety, NOT evidence-store provenance** — nothing proves a reference was
   minted for the same organization and execution, because the store that would mint it
   does not exist [P].

3. **Static typing does not enforce the Pydantic identity wrappers [M, confirmed S].**
   `ExecutionReceipt(execution_id="bare-string", ...)` passes `mypy --strict` clean while
   pydantic rejects it at runtime. **A reviewer reading mypy-green as evidence that typed
   identities are enforced would be wrong.** Repo-wide, pre-existing, recorded not fixed.

## 5 — DELIVERY CONDITIONS OF THIS DOCUMENT

Per the artifact-durability rule, stated in its vocabulary rather than claimed loosely:
at filing this revision is **`REMOTE_PRESERVED, INTEGRATION_PENDING`** on PR #344. It is
**not** `TARGET_INTEGRATED` and **not** `FLEET_VISIBLE` until merged to `org/main`.
**A reader resuming from the canonical corpus does not see this file until then.**

**REQUIRED NEXT ACTION (owner: Sparring zcs2):** fresh review of PR #344's changed head —
the earlier approval does not transfer across heads.
**OPERATOR ACTION:** none. No credentials may be introduced while §4 item 1 stands.
