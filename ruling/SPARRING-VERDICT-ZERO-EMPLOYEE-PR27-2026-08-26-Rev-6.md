---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-26
updated: 2026-08-26
status: FILED
answers: "Supplemental exact-head review of zeroemployeeorg/zero-employee PR 27 at 41ee29c739463d2e01c6bb482658bd85aade0a50"
resolves: "additional Unit 2A migration-boundary findings supplied after Rev-5"
cites:
  - "zeroemployeeorg/zero-employee PR 27 head 41ee29c739463d2e01c6bb482658bd85aade0a50"
  - "prior verdict ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR27-2026-08-26-Rev-5.md"
  - "RULING-379 machine-path-independent deterministic snapshots"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 27 REV 6

## Verdict

**CHANGES REQUESTED at exact head `41ee29c739463d2e01c6bb482658bd85aade0a50`.**

This supplemental filing preserves three additional migration-boundary findings for the same
exact head. It does not replace Rev-5; both filings govern the next correction.

## Ground

1. Go session validation checks six fields only for non-empty values. It does not enforce
   Python `SessionSnapshot` version, enums, datetime and field types, forbidden extras, nested
   worker/ruling models, or evidence invariants. Python-invalid sessions can therefore become
   READY.
2. `normalizeRemoteIdentity` returns plain filesystem remotes nearly verbatim. Absolute and
   relative host paths can enter the snapshot, stdout, logs, and plan digest.
3. `Corpus.RootName` and `Git.Worktree` use checkout-directory basenames. Identical corpus and
   Git state under different directory names therefore produce different canonical bytes and
   plan digests, violating RULING-379 machine-path independence.

The capture manifest also omits the newly invoked `load_seats` and
`SessionSnapshot.model_validate` authorities, and golden capture does not neutralize
`ZEO_SEATS_FILE`, allowing host-local seat configuration to override fixture input.

## Required correction

Mirror the strict Python session schema and adversarially test every rejected dimension. Redact
or classify filesystem remotes. Replace checkout basenames with a stable identity or exclude
presentation-only path-derived fields from canonical bytes and digest, with same-repository
different-directory regression coverage. Correct the authority manifest and isolate capture
from `ZEO_SEATS_FILE`.

## Attestation scope

This filing attests exact-head code paths and manifest bytes sampled for the supplied findings.
Any new push requires exact-head re-review. Unit 2B remains blocked.

-- SPARRING, 2026-08-26
