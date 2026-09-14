---
sow: runtime-local-inference
n: 44
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: elders issue693 comment5655246509
---

**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

Continuation of SOW43 under elders issue693 comment5655246509, re-fetched live on2026-09-14. No newer elders instruction was present. The consolidated resource, independent quality, routine operation and sustained reliability milestone remains open. Production actors, bindings and services remain unchanged.

Qualification eaf1209d5ade354d0f42579c3a5db94f423399d786f9431c8e158ad17568445c for ad399c7771c52af9281e630f4b5223626eaee9b5 PASSED from03:55:54.584683Z to04:02:53.609085Z. Its complete416796-byte/4444-line log has SHA256b577d3fe709dbce24db704c7fe97573aee4881cef18b9ad7eebe0c6bb9fcdacf. Compared against the previously fully reviewed d8bf log, all94 novel normalized lines were read. Expected fixture startup failure is not a failed gate. The gate includes repeated control/race checks, full make verify, release checks, no-Python image qualification and cross-builds. This exact head was not published or host-executed because the related admission boundary below needed correction first.

The diagnostic path failure exposed a related existing boundary: EvidenceTransaction.validate accepted staffingCanonicalID for job IDs, while EvidenceWorker.execute joins j.ID into evidence-executions and CanaryCapacity.Admit appends .jsonl under inference-capacity-observations. staffingCanonicalID permits slashes and dot segments. Supported scheduler-generated scheduled-hash IDs are safe, but direct AdmitOwnedEvidence reaches this transaction with caller-selected Job.ID. A transaction must reject a path ID before admission spends resources, rather than fail after charging or access another path. This finding comes from evidence_transaction.go, evidence_worker.go and evidence_canary_capacity.go, not a production exploit observation.

Forward candidate7f21c600dcb1a55d0c24b124a20ef46cb7f853e4 adds validEvidenceJobID: canonical UTF-8 plus safeOpaque and at most249 bytes, leaving six bytes for .jsonl within a255-byte filesystem component. The transaction, worker, capacity observer and immutable outcome writer share this boundary. Other organization/resource IDs retain their existing semantics. TestEvidenceTransactionRejectsJobPathsBeforeCharging exercises traversal, absolute paths, backslash, dot segments and oversize through CommitEvidenceTransaction, verifies no jobs/postings/receipts/outbox entries, then admits an ordinary valid job with the same finite budget. Direct worker and capacity calls also refuse malformed legacy job IDs before touching host state. Exact249-byte acceptance is checked. Qualification d43b39b4bbfcbad5ef83b2367c6214e6203255017fbd6a8c1bef89baaeb56467 is running; publication and host use remain gated on its exact passing receipt. Local commit used the installed staged-byte formatter/no-interpreter hook, not an unqualified host build.

Historical corpus-author tool audit remains incomplete. It found two Python command attempts by source-author provider01a09d41-bf24-7800-9020-ef515165aebf in turn01a09d7d-5017-7222-a839-1384fa08751b. The heredoc failed before interpreter execution because the sandbox denied a temporary file. A subsequent python3 -B -c command succeeded, reading the authorized pinned internal/money/store.go as data, hashing it and printing selected source ranges. It did not execute the Go source or create a Python source file. This was historical author preparation tooling, not a Python Runtime implementation, but do not claim all author tools were Go. heldout-author-interpreter-finding-v1.json SHA25686e8b6d7fddf92e72aa82b9006d2d778c78f2b462433762b30f6c9dd53e4916d retains exact call/turn identifiers and input/output digests. No interpreter package or implementation was added to the product repository.

The audit command itself disclosed selected reference ranges and some quote text from four proposed heldout families before candidate lock: money, supersession, sourceinjection and processdeath. Oracle labels were not intentionally opened, but selected references are case information. Conservatively exclude all32 proposals from final blind qualification, preserve them as validation material, and retain all author costs. heldout-tool-audit-exposure-v1.json SHA256ea8163de571521e95b09ab4b4280513d72ae34618f6e802376706902f8e276cf records this correction. Remaining proposed blind material is136 model-quality cases plus8 empty-input refusal controls; at least24 independently authored and reviewed replacement quality cases are required for160. The required themes must remain represented. Future pre-lock tool auditing must redact source/reference content or defer content inspection; a green structural custody record does not restore blindness. No heldout model execution occurred.

The separately admitted consumer v7 remains active and idle under supported Runtime ownership, endpoint_ede95ae76f254f930dc9, provider01a09e0b-cc84-7c72-b612-2680c379c6dc. The next development comparison remains the same40 development-v3 inputs and research-only Qwen3.5 model with the explicit general nonthinking sampling preset. Its first-job inspection remains required before scheduling the remaining39. /tmp/runtime-development-qwen35-sampling-first-record-20260914-v1.rb derives a single-case record from the already prepared full record builder. No new native inference job was admitted during this correction. All248 historical jobs and252 spent effects remain closed.

Next finish d43b qualification, inspect the complete log, publish/export only its exact PASS, and update draft PR123 around the actual current implementation and limitations. Stop only the owned zeoci VM before native comparison, observe fresh host capacity, admit dev-01 through the existing supported path, and inspect both model output and actual actor use. Preserve all failed attempts and sampling costs. Conversion lineage, final independent corpus, three costed baselines, warm/repetition measurements and twenty real used tasks over five actual operating days remain open. No completion or production-restoration claim is made.
