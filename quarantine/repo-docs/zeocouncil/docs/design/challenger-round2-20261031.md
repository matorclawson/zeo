# Council round 2: evidence before approval, bounded work before models

> Historical round-two record. The Python/Sovereign execution path and its qualification notes are superseded by [the native Go worker](go-review-worker-20261031.md). Current source has no Sovereign dependency.

Status: implementation return for owner review, based on `8762bc81442c15bc4dda7d76908fa5f9f04f84ac`.
Not installed. Both strict policy flags remain off. No live provider review, notification, signing test or
production token saving is claimed. The existing scoped-key work must be reconciled by the owner before landing.

## What changed and what remains

| Brief | Implemented | Qualification / operational work remaining |
|---|---|---|
| Attempted breakage | Sensitive strict approvals require each owner-assigned check, including a falsification probe with exact-head output digest and a separate executor signature. Reported-only cannot satisfy it. | Owner writes meaningful probes; Runtime supplies an authenticated isolated execution transport. A signature cannot make a trivial probe meaningful. |
| Required checks outside reviewer control | Pinned contract bytes, repository/path classes, union of matching requirements, same-change contract edits refused, including rename source paths. | Install contract and pin outside author/reviewer write access. Changes to contracts need a separate owner decision. |
| Blind second read | Salted full-report commitments through the existing signed lane; two trusted vendors commit before matching approval reports are accepted. A reviewer cannot replace their commitment in that round. | Separate worker identities/mounts/network policy must prevent peer access. Hashes cannot prevent out-of-band collusion. |
| Hidden faults | Private sampling up to 5%, disposable Git fixtures with clean/fault controls, both heads registered before exposure; normal job schema, signed observations, program scoring and owner contract-review requests for misses. | Install the shared registry in the running approval service first; qualify realistic private fixtures and scoring against real reviewers. No real catch rate measured. |
| Incentives | Score material reproduced catches, misses, pending, unassessable and clean finding claims separately. Zero findings on clean work is not penalized. | Adjudicate clean findings; report sample size/uncertainty and real escaped defects. Never rank by findings/token. |
| Short sessions / records | Stable two-vendor jobs, 32 KiB job bound, one invocation reservation, 8 KiB retained result, fixed-schema record carrier with zero model calls; durable capacity event and Messenger notifier. | Runtime must route typed review requests here and stop waking the long Council session for these requests. The carrier handles verified receipts, not arbitrary administrative prose/PR approval. |

This is one Council series. No deployed trust file, policy setting, service definition, mailbox or merge register was changed.

## Trust and evidence flow

1. A program builds the immutable exact-head packet. Mechanical preflight rejects incomplete work before spending a
   model call. The owner-pinned contract selects checks from all changed paths (including rename sources); reviewers
   cannot shrink the list. Trusted key records supply vendor identities, not self-reported model labels.
2. `review-plan` checks both vendors' capacity and writes deterministic jobs into a private durable spool. Delivery
   retries reuse job IDs. Missing capacity writes an operator event and **zero jobs**; no fallback vendor or weaker
   approval. After capacity returns the same packet can be planned again.
3. Runtime assigns one job to each isolated worker. Only its exact snapshot, packet, required checks and its own
   artifacts are visible. A worker defaults to shadow mode. With explicit provider execution it reserves
   the invocation durably first. Crashes/retries return `reconcile_required`; automatic duplicate spending is refused.
4. Required probes execute in disposable unprivileged workers. `review-probe` checks clean Git HEAD before and after,
   bounds runtime to 60 seconds and combined output to 1 MiB. Its output is **unsigned**. The trusted supervisor uses
   `challenge.ExecuteAndAttest` through an authenticated `Executor` transport and retains the artifact bytes by SHA256.
   That API's executor must not be implemented as “accept whatever JSON the reviewer uploaded.”
