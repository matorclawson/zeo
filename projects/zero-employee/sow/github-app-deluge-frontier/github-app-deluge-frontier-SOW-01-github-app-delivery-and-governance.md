---
sow: github-app-deluge-frontier
n: 1
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: "The live GitHub App, delivery, corpus, mailbox and lifecycle bytes are mapped at exact remote cutoffs; prerequisite PR lineage is stated without double-merge risk; and the smallest four post-restoration streams and their must-NOTs are durable for Master sequencing"
restaufwand: "Master integrates the accepted prerequisite heads through fresh exact-head review, completes LCA-P1B and LCA-P1C, then charters the four sequenced streams; no implementation is owned by this finding"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "operator directive 2026-09-06"
last_head_sow_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
---

# GitHub App delivery and governance-deluge frontier — exact-byte finding

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Outcome

APP-V0 has real provider hands, but APP-LIVE0 does not exist. The runtime can consume a fully
constructed transaction, mint a repository-scoped GitHub App installation token, publish and
re-fetch exact-head checks, submit one SHA-fenced merge, reconcile ambiguity without blind retry,
and certify protected-main containment. It cannot discover candidates, compile transactions,
persist a repository delivery queue, ingest provider events, close organizational packets, or
converge local branches and worktrees.

The document and mailbox planes are likewise split. Python owns corpus intake, promotion, board and
relay mechanics. Go owns managed endpoints, provider injection, receipt admission, context
observation, rotation and supervision. No production organizational ledger joins those mechanisms
to content-addressed artifact state and autonomous GitHub delivery.

This is a read-only frontier finding. It grants no implementation, merge, App installation,
credential, ruleset, webhook, provider, lifecycle, workspace or cleanup effect.

## 2. Fresh cutoff and measured load

All moving facts in this section were re-read at `2026-09-06T15:51:29Z`:

| Fact | Exact observation |
|---|---|
| org protected main | `e32012b1c51220c1dabaa4547b3a4f362d7f8494` from `git ls-remote origin refs/heads/main` |
| runtime protected main | `bffe47fb46f3f1e81bc77641fa075fe97508f5ec` from `git ls-remote` against `rodriveracom/zero-employee` |
| open org PRs | 14 |
| open runtime PRs | 4 |
| board | 337 streams across 11 projects; 85 paused; 2 externally blocked; 3 dark; 231 resting; 18 working tails, including this newly created chain |
| registered worktrees | 134 org and 59 runtime; the org count includes this isolated authoring worktree and both counts may include concurrent actors |

Counts are navigation at the named cutoff, never stable authority. RULING-404 and RULING-364 bind
this finding: a prior green read is not evidence after its input moves. RULING-426 binds every
absence claim here to the advertised remote heads above. RULING-391 keeps remote preservation
orthogonal to integration.

## 3. Exact component and gap map

### 3.1 GitHub App authentication, installation and event surface

Current runtime main contains the following implemented parts:

- `packaging/github-app/manifest.json` defines private App `ZEO Delivery Controller` with only
  `checks: write`, `contents: write` and `pull_requests: write`; `hook_attributes.active` is false
  and `default_events` is empty.
- `internal/delivery/app_auth.go`, `github_client.go` and `secret_source.go` implement App JWT,
  Keychain private-key retrieval, installation-token exchange, exact repository and permission
  down-scope, controlled diagnostics and credential non-persistence.
- `packaging/github-app/README.md` remains an implementation fixture. Registration, selected-repo
  installation, key creation/import and ruleset changes remain Operator credential/settings acts.
- A read-only `make app-v0-daemon-status` at the cutoff returned exactly
  `{"installed":false,"loaded":false,"running":false}`. The only matching runtime process was the
  preserved synthetic lifecycle canary PID `11318`, not an APP-V0 production service.

The gap is exact: there is no webhook receiver, signature verification, delivery-ID replay ledger,
event normalization, poll cursor or provider-event ingestion. This is not accidental drift in the
manifest; webhook delivery is deliberately disabled today. It must not be described as live.

