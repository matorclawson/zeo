---
sow: app-live0a-core
n: 1
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: "One injected read-only durable observation deterministically emits one content-addressed FRESH or REFRESH_REQUIRED DeliveryCandidateRecord; only FRESH emits one candidate-bound APP-V0 v2 transaction; every Brief 47 probe 25-36 and Brief 50 probe 1-6 within the Principal boundary is mechanically covered; and legacy v1 cannot reach credential or provider effects"
restaufwand: "Independent exact-head review and detached-head QA of runtime PR 80; hosted checks must be green at final head 5739b7d23528171f0f17dc8bd32520b26a3a3921; Brief 47 probe 34 remains a separately sequenced APP-L1 effect-layer obligation and no merge is authorized"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Operator authorization relayed by Principal 2026-09-06"
last_head_sow_repo: 1a2afc060a8509d288b2e97e7c30c6dc2d0cbfc0
---

# APP-LIVE0A-CORE — deterministic candidate admission and transaction compiler

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

## 1. Outcome

APP-LIVE0A's pure core is remotely preserved at runtime PR
[zero-employee #80](https://github.com/rodriveracom/zero-employee/pull/80), exact head
`5739b7d23528171f0f17dc8bd32520b26a3a3921`, built from exact runtime protected main
`3beeb751c576130acdab5eb90d96c0ba839eb04d`.

The runtime now has one reusable candidate compiler in `internal/delivery/candidate.go`. It reads
one durable observation through an injected read-only `CandidateObservationReader`, emits one
versioned and content-addressed `DeliveryCandidateRecord`, and emits exactly one canonical APP-V0
v2 `DeliveryTransaction` only when the record is `FRESH`. Every refusal emits
`REFRESH_REQUIRED`, carries sorted controlled diagnostics, and has no transaction bytes.

The compiler has no provider client, Keychain source, token exchanger, Check Run publisher, merge
observer, daemon, queue, workflow, ruleset writer, webhook, branch writer, or cleanup dependency.
It cannot perform an external effect. The existing live `delivery integrate` command now rejects
schema v1 before constructing a Keychain source or exchanging a token. Candidate-bound schema v2
is validated before that credential boundary.

This is implementation handover, not review or integration acceptance. No branch, ruleset,
webhook, provider setting, review, check, merge, workflow or workspace effect was performed.

## 2. Governing bytes and scope disposition

The implementation read and consumed in full:

- `projects/zero-employee/briefs/47-principal-delivery-candidate-freshness-and-review-deadlock-disposition-2026-09-03.md`;
- `projects/zero-employee/briefs/50-principal-brief47-review-reanchoring-amendments-disposition-2026-09-03.md`;
- `projects/zero-employee/briefs/49-principal-local-ci-amendments-and-app-v0-sequence-2026-09-03.md`;
- `projects/zero-employee/sow/consolidated-dependency-map/consolidated-dependency-map-SOW-01-eight-programs-one-owner-per-mechanism.md`;
- `projects/zero-employee/sow/autonomous-delivery-t1/autonomous-delivery-t1-SOW-02-app-v0-exact-head-checks.md`;
- `projects/zero-employee/sow/autonomous-delivery-t1/autonomous-delivery-t1-SOW-03-app-v0-permission-floor-and-receipt-routing.md`; and
- `projects/zero-employee/sow/github-app-deluge-frontier/github-app-deluge-frontier-SOW-01-github-app-delivery-and-governance.md` at exact commit `19a0d44616360498c288fc4d502bb01c5fff1037`.

A real boundary fork was escalated before mutation: Brief 47 probe 34 requires post-merge
`INCIDENT` behavior, while this charter prohibits effect reachability. The Principal's durable
decision at [issue 224 comment 5560738735](https://github.com/rodriveracom/org-zeroemployeeorg/issues/224#issuecomment-5560738735)
rules that APP-LIVE0A must not modify `effect.go`; probe 34 remains APP-L1 acceptance. Probe 33 is
proved by re-observing candidate B after candidate A moves the target. The compiler boundary must
prove no effect dependency. This implementation follows that exact disposition without a silent
scope cut.

## 3. Canonical records and gate

### 3.1 Candidate observation

`CandidateObservation` carries the exact repository, PR, target ref, delivered head, provider base
OID, current target, actual merge-base, changed paths plus readability, trusted remote-ref SHA,
governed expected policy, freshly observed provider policy, filed-review/provider-review split,
provider approval facts, injected `observed_at`, and a cardinality-bearing authority list.

The injected timestamp is durable evidence. No `time.Now` occurs in the compiler. Replaying the
same observation produces byte-identical record and transaction bytes. Reordering set-valued
paths, contexts, checks, lease paths or scope repositories does not change output and does not
mutate caller-owned input.

### 3.2 Candidate record

`DeliveryCandidateRecord` schema v1 carries the Brief 47 tuple:

```text
repository
pull_request_number
target_ref
delivered_head_sha
provider_base_ref_oid
current_target_sha
merge_base_sha
changed_paths_digest
provider_policy_digest
observed_at
generation
```

It additionally carries `status`, sorted controlled diagnostics and `candidate_digest`. The
candidate digest is SHA-256 over canonical record bytes with the digest field empty. Generation is
a SHA-256 address over the refresh-capable repository/PR/target/head/target-tip/merge-base/path and
policy facts. Dismissal and re-anchoring invalidate the same generation rather than manufacturing
a retry generation; a changed head, target, merge-base, path set or policy changes generation.

### 3.3 APP-V0 transaction

`DeliveryTransaction` schema v2 embeds the complete candidate record and repeats its digest and
generation at the transaction boundary. `Validate` recomputes the candidate digest and cross-binds
repository, PR, target, base, head and both Check Run specs to the existing Unit 2C authorization,
prepare record and exact-head merge request before any credential access.

The existing permission floor is reasserted mechanically: the selected repository only and exactly
`checks: write`, `contents: write`, and `pull_requests: write`. Any `issues` permission or broader
map refuses. SOW-03's pull-request-comment routing remains unchanged; this stream emits no comment.

## 4. Admission predicates and diagnostics

The following comparisons are active, not field-presence claims:

1. Candidate lookup key equals observed repository, PR and protected target ref.
2. Exactly one complete authority bundle exists. Zero, an empty bundle, duplicate identical
   bundles and conflicting bundles are four distinct refusals.
3. Existing Unit 2C authorization and prepare records validate; release and lease are current at
   injected `observed_at`; numeric author/reviewer identities differ.
4. Candidate repository/PR/target/head/base and Check Run heads bind the authority, prepare and
   merge request.
5. Delivered head equals authorization head, prepare head and trusted advertised remote-ref SHA.
6. Current target equals prepared base; actual merge-base equals current target. Provider
   `baseRefOid` remains observation and never substitutes for actual merge-base.
7. Changed paths are readable, nonempty, relative, unique, canonical and fully lease-covered.
8. Provider policy comes only from a named ruleset endpoint and ID, with provider response digest
   and observation instant. All seven material fields are `READABLE`; unreadable or
   `ABSENT_CONFIRMED` is not silently interpreted as empty.
9. Required approval count, stale-dismissal, last-push approval, unattributed-change approval,
   allowed merge methods, required contexts and bypass actors participate in policy comparison.
10. Required contexts have current trusted exact-head check evidence.
11. Filed review message, seat, exact head and reviewed-path digest remain distinct from mutable
    provider review ID, reported commit, submitted time, observed time and navigation decision.
12. One dismissal invalidates the generation. A provider `APPROVED` aggregate cannot cure it.
13. Re-anchoring refuses unless an explicit reviewer transfer receipt binds from-head, to-head,
    reviewed-path digest and a positive byte-identity proof digest. Changed bytes refuse.
14. Ordinary required approval, last-push approval and unattributed-change approval each have a
    distinct diagnostic.

All refusals add `candidate.refresh_required`; no generic provider body or causal attribution is
stored.

## 5. Acceptance matrix

### Brief 47 probes 25–36

| Probe | Exact coverage at runtime head `5739b7d…` |
|---:|---|
| 25 | PR #9 incident tuple produces `candidate.merge_base_stale`, `REFRESH_REQUIRED`, and no transaction. |
| 26 | Aligned control produces `FRESH`, one validated v2 transaction, and byte-identical replay. |
| 27 | Target advance produces `candidate.target_advanced`; prior authority cannot compile a transaction. |
| 28 | Trusted-ref/head movement produces `candidate.head_changed`; digest/generation bindings are tested. |
| 29 | One dismissal produces `candidate.review_dismissed`; generation is unchanged and no retry transaction exists. |
| 30 | Required approvals one-to-zero changes semantic policy digest and produces `candidate.policy_changed`; no settings interface exists. |
| 31 | Missing unattributed-change approval produces `candidate.unattributed_change_approval_missing`. |
| 32 | Missing last-push approval produces `candidate.last_push_approval_missing`, distinct from ordinary approval. |
| 33 | Candidate B is first FRESH, then target A movement makes it `REFRESH_REQUIRED`; no queue is implemented. |
| 34 | Not implemented here by explicit Principal disposition. It remains an APP-L1 post-merge `INCIDENT` acceptance obligation. `effect.go` is unchanged. |
| 35 | Stale/empty provider navigation decision cannot replace the durable filed review; current provider policy requirements remain enforced. |
| 36 | Only one read-only observer is callable. No refresh, ruleset edit, review submission, bypass, second queue, approval retry or effect dependency exists. |

### Brief 50 probes 1–6

| Probe | Exact coverage |
|---:|---|
| 1 | Filed head A plus provider-reanchored commit B produces `candidate.review_reanchored`. |
| 2 | Provider `APPROVED` and commit B do not override filed head A. |
| 3 | Byte-identity evidence without the reviewer's transfer receipt still refuses. |
| 4 | A complete matching transfer receipt and path-scoped byte-identity digest is admissible. |
| 5 | `bytes_identical=false` refuses despite provider approval. |
| 6 | Empty bypass actors with non-READABLE state produces `candidate.policy_unreadable`; readable-empty succeeds in the aligned control. |

The tests are mutation guards around each decisive comparison: every table mutation starts from a
known-good FRESH observation, changes one load-bearing fact, and requires the specific refusal and
absence of transaction bytes. Removing or inverting that comparison makes its named test fail.

## 6. Changed paths and commits

Runtime commits:

- `96a78f24ede91862c6744f2069bb73807fd741b4` — candidate model/compiler, transaction v2, live v1
  refusal, acceptance battery and release fragment;
- `5739b7d23528171f0f17dc8bd32520b26a3a3921` — explicit generation invalidation/retry guard.

Exact changed paths:

```text
.release/z-app-live0a-candidate-compiler.md
cmd/zeo/delivery.go
cmd/zeo/delivery_test.go
internal/delivery/candidate.go
internal/delivery/candidate_test.go
```

No `effect.go`, provider client, App manifest, workflow, Makefile, lifecycle, queue, webhook,
ruleset, governance schema, workspace or cleanup path changed.

## 7. Verification

At exact final runtime head `5739b7d23528171f0f17dc8bd32520b26a3a3921`:

```text
make verify
  release-fragment: breaking covers 2 public path(s)
  pytest: 1092 passed, 1 skipped
  make verify-python GREEN
  make verify-go GREEN
  make verify GREEN

go test -race ./...
  all Go packages PASS; internal/providers has no test files
```

The one Python skip is the existing `tests/test_digest_item4.py` conditional for a sibling org
instrument not found from the isolated runtime worktree; its structural tests passed. It is not an
APP-LIVE0A failure and was not bypassed.

Runtime PR hosted checks are moving evidence and are not declared accepted here. Independent QA
must bind the exact final PR head, re-run `make verify` and `go test -race ./...` from a fresh
detached checkout, enumerate all eighteen probes above, and verify the negative dependency/path
surface. Partial hosted green is not acceptance.

## 8. Handover and must-NOTs

1. Sparring or another independently chartered reviewer reviews exact runtime head `5739b7d…`;
   any changed head requires fresh review.
2. Do not rebase this reviewed head and carry a stale verdict. RULING-421 conduct and the candidate
   re-anchoring gate are adjacent protections.
3. Do not restore live schema v1, construct an unbound v2 transaction, or move credential access
   above `DeliveryTransaction.Validate`.
4. Do not add provider polling, webhooks, Keychain/token acquisition, Check Run emission, merge,
   queue persistence, daemon behavior or ruleset mutation to this pure compiler stream.
5. Do not add Issues permission. Do not place the App in a bypass list.
6. Do not implement probe 34 in this chain; carry it explicitly into APP-L1.
7. Do not merge runtime PR #80 or this SOW PR from this stream. Remote preservation is not target
   integration.

All design decisions and the only scope fork are durably linked above. There is no unresolved
implementation ambiguity in this handover.
