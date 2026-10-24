**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** DESIGN — Council R1/R2 review requested, implementation NOT_AUTHORIZED by this packet alone.

# Placement R1/R2 design PR packet

sow: DESIGN-runtime-actor-and-job-placement-consolidated-v2-2026-10-24, section7 deliverable1.
Author: Runtime Root native `01a0ffc3-1300-7a00-b419-3ce1c331b012`, primary `/root`, no parent or delegated writers. Council-requested revision, 24 October 2026: fixes HOLD, real interruption, N1, storage incarnation fencing and loopback authority; prior submitted bytes remain in Git/evidence. This supersedes contradictory earlier proposed wording, without claiming approval or implementation.


This packet accompanies Root's four Section3 answers, SHA256 `e42bf43b87c69d52ad3776b9adaf76da7b04a53f8e1945416c25bd2bf9b59da3`, and `PLACEMENT-R2-ATTEMPT-RECEIPT-V1.PROPOSED.schema.json`. It specifies proposed transaction and receipt details for review, not deployed endpoints or a qualified worker. Governing C1–C6 and the committed-zeocore candidate decision are accepted decisions; the concrete details here await independent agreement. No application source is changed.

## R1: one authoritative serialization point

Protected job state has stable organization/job identity, immutable submission digest, current generation, controller incarnation, active attempt, token hash, lease state, accepted-terminal reference, and an append-only revision. Attempt history stores authorization/revocation and original executor correlation, immutable execution receipt references and uncertainty/cleanup facts. Plain bearer tokens never enter reporting records or ordinary job inputs.

Selected R1 primitive for Council approval BEFORE implementation: a single authoritative framed append-only transaction log on a local POSIX Hetzner filesystem, serialized across processes by an exclusive OS `flock` on one protected stable lock inode. Never unlink/replace that inode or use an unreviewed network filesystem. Under the same lock the writer reads the durable current leadership epoch and expected job revision, checks all authority, then appends one complete transaction containing every affected state transition and synchronizes the log; new directory entries require directory synchronization before success. Cached epoch checks outside the lock are insufficient. Torn/uncertain records, unavailable locking, failed synchronization or unverifiable recovery HOLD; no guessed truncation or rollback to a convenient old backup. The actual filesystem/locking/crash-recovery implementation and full controls need R1 review before code; this is a proposed primitive, not an existing installed journal or a new database dependency.

| Transition | Atomic preconditions | Durable writes and response |
|---|---|---|
| Submit | Authenticated caller and recorded authorization reference; registered non-release class revision AND recipe; exact registered argv; scoped key unused | Bind authorization ref, immutable submission and recipe/class policy to new job only after durability; release classes cannot be registered or submitted through this contract |
| Duplicate Submit | Same caller/project/key, exact original submission digest | Return same job; mismatched digest is conflict |
| Authorize | Under store lock compare durable leadership epoch and current controller identity; no accepted terminal; complete placement; exact reviewed recipe/class argv and deadline | Allocate monotonic generation/attempt/token; persist authorization and dispatch intent before executor effect |
| Record dispatch | Exact attempt and original dispatch correlation | Store actual Pomar identity or UNKNOWN; never replay uncertain Start with a fresh identity |
| Revoke and retry | Retryable class, no accepted terminal, exact expected revision/generation/attempt | Revoke old commit grant and durably advance generation; allocate new attempt only with a new complete admission; old uncertain resource charges remain |
| Offer | Authenticated supervisor and immutable receipt/blob identity | Store candidate observation only; no acceptance/reservation release |
| Commit | Under store lock compare durable leadership epoch and controller identity; current attempt/generation/grant; unexpired or durably revalidated authority; complete verified candidate/blobs; terminal EMPTY | In ONE transaction write accepted-terminal reference and terminal job event; return durable acceptance |
| Repeated Commit | Exact previously accepted receipt identity | Return existing acceptance read-only; no new terminal event |
| Conflicting/stale Commit | Different accepted receipt, revoked generation, invalid authority, incomplete or substituted payload | Reject with reason and current non-secret state; preserve rejection evidence |
| Enter HOLD | Current durable job and decision reason; no terminal | Record HOLD reason/authority revision; do NOT revoke the current commit grant implicitly; a late authentic current result may still commit |
| Resolve HOLD | Authenticated resolution owner under current policy, exact job/revision and immutable substantive decision reference | Accept a still-current valid late result; reconcile owned evidence; explicitly abandon/revoke; or authorize a retry only if independently permitted by the exact reviewed class AND recipe/current decision. No reset/refund or retry from timeout alone |
| Cleanup acknowledgement | Exact authenticated owned stop/cleanup evidence | Change only appropriate resource-custody state; acceptance does not imply cleanup and cleanup does not imply accepted result |

Revocation versus commit has two permissible serialized outcomes: commit first makes later retry ineligible; revoke first makes old commit stale. Neither transaction can independently succeed against the same stale row revision. A new attempt cannot be authorized for a terminal job. No action digest acts as the terminal-result key.

