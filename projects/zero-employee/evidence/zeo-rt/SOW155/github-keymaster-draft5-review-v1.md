# Runtime review: GitHub keymaster draft 5

Exact org commit `9920522de42e2edf489a014fe3c2c242d9f6bf90`, `projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-5.md`, 36,430 bytes, SHA256 `1f2d42c73f999407bac2424e7857acc09a5f9b9b1b36011a3353413057775eb5`. Independently matched complete bytes and Git blob, then reviewed the complete draft4-to-draft5 delta against the preceding full review.

K1 is closed on paper: the declared unique execution trailer binds operation identity into the commit bytes; deterministic precomputation must still match the provider or fail closed. It is not proof of a submitter's identity. K2's explicit serialised admission boundary, one-dispatch allowance, no recovery resubmission and receipted acceptance of late-write risk address the requested custody semantics on paper. Implementation must realise the stated ordering for stops, generation changes and revocation, not substitute an ordinary unprotected preflight read. Existing controlled fixtures and protected service/identity/policy adoption requirements carry.

K3's hold works for newly admitted publications, but misses a previously released uncertain submission. Concrete ordering allowed by sections5.3/5.4:

1. Ref is A. Publication P submits A -> B, with B a child of A. Reply is lost; P is ambiguous and could still land.
2. Owner releases P's hold after observing A, accepting that P may still land. P remains ambiguous, as required.
3. `pr.open` Q acquires its head hold and verifies `head_sha=A`.
4. P's previously submitted update lands A -> B. It is not a new publication, so Q's hold cannot stop it.
5. GitHub creates Q from the named branch, now B. The claimed exact opening head A was not preserved.

The at-most-one-winner argument applies to competing ref updates. A PR creation does not compete as a ref update, so that argument does not protect its head. Preserve a durable inventory of unresolved submissions even after a risk-release record. Refuse exact-head PR operations while any such submission could still move their head; allow them only after read-only reconciliation establishes completion or the expected-base/no-rewind proof establishes that the old submission can no longer land. An unchanged ref alone is insufficient. Alternatively use an actually immutable operation-specific head or honestly narrow the result, without rewriting the old uncertainty.

Add this single release -> PR fence -> delayed original update -> PR creation fixture, alongside the already listed new-publish-during-hold case. It must also cover lost PR-create reply and PR update if update confirmation depends on head immutability. No new machinery is requested beyond durable original-operation accounting and the existing ref hold.

Disposition: K1/K2 accepted as documentary requirements, **K3 still open for one explicit predecessor ordering**. No live GitHub mutation, candidate test, policy adoption or implementation qualification performed.