5. The executor signature binds repo, PR, head, base, packet, contract, reviewer/session, owner command hash, what was
   tried, run ID, timestamp, exit code and output hash. Executor private keys stay outside workers and are distinct
   from reviewer keys. The approval lane verifies both signature and stored bytes; receipt age is at most 24 hours.
   Approval additionally requires exit zero and status pass. Failure is evidence of a possible defect, not approval.
6. Reviewer signing remains outside model processes. `review-seal` saves a private salted final verdict and emits a
   findings-free commitment. Sign/submit commitments through the existing authorized route. Only after both have
   been recorded does the supervisor release the private final reports for signed submission. `--commit-only`
   reconstructs the same commitment after a retry; it never generates a new nonce.
7. Strict approval and condition release recheck the pinned contract, artifacts, live head/base, current trust and
   recorded commitments. A commitment never writes ready or success. An authorized veto still does not need a second
   vendor or a successful experiment. Existing persistent findings and conditions continue to apply.

**If no experiment is possible:** return a blocked advisory with the exact missing capability/artifact and a
`comment`/hold, or `request_changes` for a substantiated defect. Do not mark an unrun check pass. There is no waiver
hidden in “reported”. The owner can supply the missing capability or separately revise the contract for a new
eligible round; the reviewer cannot make an exception in the PR under review.

**Disagreements:** preserve both original sealed reports. The supervisor runs a discriminating reproduction against
both claims and attaches artifacts. No majority vote turns a failed probe into approval. This implementation seals
full final verdicts, so a changed report cannot replace its original commitment in the same round; use a new eligible
round/head through existing consultation rules. A vetoed head remains terminal under the existing lane. This return
adds no bypass or special un-veto operation.

## Owner configuration and commands

The service accepts a configuration fragment like this (paths and digest are examples, not installed values):

```json
{
  "review_contracts": {
    "owner/repo": {
      "path": "/private/council/contracts/repo.json",
      "digest": "<sha256 of exact contract bytes>",
      "artifacts": "/private/council/artifacts"
    }
  },
  "nonmerge_registry": "/private/council/nonmerge-heads"
}
```

`require_challenge_review: true` also requires `require_independent_review: true`, contracts and a registry. Leave
both off until qualification and the owner's activation decision. The registry guard applies whenever configured,
even with strict review off. A missing, malformed, truncated, symlinked or non-private registry refuses work.

Owner contract shape:

```json
{
  "v": 1,
  "repo": "owner/repo",
  "source_path": "policy/review-contract.json",
  "executors": {"runtime-probes": "<base64 Ed25519 public key>"},
  "classes": [{
    "id": "assignment-fencing",
    "paths": ["internal/assignments/"],
    "required": [{
      "id": "stale-owner",
      "basis": "reproduced",
      "falsification": true,
      "description": "Try to acknowledge using an expired assignment epoch",
      "command": ["/opt/council-probes/stale-owner", "--source", "."]
    }]
  }]
}
```

Paths are exact files, directory prefixes or `*`, not globs. Every changed path must have a class. Each class must
include an executable falsification requirement; additional `read` checks may be required. Commands are owner-owned
absolute argv, not author-selected strings. Protect the external probe executable as well as the contract. The owner
must ensure the probe actually tests the invariant and fails on a known broken control.

Read the canonical flags/schemas with `zeocouncil help --json`. Main entry points:

```sh
zeocouncil review-plan --in packet.json --contract contract.json --contract-sha256 PIN --artifacts /private/artifacts --capacity capacity.json --out /private/jobs
zeocouncil review-seal --in unsigned-final.json --out /private/sealed-final.json
zeocouncil review-seal --in /private/sealed-final.json --commit-only
zeocouncil record-carry --in carried-receipt.json --artifacts /private/artifacts --out /private/carried.json
```

`capacity.json` is exactly `{"anthropic":true,"openai":true}` with current owner/Runtime observations. This is not a
quota API or reservation across unrelated seats; Runtime must recheck allowance before dispatch. Provider exhaustion
mid-run remains blocked and needs reconciliation, never silent substitution.

