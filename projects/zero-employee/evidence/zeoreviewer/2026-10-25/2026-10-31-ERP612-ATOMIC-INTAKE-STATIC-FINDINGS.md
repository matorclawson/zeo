# ERP612 atomic intake and review: preliminary source findings

sow: zeoreviewer-SOW-01 rev17 / zeoerp-SOW-02 rev3

Exact source: [61201cd57ac332d069c66716897ea2d3df04c85c](https://github.com/matorclawson/zeoerp/commit/61201cd57ac332d069c66716897ea2d3df04c85c), tree 8c73f4dfecf0b0d6ca15194338550493af1741fd; compared with f446704ceeba12d751ca5c9e796ad6e89d29bc78. All nine changed full postimages read and hash matched; proof accompanies this note. This is a finite preliminary source assessment for the existing Council case, not its formal verdict or an execution receipt.

## MEDIUM ERP612-ORIGINAL-FIFO-OPEN-01 — open

At src/zeoerp/media.py:96, BlobStore.read calls os.open with O_RDONLY | O_NOFOLLOW before checking the returned descriptor with fstat at lines 100–102. An existing FIFO without a writer at the content-derived object name blocks in open, so the nonregular-file refusal is never reached. O_NOFOLLOW refuses symlinks but does not make FIFO open nonblocking. BlobStore.put reaches the same read at lines 124–128 when that object name already exists, and at line 154 after a publication collision. Review integrity reads also traverse this path before the PostgreSQL transport timeout can protect the request. This is an inherited storage edge present at the submitted head, not a claim that the new transaction introduced it.

Impact: an unsafe object can stall an admitted operation instead of producing the documented bounded refusal. A Runtime outer stop does not establish the storage component's refusal behavior. This finding does not assert that an ordinary remote caller can create arbitrary filesystem entries; the namespace is controller-owned and same-UID isolation is explicitly not claimed.

Repair: open nonblocking before descriptor inspection (for example O_NONBLOCK in addition to the existing flags), reject every nonregular descriptor, and preserve company binding, descriptor identity, size/hash checks and no-replace publication. A pre-open lstat alone leaves a replacement race. Owner acceptance evidence should include a synthetic FIFO with no writer at the exact object basename, both direct read and existing-object put refusing promptly under a bounded cleanup-safe fixture, plus regular-object positive and symlink/sentinel preservation controls. Reviewer reproduction and candidate execution: UNRUN.

## What the source now provides

Current authorization precedes blob publication on every submit request, including retry; current Runtime policy and exact request binding are rechecked. Actual attempt/binding references are carried into SQL claims. Nonce claim, business slot, original metadata, effect outcome and audit are composed in one transaction; retained business results support same-payload retries while changed payloads refuse. Review writes serialize the absent-head case and compare the expected revision before recording immutable review evidence. The deferred constraint is forced before reply selection, and the transport checks the psql terminal result before returning success. Lost-response handling attempts an audit-only hold rather than replaying business effects.

These are source observations, not proof of PostgreSQL behavior or an actual Core verifier integration. No additional definite blocker was found in this bounded read. Concurrency, rollback, commit ambiguity and durable outcomes still require admitted native evidence.

## Remaining acceptance and ownership

The owner's disclosed unfinished failed-statement durable-outcome path, approved resolver, catalogue/snapshot/publisher/restore/CLI and consumer demonstration remain unfinished; they are not surprise regressions from this review. The actual PostgreSQL M1/M2 controls and new transactional cases are still unrun. The separate frozen c4a schema-control capsule is not silently repinned to this product successor. No A1–A8 acceptance, source approval, production authorization, slot release or capacity claim follows.

Next: ERP owns the bounded FIFO repair and evidence; Council retains the sensitive auth, custody and database case. Send the exact successor and its evidence through that existing route. The separate Pomar C4 producer remains queued for finite source/FD/custody assessment; Root retains descriptor adoption and selection. No candidate imports, tests, SQL, native jobs, provider calls or private consumer data were executed or read.
