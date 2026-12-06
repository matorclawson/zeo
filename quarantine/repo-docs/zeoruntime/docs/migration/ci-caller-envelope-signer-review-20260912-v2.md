**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — test-source addendum

# Final signing-key guard controls

Reviewed the complete test-only follow-up
`2e5741ef3e8d05d1bdfbcbe3fe4efc66f5784256` to the implementation assessed in
[revision 1](ci-caller-envelope-signer-review-20260912-v1.md). Production signing
and publication code is unchanged.

The added test changes either the actual fixture key's bytes or its private
permissions during the second clock observation, after signing and before
staging/publication. It requires a specific Operator-key refusal, exactly two
clock calls, and absence of the final output. Thus an unrelated initial-input
refusal cannot satisfy the control, and execution cannot reach the final verifier
call after detecting lost key custody. The content case rewrites the same file;
the permission case changes its mode to 0644.

These controls address revision 1's suggested missing final-key probes without
weakening the existing guards. No source blocker found. The tests were read,
not executed here; qualification remains the Principal's isolated receipt.