Closed authority states: `SUBMITTED`, `AUTHORIZED`, `DISPATCHED`, `UNKNOWN`, `HOLD`, `EXECUTED_UPLOAD_PENDING`, `DURABLY_ACCEPTED`. `DEFERRED_STORE_UNAVAILABLE` is an API disposition without a durable accepted job, not a fabricated stored submission. Closed rejection codes: `superseded_generation`, `expired`, `terminal_exists`, `stale_incarnation`, `invalid_authority`, `payload_mismatch`, `incomplete_evidence`, `authorization_mismatch`, `store_unavailable`, `hold_resolution_required`. Exact enums also occur in the companion acceptance schema definitions. Stable stale-evidence reasons are required, not free text inferred from stderr.

Admission authorization references remain in the job record AND execution receipt. `retryable` belongs to the reviewed immutable class revision PLUS recipe, never a caller boolean. Supplied argv must equal that registered recipe's argv, otherwise HOLD/refuse before effects. No release class is registrable through SubmitJob in this contract. Actor turns and shell commands are never cacheable; this acceptance scenario never reads a result cache.

Lease expiry uses the authoritative controller's registered monotonic clock domain/boot and verified bridge. After reboot or an unverified bridge authority is unavailable until durable revalidation. Worker UTC, receipt expiry, process absence and a HOLD state cannot transfer commit authority: only an explicit durable revoke at the serialized store boundary does so. A new leadership epoch fences old controller authorize AND commit even if its process resumes with an apparently current attempt token.

## R1 restart and failure matrix

| Failure point | Required recovery |
|---|---|
| Before durable Submit | Request key can be retried; no job accepted |
| Submit durable, reply lost | Same-key lookup returns original job |
| Attempt durable, before Start | Reconcile durable dispatch intent through the executor's maintained correlation contract; no blind new Start |
| Start may have occurred, reply lost | UNKNOWN plus original identity reconciliation; missing lookup seam blocks automatic replay |
| Blob upload interrupted | Incomplete blobs cannot back acceptance; bounded spool/pending upload remains explicit |
| Blobs durable, terminal transaction absent | Candidate only; current-authority commit may be offered again |
| Terminal transaction torn/uncertain | Validate authoritative durable log; HOLD if its outcome cannot be recovered; do not report accepted or retry blindly |
| Terminal durable, reply lost | Read accepted reference, idempotent response, no second terminal |
| Restart with earlier-incarnation grant | Suspend commit, recover/fence new incarnation, explicitly reconcile current durable attempt before any renewed authority |
| Old worker reconnects after retry | Authentic stale result rejected; process cleanup remains an owned action |
| Store unavailable | Defer new submissions/admission/retry; original admitted work may finish locally within original limits; upload pending is not acceptance |
| Old backup restored | HOLD unless accepted-result and fence history can be recovered without regression; never reactivate remembered tokens |

If restart revalidates a still-current original execution, keep its original attempt receipt byte-for-byte. A separate durable revalidation event links that receipt's original grant/generation to a new current-incarnation commit grant and new generation. `CommitResult` presents that event plus the current protected grant. Only this exact permitted lineage can bridge the receipt/current-grant difference; arbitrary old receipts cannot. No revalidation rewrites execution times, restarts a process, resets consumed budget or changes outputs.

## R2: signed execution observation and separate acceptance

The companion closed JSON Schema specifies the proposed **execution observation**, not an accepted-result assertion. The owning implementation must reject duplicate JSON keys, invalid Unicode, unknown properties/schema versions, unbounded lengths and out-of-range counters before interpretation. No runtime schema download is allowed. Schema validation alone does not authenticate an observation or prove its fields true.

Canonical encoding proposal: RFC8785 JSON, with integer-only numeric fields restricted to exact safe integers; no floating-point resources/times. Counter or clock exhaustion refuses rather than wraps. The R6 clock profile must demonstrate its chosen tick scale fits the schema throughout the supported uptime; if it cannot, amend the schema before interface freeze. This packet does not infer that raw nanosecond uptime always fits. Exact schema bytes are hashed; receipt `schema_sha256` must match the reviewed installed schema. The documentary check includes fixed explicit ASCII/safe-integer canonical preimages and SHA256 vectors for unchanged, changed recipe and changed output contract. They are independently generated design data, not a passing production encoder/validator test. Production canonicalization must match them and refuse duplicate keys, unsupported Unicode/numbers and malformed bounds, rather than generating its own expected values.

The signature preimage is domain-separated by `zeo.runtime.attempt-receipt/v1` and canonicalizes the complete receipt retaining `signature.profile_ref` and `signature.key_id` but omitting only `signature.payload_sha256` and `signature.detached_signature`. `payload_sha256` hashes those exact preimage bytes. Actual worker key/profile/algorithm issuance, revocation and verifier implementation are R3/R6 dependencies, not borrowed from code-signing or seat labels. No fake signature example is represented as an actual signed execution.

Semantic verifier requirements beyond the structural schema:

