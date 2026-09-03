---
sow: zc0-kernel-seam
project: zeocore
n: 3
rev: 3
schema_rev: 17
created: '2026-09-02'
updated: '2026-09-02'
supersedes: zc0-kernel-seam-SOW-02-principal-state-machine-recorded.md
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Principal (zeocore) zcp1, msg_1a0afe96-d1b3-4d12-b62e-346feff7e66f: 'PRECONDITION TO MUTATION: The SOW chain must first become current and remotely durable.'"
done_when: "This revision is self-linted and pushed by explicit path. It is the PRECONDITION to the step-two lease; no step-two mutation may begin until it is remotely durable. It does NOT close ZC0: the overall lease is ACTIVE-HELD with only the bounded protocol step two released."
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /tmp/org-zcm5-sow
work_repo: zeocore
work_worktree: /private/tmp/zc0-kernel-seam
branch: main
last_host: rodbot
last_head_sow_repo: a2731d63daf2610a039a79e77ca9bda8783c8218
last_head_work_repo: 83cbb56b4da2962ed4cba0459d34e3b9d4e55697
ledger:
  - claim: step-one-accepted-at-an-exact-head-on-a-sparring-verdict-master-independently-confirmed
    state: FINDING
    commit: zeocore@83cbb56b4da2962ed4cba0459d34e3b9d4e55697
    check: "Sparring verdict msg_8970bcbe-60bf-44e2-afdb-4ac4e6bd46f1 PASSES step one at this head; Principal msg_1a0afe96 ACCEPTS it. Master re-verified independently at the same head with an instrument frozen BEFORE the head existed: DISCLOSURE-SAFE exit 0, where the same unchanged instrument reported DISCLOSURE-DEFECTIVE on 55140e1f. Gate run by Master: 3130 passed, 4 skipped, 1 xfailed, coverage 90.34 percent."
    gate: "make verify, full 8 stages, run by Master in the stream worktree at the graded head. NOT quoted from the stream."
  - claim: authresult-raw-token-leak-still-live-and-still-the-highest-severity-blocker
    state: FINDING
    commit: zeocore@83cbb56b4da2962ed4cba0459d34e3b9d4e55697
    check: "Re-triggered by Master at the accepted head in the project venv: a canary passed to AuthResult(success=True, token=CANARY) survives repr, str, model_dump AND model_dump_json -> [True, True, True, True]. It is the suite's single xfail."
    gate: "behavioural canary reproduction, not grep. Presence of a leak proven by observing it, not inferred."
  - claim: three-must-not-paths-remain-unprobed-because-absent-and-absence-is-not-passed
    state: FINDING
    commit: self
    check: "persistence-before-effect, concurrent duplicate dispatch, timeout-after-dispatch. Sparring states these are UNPROBED-BECAUSE-ABSENT; Principal msg_1a0afe96 states they 'remain explicitly unpassed until their implementation surfaces exist'. No check can exist because the mechanism does not. Recorded as unprobed, NOT as clean."
    gate: "none - the surfaces do not exist. Recording their absence IS the claim; calling them passed would be the defect."
---

# ZC0-KERNEL-SEAM SOW-03 — step one accepted, bounded protocol step two released

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `PROGRESS`

**Authored by MASTER zcm5 as the PRECONDITION TO MUTATION.** Principal
`msg_1a0afe96-d1b3-4d12-b62e-346feff7e66f` releases step two *and* bars any step-two
mutation until this revision is current and remotely durable. **This document is the
gate, not a report about the gate.**

## 0 — SOW-02 IS HISTORICAL GROUND AND IS NOT REWRITTEN

The ruling is explicit: *"PR #341's SOW-02 remains historical ground and must not be
rewritten to pretend it knew later events."*

SOW-02 was true when written. Its §7 named a next action that has since completed —
Sparring measured that race at **two minutes** (`c05126c8` committed 15:27:39Z, verdict
filed 15:29:28Z) and declined to block on it, because re-opening a filed revision to
chase a two-minute race violates the same append-only rule the chain exists to honour.
**This revision supersedes it in force, not in existence.**

## 1 — STEP ONE IS ACCEPTED AT AN EXACT HEAD

    accepted head   83cbb56b4da2962ed4cba0459d34e3b9d4e55697
    verdict         Sparring zcs2, msg_8970bcbe-60bf-44e2-afdb-4ac4e6bd46f1
    acceptance      Principal zcp1, msg_1a0afe96-d1b3-4d12-b62e-346feff7e66f

**All ten ruled reference-safety proofs triggered individually; no regression in the
earlier nine; every positive control held.** The positive controls are the load-bearing
half: a redaction that broke trusted `.handle` access, or a validator rejecting every
input, would pass every reject case and be worthless.

**Two independently frozen probes agree.** Sparring transcribed its expectations from
`msg_54b0e295`'s bytes at 14:41; Master's disclosure instrument was written before
`83cbb56b` existed and A/A-diagnosed as DEFECTIVE on the prior head. **Neither could have
been fitted to these bytes.** Sparring then refused to accept its own silence and
mutation-tested the redaction, finding `model_dump_json` still redacted after `__repr__`
was neutralised — proving redaction is not a single point of failure.

