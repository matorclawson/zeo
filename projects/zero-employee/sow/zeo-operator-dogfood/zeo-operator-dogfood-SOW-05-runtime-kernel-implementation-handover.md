---
sow: zeo-operator-dogfood
n: 5
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
incarnation: fa7f6ee2
resume_cost: 3
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-operator-dogfood-implementation-20260906
branch: principal/zap3/zeo-operator-dogfood-implementation-20260906
last_host: matormini-01.local
last_head_work_repo: 87023bbb8fc4d40c4b6261049a54dd074a2a58f3
requested_by: zeo-operator-dogfood#4
supersedes: 4
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: zero-employee PR 83 is remote-preserved at exact head 87023bbb8fc4d40c4b6261049a54dd074a2a58f3 and awaits independent review; native app review, browser authorization, and live dogfood remain unimplemented
next_three_acts:
- review zero-employee PR 83 at exact remote head and integrate only after required checks and independent approval
- implement the native SwiftUI review surface plus runtime-initiated browser authorization without moving credentials into the app
- run one real meeting-derived document change through Zeo and reconcile its one pull-request receipt
ledger:
- claim: governed-document-change-runtime-kernel
  state: HELD
  commit: zero-employee@87023bbb8fc4d40c4b6261049a54dd074a2a58f3
  check: make verify passed with 1156 Python tests, one documented skip, distribution verification, and all Go packages; zero-employee PR 83 preserves the exact head remotely
---

# SOW-05: Runtime kernel implementation handover

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

The Operator merged dogfood SOW-04 and directed implementation while Master and Sparring
were unavailable. This revision records the remote implementation candidate and its honest
remaining gates. It does not claim the first-consumer proof complete.

## Durable implementation candidate

- Work repository PR: [zero-employee #83](https://github.com/rodriveracom/zero-employee/pull/83)
- Exact remote head: `87023bbb8fc4d40c4b6261049a54dd074a2a58f3`
- Base at construction: `8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef`
- State at filing: remote-preserved, Python and Zeo hosted checks green, Go and macOS
  hosted checks still running, required independent review absent, merge blocked

The branch contains the runtime kernel for an immutable, meeting-derived document change.
It adds no destination, terminal surface, Today view, Organization view, or generic generated-
UI grammar.

## What is implemented

1. A confirmed meeting action can mint one immutable proposed document change bound to its
   organization, project, repository, target path, destination branch, source-evidence digest,
   target-baseline digest, proposed-content digest, preview digest, and exact consequence.
2. Review validity follows the bytes shown to the Operator. Unrelated base movement is recorded
   and may continue; changed target bytes or changed proposed bytes withdraw the action and
   require review again.
3. Voice and text confirmation exercise the same effect identity. Voice recognition alone is
   insufficient: the consequence must be presented and read back, followed by explicit
   confirmation. A misheard action refuses execution.
4. A requested revision supersedes the old proposal and receives new proposal, authorization,
   effect, and idempotency identities. The runtime exposes the semantic revision action with
   contextual ordinary labels rather than a GitHub-specific component.
5. The delivery path persists immutable intent before touching GitHub, observes remote state
   before every effect, marks the pull-request submission boundary before the provider call,
   and becomes observation-only after an uncertain response. Lost provider responses reconcile
   the existing pull request without repeating the POST.
6. The GitHub provider creates a deterministic effect branch, writes only the reviewed path,
   verifies the resulting commit has exactly one parent equal to the reviewed base, and refuses
   a colliding branch or mismatched head. The durable receipt binds effect identity, reviewed
   digests, head SHA, pull-request identity, provider acknowledgement, and reconciliation state.
7. Production credential use is constrained to an exact repository and the two required GitHub
   App permissions. The private key is loaded from Keychain, the installation token is scoped
   and memory-only, and the Swift app receives no provider credential.
8. A versioned JSON Schema now covers proposal, authorization, submission, and receipt. Sanitized
   fixtures validate against the schema and decode into the actual Go request types.
9. The same-user Unix-domain-socket fixture now exercises confirmed meeting action → proposal →
   voice authorization → current Operator binding → submission → one durable pull-request
   receipt through the real coordinator boundary.

## Behavioral evidence

- Focused `go test ./internal/meetings ./internal/delivery ./internal/service` passed after the
  final protocol correction.
- `make verify` passed at the exact candidate: 1,156 Python tests passed, one documented
  structurally-covered test skipped, isolated wheel and source-distribution installation passed,
  and every Go package passed including meetings, delivery, and service.
- The repository pre-push hook independently reran the Python suite before the remote ref was
  observed at the exact candidate head.
- Provider tests inject a lost pull-request response and prove one ref creation, one content
  write, one pull-request creation, and an observation-only retry.
- Receipt privacy tests refuse transcript, participant, quotation, and meeting-title material
  from the provider receipt.

These are computational instruments. They do not substitute for the native render, spoken run,
or live provider effect required by SOW-04.

## Honest remaining gates

1. **Independent review and integration.** PR #83 is not merged. Master or a restored reviewer
   must inspect the exact remote head rather than this summary, wait for every required check,
   and preserve branch protection.
2. **Native decision surface.** The product registry still marks `zeo-app` as planned. No SwiftUI
   surface yet displays the observed decision, proposed change, consequence, Submit for review,
   Request changes, or Not now actions over this runtime contract.
3. **Runtime-initiated browser authorization.** The candidate securely consumes an already
   configured GitHub App identity and Keychain secret, but it does not yet initiate OAuth or a
   device flow, open the system browser, store a newly obtained credential, and resume the same
   pending review without terminal or GitHub CLI use.
4. **Attestation and metrics.** The bounded information-only packet-completion attestation and
   raw first-run evidence counters are not implemented.
5. **Live dogfood.** No real private meeting has yet produced the `app/README.md` proposal, spoken
   confirmation, live GitHub pull request, and matching runtime receipt through Zeo. Therefore
   no claim of zero terminal coordination or first-consumer success is made.

The secure preconfigured-profile path is not presented as completion of the browser checkpoint.
The service-level fake provider is not presented as a real GitHub effect. The planned app target
is not presented as a running native surface.

## Sequencing correction

SOW-03 provisionally assigned identity 05 to existing-attempt diagnostic attachment. SOW-04
remained an executable handover rather than a completion record, so this implementation receipt
must occupy the chain's next immutable identity. The previously named successors move forward
one number; their scope and terminal fence do not change. This is append-only numbering, not a
scope reduction.

## Resume pointer

First, review and integrate zero-employee PR #83 at its exact accepted head. Then implement the
native change-review surface and runtime-initiated browser authorization against the published
schema. Finally, run the private meeting-derived documentation change end to end and file the
one live PR plus matching runtime receipt. Do not begin terminal rendering or organizational
navigation before this proof closes.

All decisions and ruling requests from this implementation session are filed in the SOW chain:
yes.
