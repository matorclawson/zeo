---
sow: app-live0a-core
n: 3
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: "Runtime PR 80 is refreshed onto current protected main without importing PR 78, its exact diff contains only the five owned paths, all valid QA findings are repaired with behavioral sequence and mutation evidence, and the new exact head is held for independent review"
restaufwand: "Hosted checks and independent exact-head QA must finish at runtime head 0fa7f8817681220aa7e4f1026802dc419a8808ec; any new head requires fresh review; Brief 47 probe 34 remains APP-L1; no merge is authorized"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Independent QA findings relayed by Principal 2026-09-06"
last_head_sow_repo: ab33f96ce65eae62e6dc91511005c5bd534021f6
---

# APP-LIVE0A-CORE — refreshed base, repaired behavioral evidence, QA hold

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

## 1. Delta and supersession

This append-only successor supersedes SOW-02's runtime-head and gate evidence for execution. It
does not edit SOW-01 or SOW-02. Their old heads remain historical evidence.

Runtime PR [#80](https://github.com/rodriveracom/zero-employee/pull/80) is now exact head
`0fa7f8817681220aa7e4f1026802dc419a8808ec`, rebased onto freshly observed protected main
`dbfddcf4f8ff7bb69cf738fbb269f75211f68439`. The rebase imports current protected-main lineage,
including its integrated prerequisites, and does not import unmerged PR #78.

Before the leased force-push, the remote branch was exactly `5739b7d23528171f0f17dc8bd32520b26a3a3921`.
The push used an exact `--force-with-lease` bound to that head; it could not overwrite concurrent
movement.

Acceptance remains closed for fresh independent review. No prior review transfers across the
rebase.

## 2. Reviewer-instrument correction

The first QA report said PR #80's stale branch represented a thirteen-file cold-start reversion.
That assertion came from a two-dot `git diff origin/main HEAD`, which compares two tree tips and
therefore reports files added to main after the branch point as deletions from the older branch.

The provider PR diff and `git diff origin/main...HEAD` both showed exactly the five owned paths.
Principal/QA corrected the finding before this SOW: the old SOW's five-path claim was truthful and
must not be rewritten as a scope defect.

Refreshing was still required for a fresh integration boundary. After rebase, **both** two-dot and
merge-base comparisons contain exactly:

```text
.release/z-app-live0a-candidate-compiler.md
cmd/zeo/delivery.go
cmd/zeo/delivery_test.go
internal/delivery/candidate.go
internal/delivery/candidate_test.go
```

This is the instrument lesson: a stale two-dot tree comparison correctly showed tip differences,
but it did not prove the PR would revert those bytes. The provider/merge-base diff was the correct
instrument for PR scope; fresh-base two-dot equality is now additionally true.

## 3. Valid QA findings repaired

### 3.1 Durable event order, not static booleans

`FiledReviewObservation` now carries durable `ReviewDismissalObservation` events bound to provider
review ID, candidate head, current target, actual merge-base, provider-policy digest and observation
time. A later provider `APPROVED` value cannot erase a matching dismissal.

The fake-observer behavioral battery executes:

```text
approval -> dismissal -> provider reapproval against unchanged generation
```

The aligned approval is FRESH. Dismissal and attempted reapproval are both REFRESH_REQUIRED, emit
`candidate.review_dismissed`, preserve the same generation and emit no transaction.

A second temporary-provider sequence runs the PR #9 shape in event order using the exact facts:

```text
head             8056e4e2b979f020811a7ea95420880efbee176b
provider base    64ea831fa00724ec8b3fc00790a9824124ae2e8b
current target   7e22895c02a10d9af705af66e9082a0c0a601b97
actual mergebase b26c2e4a31411291b2d4ee606a4da61abe532a7a
```

Approval, dismissal, reapproval and repeated dismissal all remain REFRESH_REQUIRED at one unchanged
generation. Every post-dismissal observation retains the durable dismissal diagnostic.

### 3.2 Two-candidate target order

The probe-33 fixture builds two distinct PR candidates A and B from one valid Unit 2C fixture and
the same protected-base observation. The deterministic reader records lookup order A, B, B. A and
B are initially FRESH. After A's accepted head becomes the observed protected target, B is
re-observed at queue head and becomes REFRESH_REQUIRED before any transaction.

No queue or provider effect is implemented. The ordered read-only observer sequence is the pure
compiler boundary required by the Principal decision.

### 3.3 Review transfer reaches the compiler

Brief 50 transfer probes now all call `CompileDeliveryCandidate` with an otherwise fully admissible
current authority:

1. filed head A plus provider-reported/current head B and `APPROVED` refuses re-anchoring;
2. byte-identity evidence without a reviewer receipt refuses;
3. a complete receipt binding A, B, reviewed-path digest and byte-identity digest produces FRESH
   plus one transaction; and
4. changing only `bytes_identical` to false refuses.

No case is confounded by an invalid old Unit 2C authorization.

### 3.4 Exact sanctioned ruleset surface

Policy admission now requires the canonical path
`/repos/{exact-owner}/{exact-repository}/rulesets/{exact-ruleset-id}`. An arbitrary nonempty endpoint,
another repository, a mismatched ID or unreadable field refuses as `candidate.policy_unreadable`.
The compiler still has no ruleset mutation or administration permission.

### 3.5 Removal and inversion mutation harness

Twelve decisive predicates used by production compilation are exercised through aligned/refused
truth pairs: trusted head, authority head, prepared target, actual merge-base, semantic policy,
exact ruleset endpoint, ordinary approval, last-push approval, unattributed-change approval,
required contexts, lease-covered changed paths and review re-anchoring.

For every predicate the harness executes the strict function, a removed comparator that always
returns true, and the logical inverse. The aligned/refused oracle must reject both mutants. A
removed or inverted decisive comparison therefore produces a failing test rather than a merely
documented expectation.

## 4. Exact new-head verification

At runtime head `0fa7f8817681220aa7e4f1026802dc419a8808ec`:

```text
go test ./internal/delivery ./cmd/zeo                  PASS
go test -race ./internal/delivery ./cmd/zeo            PASS
make verify
  pytest: 1123 passed, 1 existing conditional skip
  Python distribution coexistence PASS
  make verify-python GREEN
  make verify-go GREEN
  make verify GREEN
go test -race ./...                                     PASS
pre-push full pytest: 1123 passed, 1 existing skip     PASS
```

The changed Python count reflects current protected-main bytes after refresh. The conditional skip
is the already-recorded sibling-instrument condition; it was not introduced or bypassed here.

Hosted checks were restarted by the exact-head force-push and remain moving evidence at this SOW's
filing instant. They must be terminal green at `0fa7f88…` before QA may accept.

## 5. Unchanged boundary and handover

- `effect.go` remains unchanged. Brief 47 probe 34 remains a separately sequenced APP-L1
  post-merge `INCIDENT` obligation under the durable Principal decision.
- No Keychain read, token exchange, provider call, Check Run emission, review request, merge,
  daemon, queue, webhook, workflow, ruleset mutation, branch refresh or cleanup effect was added.
- Live schema v1 still refuses before credential construction. Only validated candidate-bound v2
  can cross that local command gate.
- SOW-01's complete Brief 47/50 matrix remains governing except where this successor supplies
  stronger behavioral evidence and the new exact head.
- Independent QA must start fresh at exact head `0fa7f88…`; no acceptance, review transfer or merge
  is claimed here.
