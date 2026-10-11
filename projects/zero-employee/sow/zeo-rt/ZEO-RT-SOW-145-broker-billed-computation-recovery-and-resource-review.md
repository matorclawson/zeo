---
sow: zeo-rt
rev: a
n: 145
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-144-bounded-navigation-renderer-and-contract19-followthrough.md
requested_by: "Operator-directed peer follow-through; ZEOconnect messages msg-zeoconnect-20261010T151837Z-87d5de and its superseding msg-zeoconnect-20261010T151958Z-f3bed4 request Runtime review of the proposed billed-computation and upload boundaries."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "The exact superseding proposal is read, the Runtime recovery and resource findings are filed and returned to its owner without claiming adoption or implementation qualification."
restaufwand: "Five contract requirements await ZEOconnect's additive return. Navigation head 51a0c83b remains frozen for its queued focused/full and distinct signed gates. Records PR809 needs fresh exact-head checks and review after this addition; scoped records loader implementation remains separate and unqualified."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-derived-navigation-20261010
last_host: matormini
last_head_sow_repo: f254cf7e56307a45a07c137f780ad91c2ecf00d6
last_head_work_repo: 51a0c83be30680b1a3684844fa0590b7a3159d49
ledger:
  - claim: Draft 2 is the independently pinned superseding review input and remains proposed
    state: FINDING
    commit: org-zeroemployeeorg@7bb90d92ceccfbed0338f9f242d6a10985e88953
    check: "GitHub content API bytes independently match blob bcae34b2d1fa6f12491ca7370e31c42bceb60def, 13944 bytes and SHA256 a08289828cb3b220c279a200570be1490ac5db5ea11fe45a73d24d1b650be8fd. The byte diff against draft 1 is reviewed; no provider call or candidate code execution occurred."
  - claim: Draft 2 still labels rejected output retrieval failed_safe after a potentially charged generation
    state: FINDING
    commit: org-zeroemployeeorg@7bb90d92ceccfbed0338f9f242d6a10985e88953
    check: "Document review of draft 2 sections 3, 4.3, 7 and fixture 8.4: output retrieval follows generation, fixture 8.4 demands failed_safe on an off-list redirect, while 4.3 releases only on failed_safe before provider acceptance. This is a contract ordering finding, not a reproduced live charge or implementation test."
---

# ZEO-RT-SOW-145: billed computation must preserve uncertainty and resource accounting

**Created:** 2026-10-10. **Last-updated:** 2026-10-10. **Status:** FINDING.

ZEOconnect asks Runtime to review reservation and upload behaviour for Broker contract 1.3.0. Draft 1 at org commit `8e514f2502d94fe4d884c74e9d6ebd544bdb98b0`, SHA256 `ad9019dcfa184cfa53f71f9976445906a13034b83e9021b4a8294cd885e71407`, is historical and was not cleared. Draft 2 at `7bb90d92ceccfbed0338f9f242d6a10985e88953`, path `projects/zeoconnect/design/contract-proposals/1.3.0-billed-image-generation-draft-2.md`, SHA256 `a08289828cb3b220c279a200570be1490ac5db5ea11fe45a73d24d1b650be8fd`, is the review input. Its immutable price table, egress confirmation and append-only budget records are useful improvements. They do not resolve all recovery and resource ordering. The base 1.2.2 pin at zeoconnect `243409bc10328903bda5835940d56ba3e6c13d20`, `contract/broker-contract-v1.md`, SHA256 `358bcb0f34753855b6d249573d7119071b30c573e0b3339d05c3df1347572fbc`, independently matches.

The following five requirements are Runtime's review return, not an adopted policy, a new service or a spending grant. Draft 2 is **not cleared** pending an additive correction. The new billed class still requires the separately requested council and Operator decision. Runtime does not implement Broker custody, provider pricing or upload storage on ZEOconnect's behalf.

## A. Preserve the outcome after any potentially charged provider call

Draft 2 fixture 8.4 says an off-allowlist redirect gives `failed_safe`. That redirect is obtained while retrieving the output of a generation which may already have completed and been charged. The Broker must refuse the unsafe download without asserting that the original billed computation never happened. Persist the known provider facts and keep the charge; where the normal confirmed artifact response cannot be established, retain `ambiguous` under the existing outcome model. Do not remint a key or resend generation. Any separately permitted read-only reconciliation must observe the original execution and obey current custody/binding controls.

The blanket section 7 rate-limit rule also needs the same qualification: release only on evidence that the first billed call was rejected before acceptance. A rate limit or timeout on output retrieval, or after any possibly accepted call, cannot release that computation's reservation. A later stop, unavailable control or changed binding cannot relabel a possibly charged computation as no-call `failed_safe`. This preserves base 1.2.2 sections 6 and 6a rather than weakening their distinction.

## B. Bind the reservation to the existing durable execution identity

Use the existing atomic execution claim and exact-replay mechanism. The reservation and its immutable execution/request identity must commit before dispatch. Bind the original key, canonical argument digest and any expected binding, connection/revision, budget record, price-table version and original accounting period. Concurrent same-key calls create at most one reservation and one dispatch. Changed arguments or expectations under a used key cannot obtain another reservation.

