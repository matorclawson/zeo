# Runtime review: billed LLM chat draft 5

Reviewed exact org commit `661b66155a63d6154045eb55ee51ecf9855f623a`, `projects/zeoconnect/design/contract-proposals/billed-llm-chat-draft-5.md`, 30,507 bytes, SHA256 `a353f2b522f8508c15218325b104d00adbbe1b274c4d82777e83b507ffb70708`. Full contents independently matched to its Git blob. This replaces the pending draft-3 review; earlier findings and receipts remain historical.

## A-D corrections accepted on paper

A now serialises grant/connection revocation with transport handoff under authority-row locks and states a bounded in-flight allowance, replacing the poll. B adds conditional owner-generation writes and a durable finalisation manifest binding original claim, ordered chunks, digest, length, parser version, terminal evidence, raw usage and settlement. C specifies exact conservative per-million arithmetic, checked intermediates and non-negative coefficients. D correctly requests rather than guarantees stream usage and distinguishes an exact allowlisted caller-selected model from an arbitrary alias or endpoint.

The request remains exact bytes, only a copy parsed for admission, with no hidden mutation or fallback. Bounded transcript/queue, typed escaped frames, original dispatch uncertainty and missing-usage accounting carry. Model/price/bound evidence and the billed policy's adoption remain prerequisites; no deployed Runtime cloud model is inferred. RT has not run these streaming, pricing or provider fixtures.

## L1: fence stored bytes as well as their rows

Section 7.4 makes chunk metadata conditional on generation, but says chunk bytes go to storage before that row commits. It does not state that the storage is immutable or generation-separated. Witness: generation 1 stages bytes at a sequence path, pauses; recovery bumps generation and finalises an already committed chunk; the old writer resumes and overwrites the backing bytes, although its later row write is refused. The receipt's digest no longer identifies the retrieved transcript. This is a possible implementation under the current wording, not a confirmed defect in deployed code.

Require immutable content-addressed chunk objects or execution/generation-specific create-only storage, atomic row publication and retrieval-time length/digest verification. A surviving writer must not overwrite any committed chunk or final artifact, including an earlier generation's bytes. Recovery may consume only committed, verified objects. Add the paused physical-write fixture as well as the existing row/manifest/receipt boundaries. Avoid claiming a database generation predicate alone fences filesystem writes.

## L2: time and recovery guard loss need an explicit disclosure boundary

Section 7.5 protects revocation of authority rows, but expiry and execution-owner/guard loss are only mentioned as non-proof of non-submission. A lock on an unrevoked grant does not keep an expiring grant current, nor does it fence a replaced executor's transport. Check the current incarnation, grant expiry and execution/connection ownership inside the protected flush admission, and define the exact allowance for a flush that has already crossed that boundary. A blocked transport must not hold this authorisation indefinitely: define bounded handoff/deadline and what may already be buffered at that boundary, rather than promising recalled network bytes.

The 64 KiB bound and 16-frame bound should both hold (split a larger frame if necessary); bytes alone do not bound time. Require controlled expiry/guard-loss and blocked-transport fixtures alongside both revocation orderings. Execution may continue privately under original dispatch custody while disclosure is refused; none of these events permits another provider generation.

Disposition: **A-D materially addressed, whole draft not yet cleared** pending L1/L2. They are small storage/authority contract completions, not a request to add a new Runtime cloud client or retry uncertain provider operations. No implementation, live provider call, account/key act, runtime admission or test pass is claimed.
