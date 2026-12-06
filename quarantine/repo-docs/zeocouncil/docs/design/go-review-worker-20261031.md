# Native Go Council review worker

This supersedes the Sovereign execution section of the round-two return. Council's production path is entirely Go.
The Python adapter and Sovereign hook patch have been removed. Existing contracts, falsification receipts, blind
commitments, evaluation, record carrying and signed approval enforcement remain in place. No new module dependency.

## Responsibilities

| Component | Responsibility |
|---|---|
| Council | Immutable review jobs, owner check contracts, required evidence, blind commitments, findings and approval |
| Go review worker | Verify the assigned job/source, prepare an exact Runtime command, reserve once, dispatch or observe, retain a bounded advisory |
| Runtime | Provision/admit the dedicated managed endpoint, authorize the exact dispatch lease, drive Codex/Claude, enforce command lifecycle and retain receipts |
| Pomar / isolated venue | Separate worker identities, filesystem/network boundaries, resource limits, termination and cleanup |
| Messenger | Deliver requests/results/exceptions without a model for ordinary bookkeeping |

The worker uses Runtime's existing API v1: big-endian length-prefixed JSON over its authenticated Unix socket. It uses
`lifecycle.endpoint.list`, `lifecycle.control.list`, `lifecycle.control.issue-admitted` and `lifecycle.control.status`.
There is no second provider launcher, scheduler, interactive UI or conversational memory implementation in Council.
The supervisor invokes the worker; the model must not have access to the supervisor's Runtime socket or state root.

## Agent onboarding and normal flow

Start with `zeocouncil review-worker orient --json` and `zeocouncil help --json`. Both are program-readable. The worker
has five operations: `orient`, `prompt`, `stage`, `prepare`, `run`; `run` dispatches only with `--execute`. A retry of an executed binding observes; it never sends again.

1. Use existing `review-plan` to get two vendor-specific immutable jobs. Vendor capacity waits and notification remain
   unchanged. A sensitive approval cannot silently substitute vendors or degrade to one reviewer.
2. Stage source for each job into a **new** workspace under a private parent:

   ```sh
   zeocouncil review-worker stage --job JOB.json --source /owned/exact-head-checkout --workspace /isolated/review-1
   ```

   Record `snapshot_sha256` from this trusted staging result in the supervisor, outside the model's reach. The worker
   copies Git object bytes, verifies changed/deleted file hashes, refuses links/submodules/Git metadata and retains
   deleted base bytes separately. Limits: 10,000 files, 1 MiB each, 64 MiB total source/deleted content, 2 MiB tree
   listing. Metadata reads have a 10-second bound; one persistent Git object stream handles all bodies with a 60-second bound. Staging does not launch a process for every file. No remote fetch or author-selected command is executed.
3. Runtime/Pomar provisions a **fresh dedicated managed endpoint** whose worktree is that workspace. Export its
   endpoint JSON. Fresh means a new provider session, not a resumed long Council conversation. The supervisor must
   reserve that endpoint exclusively; no other Runtime caller may dispatch work to it during this review.
4. Prepare the command and lease documents, without admitting or executing them:

   ```sh
   zeocouncil review-worker prepare --job JOB.json --endpoint ENDPOINT.json --authority OWNER_DECISION --snapshot-sha256 STAGING_DIGEST --seconds 120 --out /protected/review-preparation
   ```

   This writes `binding.json`, `command.json`, `dispatch-lease.json`. It defaults to 120 seconds, permits 1–300, uses
   zero automatic follow-ups and a deterministic command identity. The dispatch resource hash matches Runtime's
   canonical `LifecycleCommand` encoding; a golden field-order/tag fixture checks this wire requirement.
   Reuse the saved documents. Do not recreate them with new timestamps after a dispatch or uncertain result.
5. Runtime's authorized owner admits that **exact** capability lease, with `max_effects: 1`. Preparation does not
   create authority. The worker cannot admit a lease, provision a provider account, bypass venue isolation or sign.
6. Validate in shadow, then enable dispatch through the qualified owner route:

   ```sh
   zeocouncil review-worker run --job JOB.json --binding /protected/review-preparation/binding.json --state /protected/council-workers --runtime-socket /runtime/service/zeo.sock --contract CONTRACT.json --contract-sha256 CONTRACT_PIN --artifacts /protected/artifacts
   # Same command, with --execute, performs the one admitted dispatch or observes its existing reservation.
   ```

   Shadow validates the binding/owner plan and does not contact Runtime or write state. Execution verifies the pinned
   snapshot and bytes, current endpoint/provider/session/generation/lease fence and no prior endpoint work. The
   shared protected spool claims both endpoint and provider session for that job. All Council workers must use this
   same spool. A nonblocking OS lock serializes transitions; contention retries do not invoke a model.
7. Runtime/Agenda calls the same `run --execute` again while waiting, with ordinary bounded backoff. There is no
   continuously waking Council model. `advisory` and `blocked` are durable terminal worker results. They are never
   approval. The supervisor then collects the required independent executor evidence and uses the existing
   seal/sign/submit flow. Reports contain a concise summary, evidence references and optional structured findings
   and checks. Private reports remain hidden from the other reviewer until both commitments are accepted.