### 3.2 PR review, authority and merge lifecycle

Implemented on runtime main:

- `internal/governance/session.go` binds repository, branch, base, head and distinct author/reviewer
  instances and GitHub logins.
- `internal/governance/review.go` normalizes provider review evidence and refuses non-approval,
  self-review, stale head and superseded review.
- `internal/governance/authorization.go`, `prepare_merge.go`, `postmerge.go` and `store.go` bind and
  atomically persist policy, Git state, review, merger, short-lived settings observation,
  authorization and post-merge certification.
- `internal/delivery/authority.go`, `checks.go`, `github_client.go`, `effect.go` and
  `cmd/zeo/delivery.go` re-observe base, identities, paths, checks and advertised ref; publish the
  two App checks; durably mark the submission boundary; perform one exact-head merge; reconcile an
  ambiguous result observation-only; and persist the Unit 2C post-merge record.

Unimplemented:

- no `DeliveryCandidateRecord`, deterministic candidate compiler or generation digest;
- no automatic discovery from SOW/decision state, exact-head verdict, lease, authorization and CI;
- no actual merge-base and provider-policy generation record before review;
- no review-dismissal, last-push-approval or unattributed-change invalidation feed;
- no restart-durable one-queue-per-repository/target controller;
- no packet closure or exception-only attention loop; and
- no APP-LIVE0 type, command or daemon path anywhere in runtime main.

`internal/reconcile/queue.go` is a useful in-memory keyed worker queue whose handler re-reads ground,
but its pending/running/dirty/attempt state is memory-only. It is not the durable delivery queue
APP-LIVE0 requires.

### 3.3 Document classification, intake and promotion

Implemented:

- `src/zero_employee/intake_authoring.py` supplies intake creation, schema grading, mission/context,
  grounded proposal, atomic SOW creation and promotion; the propose/promote path is lines 950–1218
  at the cutoff.
- `src/zero_employee/core.py` supplies governed-genre grading, board/triage, chain-tail ordering,
  collision checks, branch classification and open-intake projection.
- `internal/migrate/inspect.go` enumerates recognized and unknown governance artifacts, records
  unknown paths and binds source digests without silently interpreting them.

Unimplemented:

- no governed-artifact policy manifest consumed by all tools;
- no `zeo artifact status`, `zeo artifact publish`, `PublicationReceipt` or `PublicationBatch`;
- no all-worktree artifact sweep or completion refusal on stranded owned artifacts; and
- no bounded transport batch that preserves each document's independent author, digest, review and
  authority while feeding one delivery candidate.

The historical semantic classifier is not an authority-grade replacement. The archive evidence
records a two-pass CANNOT-GRADE band measured 19/19 false-positive and a later prompt experiment
with zero abstentions across 63 pass-level classifications. Deterministic path, schema, state and
content-address checks remain the admission ground; model classification may route attention only.

### 3.4 Native mailbox and managed seats

Implemented:

- `src/zero_employee/relay.py` stores atomic instance/message files with queued, delivered, acked and
  dead states; `src/zero_employee/runtimes/codex.py` injects queued messages with `codex exec resume`.
- Go `internal/lifecycle` supplies binding-fenced endpoints, provider injection/polling, receipts,
  context observation, handover, rotation and supervision.
- `internal/lifecycle/supervision.go` can issue a Principal status turn, fan the returned report to
  exact peer endpoint IDs, wait for their completion and observe context.

Unimplemented conjunction:

- Python relay `artifact_refs` are plain strings, not repository/path/commit/blob/ref proofs;
- Python relay has no organization/project/binding-epoch recipient fence;
- Go supervision accepts a valid JSON status report but has no controlled claim kinds,
  `delta_class`, verified artifact references, native inbox/consume ledger or GitHub Issue backend;
