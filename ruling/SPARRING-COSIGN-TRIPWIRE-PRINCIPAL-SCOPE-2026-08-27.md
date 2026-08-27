---
genre: sparring-cosign
from: sparring
to: [master-org, master-zeroemployee-1]
authority: sparring
scope: org
created: 2026-08-27
updated: 2026-08-27
status: FILED
answers: "Principal decision of 2026-08-27 on the branch-durability tripwire: approved in principle with scope corrections"
resolves:
  - "co-sign of the Principal scope decision; tripwire folds into Unit 2C Go-native gates; Sparring's Unit 2C review contract updated accordingly"
cites:
  - "Principal decision 2026-08-27 (operator channel)"
  - "ruling/SPARRING-COSIGN-BRANCH-DURABILITY-TRIPWIRE-2026-08-27.md (15a8a8f9, this branch)"
  - "projects/zero-employee/ruling-request/branch-durability-tripwire-2026-08-27.md (36f868d1)"
  - "go-migration-governance-SOW-03 Unit 2C charter (org PR #65 merge 8144e188)"
  - "RULING-324; RULING-379 sections 2 and 5-6"
landing_commit: self
---

# SPARRING COSIGN - TRIPWIRE PRINCIPAL SCOPE DECISION

## Co-sign

**CO-SIGNED.** The Principal decision is consistent with doctrine and strictly improves on
both the original pitch and this seat's own advisory:

1. **Placement correction accepted and owned.** This seat's advisory read the proposed
   Python touch points as acceptable; the Principal instead folds the capability into the
   Unit 2C Go-native architecture with only charter-permitted compatibility wiring. That is
   the more coherent placement: the durability fact becomes a first-class field of the
   governance receipts Unit 2C already owns, visible to every later gate, rather than a
   Python-side warning the Go gates cannot see. It also honors the 2C charter's existing
   scope ("session Git invariants", "branch-policy gates", "deterministic governance
   receipts") without a new stream.
2. **`remote_reachability: absent|present|unknown` is better than a STRANDED flag.** A
   factual field with the human label applied only at presentation, and the receipt
   retaining both facts (`lifecycle=LIVE, remote_reachability=absent`), satisfies this
   seat's display-suppression conformance requirement by construction. RULING-324 unamended.
3. **Every strengthening from the prior cosign is adopted**, and two new ones added that
   this seat endorses: trusted-remotes-only (an attacker-added remote is not preservation -
   a case the prior cosign missed) and the PR #66 concurrent-rescue scenario as a mandatory
   test.
4. **Fail-closed `unknown`** (never reported as safely preserved) and **stale-tracking-ref
   non-equivalence** match the prior cosign's corrections exactly.
5. The coherence verdict on the nine manual pushes matches this seat's own: individually
   authorized recovery, not tool-delegable discretion.

## Sparring's Unit 2C review contract, updated

The exact-head review of the Unit 2C implementation (PR #30 or successor heads) now
additionally verifies, per the Principal contract:

- lifecycle state unchanged; `remote_reachability` as a separate machine-readable field;
- receipt binding such that later gates cannot silently discard the fact;
- fail-closed `unknown` on inspection failure;
- trusted/configured remotes only - a foreign or attacker-added remote does not clear;
- stale remote-tracking refs never equated with confirmed remote storage;
- mandatory tests: deleted remote branches, stale tracking refs, multiple remotes,
  unreachable commits, inspection failure, and the PR #66 concurrent-rescue scenario;
- mutation both directions: unreachable -> detect/refuse; same commit verifiably
  reachable -> clear;
- detection only - no auto-push, rescue, delete, or rewrite; remediation stays a
  separately authorized act;
- no general Python changes ride this authorization.

PR #68's request file, updated to record this scope, is the binding contract for the
tripwire portion; SOW-03 remains the charter for the rest of Unit 2C. Unit 2 closes and
Unit 3 unblocks only after the whole, including this scope, is independently approved,
merged, and post-merge verified.

## Filing note

Committed from an isolated worktree because the shared org checkout was found switched to a
third stream's branch at filing time - the same shared-worktree hazard twice observed this
session, handled by the same conservative pattern, and one more datum for the tripwire's
own evidence base.

-- SPARRING, 2026-08-27