## Durability, authority and limits

A fsynced immutable binding is published **before** the dispatch RPC. If a connection fails or the process crashes,
only `status` for the same command is allowed on retry. A crash before the request was sent can leave a reservation
with no Runtime command; this intentionally requires reconciliation. Never delete the reservation to retry blindly.
A completed result replays without contacting Runtime. Changed bindings, jobs, pins or source manifests refuse.

Results must match command bytes, endpoint generation, lease epoch, provider session and nonempty provider turn.
Unknown Runtime states, oversized/malformed reports, mismatched receipts and follow-up attempts refuse. An expired
waiting command reports `reconcile_required`; an RPC timeout/cancellation is not proof that the model stopped.
Runtime/Pomar must confirm termination and cleanup before releasing/reusing the venue. The worker cannot kill an
arbitrary host process or retire a shared endpoint. Runtime's own `EXPIRED`/`HELD`/`REFUSED` outcomes stay blocked.

The state root, binding, source-manifest digest and contract must be supervisor-owned and invisible/unwritable to
reviewers. Directory permissions and hash checks supplement OS isolation; they do not replace it. A model running
as the supervisor's UID can invalidate those assumptions. Freshness preflight and local claims do not serialize
unrelated privileged Runtime clients: the owner must provision dedicated endpoints and exclude competing callers.
No source content, including an `AGENTS.md` inside reviewed source, grants tool or publication authority.

The report limit is 8 KiB and the initial job limit is 32 KiB. These are byte limits. One Runtime turn can contain
multiple model/tool exchanges. There is **no hard token ceiling** here. Runtime's current command-status wire
contract does not expose reliable per-review token usage, so the result explicitly says `usage_known: false`.
Do not infer token savings from zero findings or from a successful transport test. Use the round-two measurement
plan when Runtime usage receipts are available.

## Small Runtime integration patch

A separate Go-only patch for Runtime travels outside this repository, from the Architect to Runtime's owner.
It makes two narrow additions:

- Outcome prompts explicitly permit the structured `status_report` requested by the instruction. This prevents the
  generic receipt template from contradicting Council's advisory report shape; it grants no extra effect authority.
- `lifecycle.control.list` accepts optional `endpoint_id` to return only that endpoint's history. Empty selection
  preserves current behavior. This keeps unrelated histories out of the worker response. The underlying store scan
  remains linear; it is not claimed to be an indexed lookup.

The Council client still fails closed if an older Runtime returns an oversized history or omits the report. Apply
and qualify this patch through Runtime's owner route. No Runtime repository, installed service or Library return was
silently replaced. No Sovereign patch or Python process remains necessary.

## Qualification

The accompanying logs cover Go compilation/vet, focused race tests, native worker mutation tests and patch replay.
Tests exercise loss after dispatch, recovery without another invocation, shadow without writes, completed replay,
changed plans/bindings, stale sessions/generations/receipts, report limits, private state, source tampering, manifest
pinning, Git staging, exact Runtime framing and cancellation. Provider traffic is simulated; no paid calls occurred.

The Council full gate still requires the repository's mandatory signer sandbox on a supported host. This Linux
host lacks `/usr/bin/dscl`, so signing tests were not run and the wrapper was not bypassed. The Runtime patch applies
cleanly; its full package tests could not compile offline here because the supplied Runtime has no vendor tree and
its existing YAML/TOML dependencies are absent from cache. Tests are included for its own qualified gate.

Before activation, the owner must qualify the actual Runtime socket permissions, exact installed API, isolated
fresh endpoint creation, lease admission, provider output, deadline/cleanup behavior and the full signing gate.
Strict policies remain off. No live deployment, message or approval is performed by this return.

## Routing a message, with no model

`zeocouncil review-route` is the program ingress of cutover step 3 in the round-two design. It reads one `zmsg show --json`
document and answers `zeocouncil.review-route/v1` with `model_calls: 0`:

- A body that is exactly a `zeocouncil.review-packet/v1`, from a seat the lane config lists for that repository and the
  id it pins, whose sender is the packet's author, goes to `review-plan`'s spool (`route: review`).
- A body that is exactly a `zeocouncil.carried-receipt/v1` the carrier accepts is written to `--records` (`route: record`).
- Anything else comes back as `route: exception` with a fixed reason and no message text, and writes nothing.

The document itself is read exactly. A duplicate, case-aliased or non-ASCII key anywhere, or a key that only
case-matches `schema`, `id`, `from` or `body`, is refused (exit 3) before anything is decoded or written: `encoding/json`
keeps the last of two keys and matches keys without case, so either could choose the sender. Messenger's other keys
are allowed.

It never approves, signs, sends or acknowledges, and a retried delivery writes nothing new. The sender's name is what
Messenger reports, so this is only as strong as the caller's identity at Messenger. What calls it for each new message
is the supervisor's job and is not built here: until then ordinary mail still wakes a session.