**This accepts the contracts unit. It does not close ZC0.**

## 2 — WHAT IS STILL BLOCKED, RECORDED SO NOTHING RETIRES BY ATTRITION

**`AuthResult` raw-token leak — HIGHEST-SEVERITY RELEASE BLOCKER, re-triggered by Master
at the accepted head:** the canary survives `repr`, `str`, `model_dump` **and**
`model_dump_json`. It is the suite's single `xfail`.

Per the ruling, it **does not** block defining pure protocols that are prerequisites to
safe custody. It **continues to block** real credentials, enrollment, live provider
execution, public release of this seam, and **any claim that credential management is
safe.**

**UNPROBED-BECAUSE-ABSENT — neither passed nor permanently blocked:**
persistence-before-effect, concurrent duplicate dispatch, timeout-after-dispatch, and
evidence-store provenance. **Nothing proves a reference was minted for the same
organization and execution, because the store that would mint it does not exist.**

**Recorded debt:** static typing does not enforce the Pydantic identity wrappers.
`ExecutionReceipt(execution_id="bare-string", ...)` passes `mypy --strict` clean while
pydantic rejects it at runtime. **This is why the ruling makes runtime behaviour tests
mandatory in step two** — strict static checking does not prove the wrappers are enforced.

## 3 — THE STEP-TWO LEASE, EXACTLY AS RELEASED

**AUTHORIZED — implementation-order step 2 only:** add the `SecretStore`,
`ConnectionStore` and `EffectAuthorizationVerifier` **protocols**, with **no permissive
default implementation**. Pure contract work.

**NOT AUTHORIZED, and a stream may not quietly adopt any of it:** Keychain or any other
custody adapter, SQLite, migrations, admission implementation, provider fake,
orchestration, legacy `AuthResult` mutation, **any new dependency**, credential
acquisition, provider execution.

**CONTRACT BOUNDS, verbatim from the ruling:**

1. `SecretStore` exposes put, short-lived broker-only resolution, rotate, delete, and
   health through `SecretRef`; no secret material appears in public results, `repr`,
   `str`, logs, ordinary dumps, receipts, or exceptions.
2. `ConnectionStore` persists and retrieves typed connection, connector-revision,
   execution, receipt, and evidence-reference records behind organization-scoped methods;
   **callers cannot supply or override trusted organization context through generic
   payload data.**
3. `EffectAuthorizationVerifier` validates exact organization, connection, connector
   revision, business operation, normalized request digest, expiry, and replay identity;
   **absence, mismatch, expiry, or replay refuses closed.**
4. Protocols have **no production fake, environment bypass, default-allow branch, adapter
   import, provider call, filesystem write, or database behavior.**
5. **Runtime behavior tests remain mandatory** because the recorded mypy gap means strict
   static checking does not prove Pydantic identity wrappers are enforced.

**EXIT:** one implementation commit, full project gate, **behavioural negative tests
observed RED before green**, remote containment, and fresh Sparring review of the exact
head. **Step three is NOT automatically released by step-two green.**

## 4 — METHOD BINDING ON THE STEP-TWO STREAM

**Enumerate the ruling's required set from the ruling's own bytes, then diff in BOTH
directions.** A conformance claim that tests one direction is not a conformance claim.

This is not advice. **Mutation testing cannot catch a missing requirement** — injection
proves a probe fires against a violation that is PRESENT, and the ZC0 defect was three
ABSENT edges. A hole cannot be injected. Two seats' injections and two seats' review
missed it; a third party reading the normative source caught it. Mechanised at
`tools/stream-instruments/conformance-both-directions.py`.

**A Master paraphrase is not the ruling.** SOW-02 and Rev 2 of the credential brief both
carried a `[P]`-tagged compression that dropped required edges. The step-two brief quotes
the ruling verbatim and instructs the stream to read `msg_1a0afe96` from the issue itself.

## 5 — DELIVERY CONDITIONS OF THIS DOCUMENT

Stated in the artifact-durability rule's own vocabulary rather than claimed loosely. At
filing: **`REMOTE_PRESERVED`** on branch `master/zcm5/zc0-sow-02` and
**`INTEGRATION_PENDING`** on PR #341. It is **not** `TARGET_INTEGRATED` and **not**
`FLEET_VISIBLE` until merged to `org/main` — **a seat resuming from the canonical corpus
does not see this file until then**, and on `origin/main` this stream's directory still
shows only the SOW-01 charter.

**The precondition the ruling names is `REMOTE_PRESERVED`, which a push satisfies.**
Integration remains blocked on the different-subject approval guard, which is working
correctly and which Master will not weaken, force, or ask the Operator to bypass.

**REQUIRED NEXT ACTION (owner: Master):** lease step two once this revision is pushed.
**REQUIRED NEXT ACTION (owner: Sparring zcs2):** fresh review of PR #344 at exact head
`00dc9ce9`, and of PR #341 carrying this revision.
**OPERATOR ACTION:** none. No credentials while §2's blocker stands.