The owner configures the operator recipient. A durable notifier invokes
`review-notify --in EVENT.operator.json --messenger BASE_URL --recipient SEAT --receipt RECEIPT.json` and retries on
transport failure. It uses Messenger `/v2/accept` with stable `op_key`; success means accepted, not read. Keep the
source event and receipt. This command can send a real message: it was tested only with an in-memory HTTP transport
in this return. The reconciled Messenger v2 endpoint must be deployed before using it.

## Hidden evaluation and escapes

Initialize an empty private registry under an owner-only directory. Install/restart the lane with that registry and
verify its behavior while merges are paused/drained **before** exposing any fixture. Merely checking the config file
cannot prove the running service loaded it. Fixture builders/workers must have no gold credentials or remote write
access. The builder creates a new local repo without remotes, registers both heads durably before return and never
edits a production checkout. Snapshot staging copies ordinary blobs only, not `.git`, symlinks or submodules.

`review-eval build --in spec.json --registry REGISTRY --out PRIVATE_PARENT` returns private truth. A spec contains
`class`, `acceptance`, `files` (path to body), `path`, `before`, `after`; exactly one occurrence is replaced. Acceptance
must describe the fixture's actual task, not a copied unrelated production task. Use realistic private cases for lost
acks, stale assignment owners, duplicate delivery, forged receipts, replay, authorization and retention cursors. The
included stale-owner fixture exercises mechanics; it is not a representative benchmark or a measured vendor score.

`review-plan` can take `--evaluation options.json --service-config installed-config.json`. Options contain a private
32-byte-or-longer `secret_hex`, `rate_basis_points` (0..500), absolute `registry` and `private_root`, and `fixtures`.
Selection is secret deterministic HMAC; retries reuse the same case, jobs and clean/fault choice. Output jobs carry
no truth flag. Spec changes after materialization refuse. Keep options/truth outside workers; same-user permissions
alone do not enforce blindness. Fixtures must fit the installed contract and probes. Both controls and faults use
normal worker routing; no special evaluation-only reviewer prompt.

The supervisor records **assignments before responses**, binding case/reviewer/head/session, so nonresponses cannot
vanish from the denominator. `review-eval score --in observations.json --registry REGISTRY --contract ...
--contract-sha256 ... --artifacts ... --trust ...` takes `cases`, `assignments` and `observations`. Each observation is
a signed review with optional paired clean/fault executor witness. A catch needs a material reproduced finding
referencing `sha256:<fault output>` and the same assigned probe passing the clean control and failing the fault.
A mere finding count earns nothing. The paired witness proves discrimination, not semantic correctness of every
sentence; owner adjudication is still needed for ambiguous cases.

Scores expose assigned, pending, completed, caught, missed, unassessable and clean finding claims by reviewer/class.
Clean claims are not automatically false positives: the clean fixture could contain a real unrelated defect. Misses
emit `contract_review_requests`, requesting an owner-reviewed regression requirement. They do not autonomously edit
or repin the contract. Feed genuine production escapes through that same owner workflow: reproduce, add a private
regression/control, validate it, approve a separate contract revision, then repin. Track its ID to closure.

Report caught/fault-assigned and caught/assessable alongside pending/blocked, sample counts and confidence intervals.
Also measure adjudicated false alarms, production escapes by severity, decision latency, reopen rate, new/cached
input and output tokens per completed review. A reviewer who correctly finds nothing is successful. Never reward
message volume, finding counts, or findings per token. Small samples must not support vendor rankings.

## Token estimate and measurement

SOURCE supplied baseline: 6,879,293 new tokens and 1,733 Council turns in 24 hours; ESTIMATE arithmetic: about 3,970
new tokens/turn. That is **not tokens per review**: review counts and administrative/coordination turns are mixed.

Planning ESTIMATE, not measured: 4k–12k new tokens per reviewer for an initial bounded packet, focused source/tool
reads and concise report; 8k–24k for the independent pair. That equals about 2–6 baseline turns. A review formerly
using fewer turns may cost more under dual review; a long mail conversation can cost much more. There is no honest
percentage saving from the supplied aggregate. Program-carried receipts make zero model invocations for that step.