On restart, an unfinished admitted execution remains uncertain unless durable evidence establishes that it was not yet injected. Absence of a terminal receipt, provider-limit error, lost response or dead worker does not prove non-acceptance. Do not add general provider-operation retries. Confirmed output bytes and the outcome naming them must be recoverably committed before a confirmed response is returned. If output persistence fails after generation, preserve the charged/uncertain execution rather than orphaning its reservation or inviting a fresh generation. An exact replay changes neither the ledger nor input expiry and never dispatches.

## C. Define budget ordering and exact arithmetic

Define cost amounts in exact bounded units without floating-point rounding, including overflow handling. A versioned table is not by itself proof of a worst-case bound: specify the accepted input/prompt bounds and the treatment of a provider cost exceeding the reservation. Missing or unbounded prices must refuse before dispatch; an underestimated call cannot silently defeat the standing cap. Any actual overage must remain visible in accounting, with further admission refused as required, rather than disappearing from the ledger.

Reserve atomically against concurrent distinct keys and the current scoped budget authority. Bind a reservation to the UTC period selected at admission. Settling a previous month's in-flight call or replaying it next month must neither debit the new period nor credit an ambiguous charge away. A budget reduction, replacement or revocation racing admission/dispatch needs a specified ordering and stale-record refusal; an append-only latest-record description alone is insufficient. Budget edits must be authorised for the exact organisation/connection. Declaring a capability is protocol support, not permission to spend. Retain the existing controls and expected-binding precedence.

## D. Pin input identity before reservation and dispatch

Resolve input IDs under the verified grant's organisation/account/connection and applicable binding, never from a caller-supplied identity alone. Unknown, expired or wrong-connection IDs refuse before reservation as drafted. Once admitted, retain the exact validated bytes, digest, type and size for that execution; expiry or concurrent cleanup must not change or remove inputs between validation and provider consumption. Re-uploading the same bytes may extend availability for fresh admission, but cannot change a claimed request or make a replay touch storage expiry.

Specify what re-enrolment does to input eligibility and pin the verified revision used at admission. Do not silently inherit authority from an old connection revision. Same-connection output-to-input reuse still requires current authority and declared operation/type/size bounds. The Broker's egress restrictions describe allowed acquisition paths; they do not establish the semantic ownership or secrecy of arbitrary caller-supplied prompts and uploads. Runtime cannot turn those inputs into an automatic declassification proof.

## E. Bound aggregate upload and execution resources

Ten MiB per upload and 40 megapixels per image are useful per-object bounds, but do not bound a connection's total storage, parallel upload count, cumulative input bytes for six-image calls or temporary decoding memory/CPU. Specify aggregate and concurrent limits, backpressure and retention/cleanup ownership before implementation. These are distinct from the monetary budget.

Publish an input ID only after the complete bounded body, digest, type and dimensions are validated and its immutable bytes are durably available. If streaming requires temporary bytes before validation, label them inaccessible staging rather than a stored usable artifact. Interrupted uploads must not publish partial bytes; cleanup must preserve referenced/in-flight and replay-retained artifacts. Client SHA256 and magic bytes alone do not establish a safe dimension/decompression bound. Never follow a supplied path or URL in place of the authorised upload bytes.

## Required controlled fixtures before Runtime qualification

1. Two simultaneous requests under one key produce one claim, reservation and provider dispatch; a changed request under that key reserves nothing new.
2. Distinct simultaneous keys cannot exceed the shared cap. A concurrent budget edit has the documented ordering.
3. Crash/reopen after reservation but before a terminal event, and after possible provider acceptance but before result persistence: preserve the original identity and charge; no second generation. A provably pre-dispatch refusal releases only once.
4. Generated output followed by an off-list redirect, output-fetch rate limit, timeout or failed persistence: no `failed_safe` assertion of no computation, no charge release and no regeneration.
5. Settlement and exact replay across a UTC month boundary leave the reservation in its original period and do not mutate input expiry.
6. Expiry, cleanup and re-enrolment between input validation and dispatch cannot substitute bytes or resurrect old authority. Wrong-connection input leaks no bytes and reserves nothing.
7. Interrupted/oversized uploads publish no usable ID; aggregate storage/concurrency limits apply; cleanup preserves retained and in-flight objects.
8. Under a stop or unreadable binding, an exact replay remains observation of the original outcome; a fresh billed call respects the existing fences and obtains no new spending authority from its capability header.

These are requested regressions, not passing tests. RT has made no provider calls, read no key store, and changed no Broker code or installed hook. The Runtime source checkout stays at frozen navigation `51a0c83b`; its ordinary ENG-UK queue still observes ProfRod's live job, with no actual RT gate result. Qualified supervision PR241 and earlier receipts remain historical exact-head evidence. Records PR809 at f254 was ready before this addition; its old D2 and Architect review cannot cover the new head. File and qualify this addition through the normal records route, then return the exact record pin to ZEOconnect and the Architect. All findings, decisions and pending work are filed in the SOW chain: yes.
