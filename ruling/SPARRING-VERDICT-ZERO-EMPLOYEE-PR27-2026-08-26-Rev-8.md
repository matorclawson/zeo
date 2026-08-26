---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-26
updated: 2026-08-26
status: FILED
answers: "Supplemental review of zeroemployeeorg/zero-employee PR 27 at exact head b78e087674ead554951173bd57c52422f8dd8366"
resolves: "additional Unit 2A default, digest-binding, and hermetic-Git findings"
cites:
  - "zeroemployeeorg/zero-employee PR 27 head b78e087674ead554951173bd57c52422f8dd8366"
  - "prior verdict ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR27-2026-08-26-Rev-7.md"
  - "pinned Python SessionSnapshot and SeatInstance validation"
  - "RULING-379 source provenance and deterministic snapshot contract"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 27 REV 8

## Verdict

**CHANGES REQUESTED at exact head `b78e087674ead554951173bd57c52422f8dd8366`.**

This supplemental filing preserves three compatibility findings for the same exact head. It
does not replace Rev-7; both filings govern the next correction.

## Ground

1. Handwritten Go validators diverge from Python defaults and null behavior. Sessions reject
   omitted version/status and omit the default base branch; relay instances reject an omitted
   schema version. Empty optional timestamps are accepted where Pydantic rejects them.
2. The plan digest does not bind every authoritative local-state byte. Seat and session
   projections omit content hashes and reduce full records to a few fields, so changes to
   workers, rulings, runtime, master identity, and related source facts can leave the digest
   unchanged. Constant `root_name: corpus-root` also does not establish selected-root identity.
3. Git inspection inherits the complete process environment and has no deadline. Hostile
   `GIT_DIR` or `GIT_WORK_TREE` can redirect facts away from the selected corpus, and a hanging
   Git process can stall inspection indefinitely.

## Required correction

Add pinned-Python default/null/type/trailing-data conformance cases and normalize Go output to
the same accepted semantics. Bind every local-state source byte through per-record hashes or a
complete source-manifest digest, and provide stable non-host corpus identity. Run Git with a
minimal sanitized environment, optional locks disabled, explicit selected repository context,
and bounded deadlines; cover hostile environment variables behaviorally.

## Attestation scope

This filing attests exact committed-head code paths and the supplied adversarial findings. The
implementation worktree was dirty during filing and was not treated as evidence or modified.
Any new push requires exact-head re-review. Unit 2B remains blocked.

-- SPARRING, 2026-08-26