- source tree equals materialized tree and the authorized source; action/input/environment/class/limits match the frozen attempt;
- principal/seat/session/SOW attribution is independently authenticated and authorized;
- worker host, boot, incarnation, registered/revocable key, build, executable, PID/birth and isolation profile match actual admitted execution;
- controller and worker clock domains and bridge are explicit; order checks occur within their own domains; no raw cross-host tick comparison or fresh budget at GO;
- EXITED has a real Wait-owned exit code and no signal; SIGNALED has a signal and no exit code; unavailable Wait is UNKNOWN, not an invented terminal receipt;
- complete logs/output manifest hash and byte accounting match durable objects; regular-file EOF does not prove writers closed;
- nullable cleanup reference preserves missing cleanup: accepted execution does not release resources without separate evidence;
- signer key and declared profile match the frozen registered supervisor; altered payload/key/profile/token references fail the appropriate guard.

Commit produces the distinct immutable envelope in `PLACEMENT-R2-ACCEPTANCE-V1.PROPOSED.schema.json`: organization/job, current attempt/generation/controller incarnation, protected grant reference, accepted execution-receipt digest, optional exact revalidation-event digest, durable output-manifest digest, authoritative log revision and acceptance time/domain. That envelope is authored only by the authoritative result transaction. No worker field says `accepted=true`. The envelope digest, terminal marker and log revision are committed atomically, without a self-referential digest field. A copied unsigned envelope alone is NOT offline acceptance authority. It MUST be filed with an authenticated authority-log readback at exactly authority_revision, pinned to the envelope digest and terminal transaction/controller identity. Offline readers unable to authenticate that retained readback must refuse acceptance; a checksum or plain copied log is insufficient. The envelope cannot hash a record that hashes that envelope recursively: its digest is recorded by the external authenticated authority readback, and the envelope carries only the transaction revision/identity. Exact schema and the controller authentication/storage primitive require R1/R2 review; no implementation may merge with an unreviewed shape.

Cancellation/timeout/host loss are separate job and custody events; this terminal execution schema intentionally does not turn UNKNOWN into a made-up process exit. A non-retryable uncertain job enters HOLD. A failed test may produce a valid accepted negative execution result; it is never projected as a passing gate.

## Required proof and receiving owners

Required controls and intended falsifications are in the four-answer document. In particular, otherwise valid delayed stale results must reach the real result-store guard after authority moves; killing a worker and then succeeding does not prove fencing. A token-only guard mutant must fail on an already accepted terminal; a terminal-only guard mutant must fail on a revoked attempt. Tests must expose the intended refusal rather than an earlier malformed-input failure.

Council independently approves R1/R2 definitions before code. Root is implementation/integration owner after valid finite source coverage. Pomar receives Start/Get/Stop correlation, isolation, Wait and clock seams; Scheduler receives complete admission/revocation/capacity fields; Connect Ops receives Hetzner deployment/ACL; Controlling receives read-only observations plus accepted results as distinct counts. Dependent interface merges wait for the reviewed contract, while unrelated permitted preparation continues.

Documentary checks now: JSON parsing/reference closure and direct contract consistency review only. JSON Schema validator execution, schema/hash vectors, production code, behavior tests, mutants, worker admission, PR approval, installation and scenario remain NOT_RUN/NOT_ACCEPTED. Source and gate requirements will apply to the actual implementation; this packet is not a substitute for them.

## Council controls and exact authority boundary

Two real controller processes share the SAME reviewed store. After takeover durably advances the epoch, resume the old process; its authorize and commit both fail `stale_incarnation` before any dispatch/terminal effect, even with otherwise current generation/token. Separately mutate only epoch, only generation, only expiry, only grant and only prior-terminal checks; each control must reach the intended guard with all earlier checks valid. No incidental parse/build/timeout failure counts. Revoke/commit ordering uses the same actual storage transaction.

Controller start/end observation is carried separately from worker start/end. An immutable worker-signed receipt may explicitly lack a controller end observation during a real partition; never fabricate it or rewrite the worker receipt. Acceptance additionally requires the authenticated current authority readback to carry actual controller start/end and reconcile that exact receipt. Workload process group and birth identity, submitter intent/priority refs, authorizing controller identity and admission authorization ref are explicit schema fields. UTC is bounded RFC3339 Z with calendar validation; `format` alone is not enforcement. Token terminology is `lease.token_sha256` for bearer digest and `lease.grant_record_sha256`/acceptance `commit_grant_sha256` for the durable grant record; these are distinct values, not synonyms. APIs include RecordDispatch and AcknowledgeCleanup; neither grants acceptance.

CAS retains the canonical action preimage, full input-manifest bytes and environment manifest bytes under authorized organization/project access so a reviewer can recompute all roots. Hash access is not authorization. Restricted IDs cannot contain path separators, dots/traversal or whitespace; repository and SOW identifiers have separate bounded syntaxes. No job-to-supervisor shared Unix socket or host loopback reach is permitted.
