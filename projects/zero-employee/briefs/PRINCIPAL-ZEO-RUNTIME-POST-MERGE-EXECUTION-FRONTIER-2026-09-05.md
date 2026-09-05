---
genre: principal-disposition
project: zero-employee
scope: "zeo-runtime:production-lifecycle-enrollment; delivery:app-live0; dogfood:meeting-to-department; product:zeo-app; ci:measurement"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator direction to preserve the post-merge status and next execution sequence in canonical org bytes. This brief selects the next review frontier; it grants no production actor launch, seat cutover, GitHub settings change, credential ceremony, external provider effect, or merge authority."
correlation_id: corr_zeo_runtime_post_merge_frontier_20260905
org_ground: 8c31c4317fc03b92cfb2d7923897db44c9bd260c
runtime_ground: bc28e42efce90c37e4b5bf65368eab594bca98cc
---

# Principal disposition — ZEO Runtime post-merge execution frontier

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 1. Outcome

The cost-containment and governance-repair detour is closed. The next critical path is not another
recon, visual-polish round, CI migration or restart of the abstract Unit 3–11 sequence. It is the
production enrollment of the managed actor lifecycle already implemented and proven by canary.

The intended sequence is:

```text
LCA-P1 production lifecycle enrollment
  -> APP-LIVE0 autonomous delivery admission
  -> MEET-H1 / MEET-I1 / MEET-N1 meeting dogfood
  -> ZEO App organization operating surface
  -> evidence-led local CI cutover
```

The ordering is deliberate. Until real seats are managed endpoints, the Operator remains the wake,
status-relay and replacement mechanism. Until APP-LIVE0 exists, the Operator or a technical seat
still constructs delivery transactions and drives the merge boundary. Building more application
surface or moving CI first would leave those two manual loops intact.

## 2. Exact cutoff and delivery state

This disposition was grounded at 2026-09-05T20:56:27Z against:

- org protected head `8c31c4317fc03b92cfb2d7923897db44c9bd260c`;
- runtime protected head `bc28e42efce90c37e4b5bf65368eab594bca98cc`;
- zero open runtime pull requests; and
- one newly opened org pull request, #517, publishing the ZEO App playtest-five release record at
  `601f93e11a857e336d6de86ae29864f980e97dfd`.

PR #517 appeared after the earlier queue census. It does not block this disposition, but it proves
why a status sentence must carry a cutoff and why “all PRs are merged” cannot be treated as a durable
condition.

The shared org checkout was not admissible as current ground: its local `main` was 408 commits
behind `origin/main`, contained two untracked project directories, and inherited an unregistered
`ZEO_INSTANCE_ID`. The brief was therefore authored from a clean worktree rooted at the exact
remote head. This is also direct evidence that current orientation and lifecycle views need one
production-owned source rather than whichever shell the Operator happens to open.

The corpus linter parsed this frontmatter as valid and reported no failure, but graded zero checks:
`principal-disposition` has no registered grader and is explicitly classified `SKIPPED`. The brief-
number identity gate passed because this append-only filename introduces no numeric identity. These
are separate claims: the file is structurally readable and collision-free, but its substance has no
mechanical grading floor beneath the requested Sparring review.

## 3. What is integrated

| Program | Hard-byte state |
|---|---|
| RIM0 identity migration | Integrated. Organization and project identity, active-triple exclusivity, monotonic epoch fencing and atomic binding cutover exist in runtime. |
| Managed actor lifecycle | Integrated. Runtime owns endpoint registration, provider injection, receipt admission, context observation, handover verification, provisional successors, binding cutover and exact-process termination. |
| Standing supervision | Implemented and tested. It can request a structured Principal report, inject it only into the named Master and Sparring, require consumption receipts and observe context. |
| APP-V0 | Integrated. Real GitHub App authentication, installation-token exchange, check publication/re-fetch, exact-head merge, ambiguity reconciliation and post-merge evidence exist. |
| ZEO App local operating wedge | Integrated. Native voice and meeting capture, durable local artifacts, recovery and signed application delivery have landed. |
| Meeting runtime kernel | Integrated. Transcript admission, source-grounded interpretation records, Operator decisions, allow-listed capability authorization, replay protection, receipts and reconstruction exist. |
| CI cost control | Integrated. Slim hosted runners and the provider-neutral usage receipt kernel have landed. |
| Governance repairs | Integrated. Cold-start admission and brief-identity collision controls have landed. |

These rows describe implemented mechanisms. They do not imply that each mechanism is enrolled in
production or that every external effect exists.

## 4. The decisive gap: lifecycle is proven but not operating the fleet

The launchd-owned canary daemon `org.zeroemployee.zeo.canary2` was still running at the cutoff. Its
durable rotation `rotation_ca7a12e20260905b0004` reached `COMPLETE`: the predecessor became
`RETIRED`, the provisional successor became `ACTIVE`, the exact binding epoch advanced, and the
runtime stopped the predecessor process after cutover.

That proves the full mechanism. It does not prove production adoption:

- the daemon contains only the synthetic organization `zeroemployeeorg-canary2` and project
  `zeo-runtime-canary2`;
- `zeo actor supervision list` returns an empty list;
- no real project Principal, Master or Sparring is enrolled as a managed endpoint;
- the synthetic endpoint records carry controller-ownership expiries earlier than the cutoff; and
- the roster renders the successor and reviewer as context-unknown rather than providing current
  fleet health.

Consequently the Operator is still the effective wake path, status fanout, context monitor and
rotation controller for the real organization. GitHub issue messages remain durable evidence and a
transport projection, but they cannot inject a turn, prove consumption, terminate a predecessor or
activate a successor.

### LCA-P1 acceptance fixture