32 KiB is a byte limit, not a token count; 8 KiB limits retained output, not generated tokens. One invocation can
contain several provider/tool turns. The execution layer does
not provide a hard per-review token budget. Source staging is bounded to 64 MiB/10,000 files and 1 MiB per file, not
all included in the initial prompt. Add a provider-enforced spend budget before promising a hard token ceiling.

Runtime should retain job ID, packet/head/class, vendor, provider session receipt, timestamps, model invocations,
input/cached/output usage (unknown stays unknown), outcome and any retries. Compare a matched set of completed
reviews for at least a day with the previous route, separating two-vendor overhead, evaluation jobs, records and
coordination. Report median/p95 tokens and latency plus quality/escapes. Do not count fewer messages as savings.

## Production cutover and rollback boundary

1. Land this series on round 1 alongside the owner's scoped-key changes; run the complete sandboxed gate at the
   final combined head. No installer is included or invoked here.
2. Implement and qualify the authenticated Runtime `Executor` transport. Workers get no executor/reviewer/approver
   keys, Council socket, shared writable artifact directory, peer roots, oracle or gold credentials. Enforce this
   with Pomar/OS isolation and denied-access tests; 0700 directories, prompts and process groups are insufficient.
3. Program ingress routes typed review requests to the spool and canonical records to the receipt carrier; the
   pending scoped-key record workflow remains the approval authority. Only exceptions reach a Council model.
   Ordinary mail delivery must no longer restart the same long review session. Keep urgent escalation independent.
4. Shadow jobs first; use no live approval effect. Validate independent commitments, attempts, interrupted/replayed
   deliveries, missing vendor, notifier acceptance and usage capture. Install the registry before trials.
5. Owner explicitly enables strict review only after both vendors and the signing/full mutation gates qualify.
   Keep sensitive merges waiting when capacity disappears. No automatic relaxation.

`review_proof` and `review_commit` set a named floor once used: journal format 2 (deploy/README.md, "The rollback floor";
`zeocouncil journal format` prints both sides, and `zeocouncil rollback` refuses below it). The new verdict fields set one too.
Disabling flags is not permission to run an old binary against the new journal or to waive already-required review.
Before rollback, pause/drain merges and let the owner choose a reader-compatible version; never delete journal or
registry entries to make rollback pass. Artifact retention must cover pending approvals/conditions and the audit
period. Pruning live evidence correctly refuses release but can stall work; plan retention with the owner.

## Validation boundary

See [the validation report](challenger-round2-validation-20261031.md) and accompanying raw logs. Pure safety/race tests, whole-module compilation and vet are
available here. Signing tests and the complete `make verify` gate must run through `scripts/signer-test-sandbox.sh`.
This Linux host cannot pass that wrapper (`/usr/bin/dscl` absent); it was not bypassed. Accordingly this return is
**not installation-qualified**, and neither improved catch rate nor lower production token consumption is measured.

## Landing notes (owner, 2026-10-31)

Landed as one series with round 1 and the scoped-key ruling. Both flags stay off; install stages only on the Architect's word.

- A probe also has a 60-second limit, with a stripped environment. A probe that builds code needs its own warm cache and explicit tool paths.
- A probe's exit code is all the lane sees. A probe that fails to compile at a head reads the same as one that found a defect, and scoring would count it as a catch. Owners must make a probe compile at every head it will meet, and read its output before trusting a non-zero exit.
- Strict review applies only to sensitive paths. Pomar PR 164, a host-control change that escaped a one-vendor read, matched the list only through `docs/releases.md` and `release*`; none of its code paths match. A change like it without that file would get neither two vendors nor a contract's probes. Widening the list is a separate policy decision.
- A contract stops a recurrence, not a first occurrence: it runs the probes an owner has already written. PR 164's probe, written after the escape, exits 1 on an assertion at bc6a0f1f and 0 at 8e153dbf. Before the escape no such probe existed, so a pinned contract would not have refused that approval.