- delivery, relay, corpus artifact and lifecycle records therefore cannot close one another; and
- LCA-P1B/C production enrollment remains the prerequisite for treating seat endpoints as live.

## 4. Exact prerequisite PR lineage and disposition

Provider `REVIEW_REQUIRED`, `BEHIND` or `BLOCKED` remains navigation, not the organizational verdict.
Every changed head requires fresh exact-head review under RULING-421; no actor may rebase an accepted
head and call the prior review current.

### Runtime

- PR #74 accepted LCA-P1A head: `f7ad850d1416ef75c4326d0cb20e826fbda47c2a`.
- PR #77 current head at the cutoff: `c70de3931a16273e64e5c0f7b5f4a0d0857a10fa`.
- `git merge-base --is-ancestor f7ad850d1416ef75c4326d0cb20e826fbda47c2a
  c70de3931a16273e64e5c0f7b5f4a0d0857a10fa` exited zero. PR #77 contains PR #74's accepted head.
- Therefore **PR #77 supersedes PR #74 as the integration candidate. They must not both be
  merged.** Integrating #74 separately would duplicate the lineage and create a second moving
  review boundary. At the cutoff, #77's newest P0 repair still required independent exact-head
  review; no earlier acceptance is silently extended to `c70de393...`.

### Org lifecycle records

- PR #549 head `7731236a466dd86adadaa415bc4b8bae8e53efa0` preserves the append-only LCA-P1A repair/preflight
  chain.
- PR #556 head `6eca67916f80f002992a36f53ae82b0611e6af71` preserves the current bootstrap-repair SOW-01/SOW-02
  chain and binds runtime `c70de393...` as HELD for exact-head re-review.

### Accepted corpus-tooling heads

- Runtime PR #75 head `6e0856c45b219279c6793fb47878f901e9cc259c` is accepted for integration: full append-only cold-start
  continuation, collision refusal and fail-closed remote evidence.
- Org PR #544 head `2956d6c1d86dfa37db8a650482c072bcb43dcace` is accepted for integration: mandated root
  `make verify`, doctrine checks and synchronized cold-start skills.
- Their exact Principal acceptance is issue #224 comment `5560240498`. They remain unmerged and
  require Master-owned fresh-base integration and independent review of any changed head.

RULING-363 binds the push/integration boundary: a branch carries every commit beneath it. The
integration seat enumerates lineage and changed paths before push or merge; it never infers scope
from the PR title.

## 5. Dependency on LCA-P1A, LCA-P1B and LCA-P1C

```text
accepted cold-start/org gate heads #75 + #544
  -> exact-head review and integration of #77 lineage, with #74 not separately merged
  -> preserve org lifecycle chains #549 + #556
  -> LCA-P1B exact real triad enrollment + immutable ten-minute supervision
  -> LCA-P1C managed Master/Sparring return + one real rotation to successor activity
  -> restored independent Master/Sparring execution and review pair
  -> APP-LIVE0A -> APP-LIVE0B/C -> native mailbox -> artifact publication
```

APP-LIVE0 implementation and every live GitHub effect remain downstream of LCA-P1C. Read-only
design may be prepared earlier, but a missing independent review pair is not replaced by provider
checks or Principal self-review.

## 6. Smallest four executable streams after managed return

### Stream 1 — APP-LIVE0A deterministic candidate admission

Consume governed packet/SOW state, exact-head independent review, path lease, authorization, CI
and provider-policy evidence. Emit one versioned, content-addressed `DeliveryCandidateRecord` and
byte-stable APP-V0 transaction. Add read-only polling discovery, actual merge-base/current-target
checks, changed-path digest, policy generation, dismissal invalidation, last-push/unattributed-change
refusals and duplicate-authority refusal. GitHub mutation is unreachable in this stream.

Acceptance: replay over unchanged ground produces identical bytes; every stale, missing, ambiguous
or conflicting predicate refuses before App token exchange or provider mutation.

### Stream 2 — APP-LIVE0B/C durable controller and sacrificial canary