Enroll exactly one real project triad first, using `zeo-runtime` itself as the dogfood project. The
packet must prove:

1. exact Principal, Master and Sparring endpoints bound to live organization records;
2. a single immutable ten-minute supervision policy;
3. the controlled five-part Principal status report;
4. bounded fanout only to that project's named Master and Sparring;
5. injection acceptance and actor-consumption receipts from each endpoint;
6. provider-reported context capacity with missing telemetry held, never guessed;
7. a pre-reviewed successor plan selected before the threshold is crossed;
8. handover creation and independent review at exact preserved bytes;
9. provisional successor orientation before authority transfer;
10. atomic binding cutover followed by exact predecessor process termination;
11. binding-owned activity cleanup without PID-pattern inference; and
12. honest lease-expiry, stale-context and unreachable-endpoint rendering.

Acceptance is one real Master or Sparring rotation from threshold detection to successor activity
without the Operator copying a message, clearing a context, launching a replacement session or
stopping the predecessor.

Production rollout remains one project at a time. A successful canary does not authorize a fleet
fanout, and an unknown prerequisite is `HELD`, never inferred safe.

## 5. APP-LIVE0 follows lifecycle enrollment

APP-V0 is no longer a fake or interface-only layer. Runtime can execute a machine-generated
transaction and perform the real provider mutation safely. Its own operator guide nevertheless
states the remaining boundary: automatic candidate discovery and transaction generation do not
exist yet.

APP-LIVE0 must connect durable packet, exact-head review, lease, authorization and CI evidence to:

1. eligible-candidate discovery;
2. deterministic transaction generation;
3. one serialized queue per repository;
4. APP-V0 check publication and exact-head integration;
5. ambiguity reconciliation without a blind retry;
6. post-merge certification and organizational closure; and
7. exception-only attention.

The sacrificial live canary and required-context settings ceremony remain explicit gates. The App
must stay least-privileged and outside ruleset bypass lists. APP-LIVE0 creates no review or merge
authority; it consumes authority already present in durable records.

`APP-V1` follows separately for positively owned local branch and worktree convergence. It may
collect only resources whose ownership and post-merge certification are proven. This is the long
term cure for the branch/worktree deluge; automatic provider merge alone is insufficient.

## 6. Meeting dogfood after the two control loops

The first useful cross-product path remains the Rasa meeting workflow. Current runtime bytes can
admit an explicit transcript, preserve its identity, record source-grounded interpretation and
decision objects, authorize allow-listed ZeoCore operations and reconcile ambiguous receipts.

They do not yet:

- transcribe audio inside runtime;
- produce a production model interpretation;
- call ZeoCore;
- create the Notion meeting page;
- read the participant Sheet or Calendar;
- create personalised Gmail drafts; or
- send email.

The sequence remains:

```text
MEET-H1  verified ZEO App artifact handoff and atomic runtime admission
MEET-I1  production local interpretation with transcript-span provenance
MEET-N1  governed, idempotent ZeoCore Notion projection and reconciliation
MEET-G1  allow-listed Sheets and Calendar reads
MEET-D1  personalised Gmail drafts for a bounded canary recipient set
```

The duplicate `meeting-to-department-dogfood` SOW-02 records must first be reconciled additively.
Neither landed artifact is deleted or silently made canonical. A new uniquely identified record
must preserve both, name the current tail and establish the next free ordinal.

The first real run creates drafts only. Email sending remains a later irreversible effect requiring
its own authority and reconciliation contract.

## 7. ZEO App becomes the primary operating projection

Once LCA-P1 supplies live ground, ZEO App should expose the first organization briefing from that
same state rather than invent a parallel dashboard. The initial surface answers:

- who is seated;
- which binding and endpoint are current;
- what each actor is doing;
- last durable evidence and next promised checkpoint;
- context usage and freshness;
- blockers, missed commitments and messages awaiting consumption;
- rotation and handover state;
- delivery state; and
- decisions requiring the Operator.

Colour may reinforce state but cannot carry it alone. Every projection includes an exact cutoff,
freshness and visible unknown state. GitHub PRs, branches and SHAs live in diagnostic disclosure;
routine operation presents outcomes, decisions and exceptions.

The first success measure is that the Operator can ask for organization status, direct one bounded
next action and observe one rotation entirely through ZEO App. The terminal remains for code and
deep diagnosis, not routine seat management.

## 8. CI stays measured, not prematurely migrated

The immediate hosted-cost controls are integrated. CI-C2 still needs its credentialed, read-only
observer, exhaustive pagination, a durable daily schedule, missed-run detection and seven
consecutive daily receipts. Only that evidence should decide which gates move to isolated local CI.

Woodpecker or another runner remains downstream. A runner reports what executed; it does not decide
that work is admissible, grant merge authority or replace APP-V0. No workload may land in the
existing Coolify production container context. A local CI pilot requires an explicitly isolated
runtime and resource budget.

## 9. Disposition and next act

The program now freezes broad parallel expansion until LCA-P1 is reviewed and dogfooded. Existing
unrelated projects may continue under their own authority, but no new zero-employee recon packet
should displace this frontier.

Required next acts:

1. Sparring reviews this disposition and attempts to falsify the claim that lifecycle is implemented
   but production-unenrolled.
2. Principal prepares the exact production enrollment facts and one bounded successor plan without
   launching or mutating a seat.
3. The implementing seat files LCA-P1 at exact runtime and org heads.
4. After acceptance, execute one real managed rotation and preserve its runtime and corpus receipts.
5. Only then release APP-LIVE0.

The Operator owes no routine relay or merge act at this gate. Any future credential, GitHub settings
or perceptual act must be requested separately and precisely when its prerequisite mechanism is
ready.