Persist one serialized queue per repository/target, reconstruct work from durable observations
after restart, re-evaluate the candidate at queue head, invoke APP-V0 once, reconcile ambiguity,
certify protected main and close the organizational packet. Then perform one sacrificial
documentation canary and the explicit App-bound required-context ceremony.

Acceptance: one eligible queued PR completes without Operator transaction construction or merge
action; only an exception reaches the Operator. The credential and settings ceremony remains the
Operator's precise checkpoint, not recurring labor.

### Stream 3 — MG-A/B/F native mailbox and artifact-backed coordination

Add the Go organizational-message ledger, exact organization/project/binding/epoch recipients,
controlled claim kinds, `delta_class`, content-addressed artifact references, inbox/consume state,
lifecycle injection and restart reconciliation. Project through a backend interface only after the
provider identity and permissions are separately accepted.

Acceptance: one material claim cannot advance without remote-preserved artifact bytes plus an
admitted message; one exact peer consumes it through the managed endpoint; restart duplicates
neither message nor projection.

### Stream 4 — AG1–AG7 governed artifact finalizer and bounded publication

Implement the closed artifact policy, read-only all-worktree status, narrow idempotent publication,
turn-completion refusal, external sweep and bounded `PublicationBatch`. Feed accepted batches into
APP-LIVE0 rather than creating one reporting PR per observation. Preserve independent author,
authority, review, path and digest for every batched document.

Acceptance: an owned governed artifact cannot be reported complete below `REMOTE_PRESERVED`; a
bounded batch deterministically creates one candidate without collapsing document authority; a
foreign stranded artifact raises a finding but is never auto-pushed or rewritten.

APP-V1 workspace convergence follows these four as a separately authorized effect program. It
consumes `DeliveryCertified`, proves ownership and unique-byte preservation, and retires one
positive resource per receipt.

## 7. Binding must-NOTs

1. **Webhook must-NOT:** do not enable webhooks or subscribe to events by merely editing the App
   manifest. A future receiver requires reviewed signature verification, delivery-ID replay
   protection, bounded payloads, loss recovery and reconciliation. Webhooks are wake hints, never
   authority or ground truth; exhaustive polling/reconciliation remains the correctness path.
2. **Classifier must-NOT:** do not use the falsified model classifier to admit, migrate, publish,
   merge, delete or close documents. It may route attention only; deterministic path/schema/state
   and exact-byte evidence decide effects.
3. **Issues-permission must-NOT:** do not silently add Issues permission to the least-privilege
   delivery App. Native-message projection needs a separate ruled projector identity or an explicit
   permission amendment with threat model and canary. Actor personal tokens are not the fallback.
4. **Workspace-convergence must-NOT:** do not delete branches or worktrees in APP-V0/APP-LIVE0 merge
   transactions, bulk-clean by name/age, use forced retirement, or treat `merged=true` as local
   custody proof. APP-V1 is separately fenced and uncertainty preserves bytes.
5. Do not manufacture review, lease, Principal release, merge authority or packet closure from
   GitHub labels, comments, provider approval aggregates, checks or App identity.
6. Do not operate two delivery queues for one protected target, blind-retry an ambiguous provider
   effect, place the App in a bypass list, or loosen rulesets to clear backlog.
7. Do not equate the unseen Operator-described priority-one brief with Brief 93; absent bytes remain
   absent under RULING-426.

## 8. Handover

This FINDING is complete when its exact bytes are remotely preserved for Master and Sparring. It
does not self-charter any implementation. Master first integrates the accepted prerequisite heads,
completes LCA-P1B/C and then sequences the four streams one at a time unless a separately chartered
executor and disjoint lease make concurrency real.

RULING-007 authorizes remote preservation of this stream-owned SOW; it does not authorize product
code, integration, review, settings or provider effects. All decisions and ruling requests from
this session are durably filed: no new ruling or design decision was made; this artifact preserves
the read-only findings and requested sequence.
