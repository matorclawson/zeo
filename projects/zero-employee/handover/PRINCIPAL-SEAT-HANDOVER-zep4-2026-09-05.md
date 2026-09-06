---
handover: principal-seat-handover-zep4-20260905
schema: zeo.seat-handover/v1
schema_rev: 17
project: zero-employee
genre: handover
created: '2026-09-05'
updated: '2026-09-05'
status: HANDOVER_READY
rotation_id: rot_zeroemployee_principal_zep4_20260905
responsibility_id: zeo-runtime-principal
seat: 'Principal (zero-employee)'
outgoing_handle: zep4
outgoing_binding: principal-zeroemployee-zep4-20260902-codex
outgoing_provider: Codex
outgoing_provider_subject: matorclawson/261499607
incoming_handle: null
incoming_binding: null
source_class: ACTOR_ATTESTATION
correlation_id: corr_zeroemployee_principal_handover_20260905
org_base: 9fbb311f13158d66feda28dd4a1921d97ed4833c
work_base: bc28e42efce90c37e4b5bf65368eab594bca98cc
handover_issue: 224
knowledge_cutoff: '2026-09-05T21:35:50Z'
---

# Principal SeatHandover — zero-employee / zeo-runtime — zep4

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER_READY`

## 0. Authority and present state

This is the actor-authored handover for binding
`principal-zeroemployee-zep4-20260902-codex`. It answers the Operator's direction to prepare the
Principal seat for a successor after org PR #518 integrated the post-merge execution frontier.

Current transition state:

```text
zep4 occupancy                  ACTIVE
actor-authored handover         HANDOVER_READY after remote publication receipt
independent handover review     PENDING
successor handle                NOT ALLOCATED
successor binding/session       NOT PROVISIONED
ResumeReceipt                   PENDING
release / claim / cleanup       NOT AUTHORIZED
session termination             NOT AUTHORIZED
```

This handover authorizes retrieval and review only. It does not release zep4, select a successor
ordinal, allocate a provider session, transfer Principal authority, stop the current session, clean
worktrees, terminate the canary daemon, merge a pull request or alter GitHub settings.

The outgoing actor is at a safe authoring boundary. No runtime or provider mutation is in flight.
The only current mutation is this exact handover artifact in its isolated worktree.

## 1. Identity and occupancy ground

| Field | Exact value | Ground |
|---|---|---|
| seat | Principal (zero-employee), now product-facing as zeo-runtime | issue #182 journal and rendered projection |
| handle | `zep4` | issue #182 record `5503400703` |
| binding | `principal-zeroemployee-zep4-20260902-codex` | issue #182 record `5503400703` |
| provider | Codex | claim record |
| provider subject | `matorclawson/261499607` | claim record |
| occupancy | ACTIVE | claim has no later matching release through issue #182 cutoff `5534169567` |
| runtime endpoint | UNREGISTERED | inherited `ZEO_INSTANCE_ID` resolves to no registered relay instance and names an unrelated historical Master |
| successor | UNALLOCATED | no incoming handle or binding is named by this artifact |

At cutoff, the rendered journal also shows:

- Master `zem7`, binding `master-zeroemployee-zem7-20260903-1656`, ACTIVE;
- Sparring `zes6`, binding `sparring-zeroemployee-zes6-org-reconciliation-20260903`, ACTIVE; and
- Sparring `zes7`, binding `sparring-zeroemployee-7-20260903`, ACTIVE.

Those are occupancy statements only. They do not prove that any actor is alive, reachable, current
or safe to receive work. The two Sparrings have historically separate responsibilities—org queue
reconciliation and runtime review—and must not be collapsed merely because they share the same
canonical seat kind.

The successor derives the next never-used Principal handle from the complete journal immediately
before claiming. This handover does not predeclare `zep5` or any other ordinal.

## 2. Exact repository and transport cutoff

At `2026-09-05T21:35:50Z`:

- org protected main was `9fbb311f13158d66feda28dd4a1921d97ed4833c`;
- runtime protected main was `bc28e42efce90c37e4b5bf65368eab594bca98cc`;
- runtime had zero open pull requests;
- org PR #519 was the sole open org pull request at
  `bc09ac75ccbea575b8aa2dcd3c1040965ad221a6`, APPROVED, CLEAN and independently owned by the
  ZeoCore/ZEOconnect program; and
- issue #222 ended at record `5554647482`, server time `2026-09-05T20:41:46Z`;
- issue #224 ended at record `5511726863`, server time `2026-09-02T15:06:49Z`; and
- issue #182 ended at record `5534169567`, server time `2026-09-04T01:01:58Z`.

Every mutable observation must be re-fetched. PR #519 is recorded so the successor does not mistake
an independently owned open item for zero-employee work; this handover grants no disposition over
it.

### PR #518

Org PR #518 integrated the immediate frontier brief:

- reviewed head: `180b938d37524a3d2d71e0df48c9bfe85873439b`;
- merge commit: `5aeddb3f67ad041f81c053607cef72adcfb02ef5`;
- merged at `2026-09-05T21:28:07Z`;
- provider review decision: APPROVED;
- hosted `zeo` check: successful; and
- brief SHA-256: `85cb90d3e76704e12aedd73ce869bf6d33b742ccce11a22c8d0d5f0319f4c112`.

The canonical path is:

`projects/zero-employee/briefs/PRINCIPAL-ZEO-RUNTIME-POST-MERGE-EXECUTION-FRONTIER-2026-09-05.md`

That brief is the current execution index. Read it before older status narratives. Its status at
integration remains a requested review boundary, not permission to skip prerequisites.

## 3. Current program truth

### 3.1 Integrated mechanisms

| Program | Current state |
|---|---|
| RIM0 identity migration | Integrated: organization/project identity, active-triple exclusivity, monotonic epoch fencing and atomic binding cutover exist. |
| Managed actor lifecycle | Integrated: endpoint registration, direct provider injection, receipt admission, context observation, handover verification, provisional successor, cutover and exact-process stop exist. |
| Standing supervision | Implemented and mechanically tested; not enrolled for production seats. |
| APP-V0 | Real App authentication, check publication/re-fetch, exact-head merge, ambiguity reconciliation and post-merge evidence exist. |
| Department-autonomy kernel | Integrated as deterministic and clock-compressed mechanisms; no real department is thereby delegated for seven days. |
| ZEO App local wedge | Native voice/meeting capture, durable local artifacts, recovery, visual iterations and signed delivery path have landed. |
| Meeting runtime | Transcript admission, source-grounded interpretation records, decisions, capability authorization, replay protection and snapshot reconstruction exist. |
| CI cost containment | Slim runner canaries and provider-neutral CI usage receipt kernel are integrated. |
| Governance repair | Cold-start admission and brief-number identity gates are integrated. |

### 3.2 Decisive frontier

The next critical path is:

```text
LCA-P1 production lifecycle enrollment
  -> APP-LIVE0 autonomous delivery admission
  -> MEET-H1 / MEET-I1 / MEET-N1 meeting dogfood
  -> ZEO App organization operating surface
  -> evidence-led local CI cutover
```

Do not restart a broad Unit 3–11 march merely because the historic execution packet is extensive.
The current verticals already cross those unit boundaries. Close the real Operator-relay and
Operator-merge loops first.

## 4. P0 — production actor lifecycle enrollment

The lifecycle mechanism is proven but is not operating the real organization.

The launchd job `org.zeroemployee.zeo.canary2` was running at cutoff as PID `11318`, with binary:

`/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`

and runtime root:

`/Users/rodbot/Library/Application Support/Zero Employee Canary 2`

Rotation `rotation_ca7a12e20260905b0004` reached `COMPLETE`. It proved direct status injection,
provider context observation, actor-authored handover, independent review, provisional successor
orientation, atomic epoch cutover and exact predecessor process termination.

It remains only a canary:

- every endpoint belongs to synthetic organization `zeroemployeeorg-canary2`;
- `zeo actor supervision list` returns `[]`;
- no real Principal, Master or Sparring endpoint is enrolled;
- the synthetic endpoint ownership timestamps expired before this handover cutoff; and
- the synthetic successor and reviewer remain recorded ACTIVE despite unknown current context.

Do not kill, repurpose, renew or infer production authority from the canary during successor boot.
Its exact records are evidence and a future cleanup fixture.

The successor's first substantive decision is LCA-P1: prepare exact production enrollment facts and
one reviewed successor plan without launching or changing occupancy. The acceptance fixture is one
real zero-employee Master or Sparring rotation, from admitted threshold observation through
successor activity and predecessor cleanup, with no Operator message copying, context clearing,
session launch or process stop.

The twelve acceptance obligations are in the integrated frontier brief §4. They include the
ten-minute structured Principal cycle, bounded peer fanout, consumption receipts, context telemetry,
pre-reviewed successor, exact handover review, provisional orientation, atomic cutover,
binding-owned cleanup and honest stale/expiry rendering.

## 5. P1 — autonomous GitHub delivery

APP-V0 is implemented, but it still consumes a machine-generated transaction supplied externally.
The runtime documentation names automatic candidate discovery and transaction generation as
`APP-LIVE0`.

After LCA-P1 acceptance, APP-LIVE0 must connect durable packet, review, lease, authorization and CI
evidence into one serialized queue per repository. It then invokes APP-V0, reconciles ambiguity,
certifies the reviewed bytes on protected main and closes the organizational packet.

The live sacrificial canary and required-context settings ceremony remain explicit gates. Do not
claim that code presence proves the GitHub App key, installation permissions, required contexts or
ruleset configuration. Do not put the App in a bypass list.

`APP-V1` follows for positively owned branch and worktree convergence. APP-V0 provider merge alone
does not cure the local resource deluge.

## 6. P2 — meeting-to-department dogfood

After lifecycle and delivery control, resume the Rasa meeting vertical:

```text
MEET-H1  integrity-preserving ZEO App artifact handoff
MEET-I1  production transcript-span-grounded interpretation
MEET-N1  governed idempotent ZeoCore Notion upsert
MEET-G1  bounded Sheets and Calendar reads
MEET-D1  personalised Gmail drafts for a canary recipient set
```

Runtime currently does not transcribe audio, run a production interpreter, call ZeoCore, create a
Notion page, read Google providers or create a Gmail draft. The first real run creates drafts only;
sending remains a separate irreversible effect.

Before implementation, reconcile the two landed `meeting-to-department-dogfood` SOW-02 records
additively. Preserve both historical files, select a new free ordinal and name the current tail. Do
not delete, rename or silently bless either duplicate.

## 7. P3 — ZEO App operating projection

Once LCA-P1 supplies live ground, the app's first organization briefing consumes that same roster
and supervision state. It must show occupants, bindings, endpoint health, current work, last durable
evidence, next commitment, context/freshness, blockers, messages awaiting consumption, rotation,
delivery and decisions requiring the Operator.

Every view carries an exact cutoff and visible unknown state. Colour reinforces text and never
carries meaning alone. GitHub and Git details belong in diagnostic disclosure. Routine operation
presents outcomes and exceptions.

The first product proof is one status request, one bounded next-action direction and one real seat
rotation performed through ZEO App while the terminal is used only for code or deep diagnosis.

## 8. P4 — CI measurement, then local execution

The immediate hosted-cost controls are integrated. CI-C2 still needs a read-only GitHub observer,
exhaustive pagination, a durable daily schedule, missed-run detection and seven consecutive daily
receipts. Only those receipts decide which gates move to isolated local CI.

Do not schedule CI in the existing Coolify production container context. Woodpecker remains a
runner, never an authority plane. The first isolated runner is downstream of measurement and must
have an explicit context, resource budget, public-fork boundary and rollback path.

## 9. Resource and preservation inventory

### 9.1 Current Principal worktree

This handover was created in:

`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zep4-seat-handover-20260905`

rooted from org head `9fbb311f13158d66feda28dd4a1921d97ed4833c`. Its enclosing commit and remote
ref are supplied by the external `HANDOVER_READY` receipt because a file cannot contain its own
commit and digest without circularity.

### 9.2 Historical zep4 worktrees and branches

The host census found:

- 25 zep4-associated org worktrees, including this handover worktree;
- 34 zep4 remote org branches;
- 10 zep4-associated runtime worktrees; and
- 10 zep4 remote runtime branches.

Every enumerated worktree head is an ancestor of its repository's current `origin/main`. This is
containment evidence, not cleanup authority. Do not bulk-delete them during boot; APP-V1 is the
intended convergence mechanism.

One org worktree is dirty:

`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zep-runtime-agent-landscape-20260905`

It has an uncommitted deletion of:

`projects/zero-employee/briefs/85-principal-zeo-runtime-agent-landscape-and-department-autonomy-recon-2026-09-05.md`

The committed head `f45962c266c08d53e0220453239e776872ec81d2` is contained in org main, and
the canonical file exists on main. Therefore no durable logic is presently lost. Nevertheless, do
not discard, restore, stage or reinterpret the working deletion during orientation. Reconcile it as
a separately authorized resource act after ResumeReceipt.

All other enumerated zep4 worktrees were clean at the census. Remote branches may outlive their
work and are not evidence of open packets.

### 9.3 Shared checkout

`/Users/rodbot/code/zeroemployeeorg/org` is unsafe for successor authoring. At the prior frontier
census it was 408 commits behind with two untracked project directories and a stale environment
identity. The successor uses a fresh worktree from remote main and does not clean, switch or stage
the shared checkout.

### 9.4 Background activity

No zep4 seat-poll process was found in the current process census. The canary daemon above is live
under launchd. No current Principal endpoint is registered with the lifecycle runtime. Absence of a
poller is not a release and does not create a vacancy.

## 10. Successor boot sequence

The Operator provisions a fresh Principal runtime only after independent handover acceptance. The
successor then:

1. reads `roles/BOOT-PRINCIPAL.md` and `roles/SEAT-DOCUMENT-HOMES.md` in full;
2. fetches this handover from its advertised remote ref and reproduces its SHA-256;
3. fetches org and runtime protected mains and records all drift from §2;
4. retrieves issues #182, #222 and #224 to exhaustion beyond the recorded cutoffs;
5. re-renders the org chart and distinguishes occupancy from liveness;
6. rechecks all open org and runtime pull requests at exact heads;
7. verifies the canary daemon and lifecycle records without mutating them;
8. inventories zep4 worktrees, branches and the dirty Brief 85 working deletion without cleanup;
9. derives the next free Principal handle immediately before claim;
10. files the outgoing zep4 release and fresh successor claim only at the authorized cutover;
11. files a canonical ResumeReceipt on issue #224 binding the exact handover digest, new identity,
    reverified observations, discrepancies and first decision; and
12. begins with LCA-P1, not with an older narrative's next step.

The successor must not infer that a new provider session is Principal merely because it can read
this file. Occupancy changes only through the journal or the production binding substrate once
enrolled.

## 11. Must-not-restart and must-not-infer

- Do not repeat the CI fleet census merely because its exact dollar totals age; build the ruled
  daily observer.
- Do not start Woodpecker before isolated-runner and measurement gates.
- Do not redesign lifecycle, APP-V0, meeting capture or the meeting ledger from their old briefs;
  inspect current runtime bytes first.
- Do not call the synthetic canary production enrollment.
- Do not treat `APPROVED`, `CLEAN`, a green check or an open-PR count as organizational authority.
- Do not send email in the first meeting dogfood; create drafts only.
- Do not skip runtime admission by uploading the app's transcript directly to Notion.
- Do not turn ZEO App into a second organizational state engine.
- Do not clean historical worktrees, remote branches or the dirty Brief 85 worktree during boot.
- Do not infer that ACTIVE journal rows are alive or that quiet rows are vacant.
- Do not use the inherited `ZEO_INSTANCE_ID`; it belongs to another historical seat and is
  unregistered.
- Do not place a governed artifact only in chat or `/private/tmp`.
- Do not predeclare or reuse the successor handle.

## 12. Hard lessons from zep4

1. **A status statement expires immediately.** Between two consecutive censuses, the org queue
   moved from empty to PR #517 and then to PR #519. Every board needs a cutoff and source.
2. **A canary proves only its fixture.** The lifecycle rotation completed mechanically while the
   production organization remained entirely unenrolled.
3. **A local orientation can be ornamental.** `zeo orient` reported a current corpus from the
   stale shared checkout because doctrine revision and remote currency are different predicates.
4. **A successful merge does not converge local resources.** All enumerated heads are contained,
   yet 35 zep4 worktrees and dozens of remote branches remain. APP-V1 must own this lifecycle.
5. **A green brief check may grade nothing.** `principal-disposition` currently produces an
   explicit linter skip. Say “zero failures, one skip,” never “linted clean.”
6. **Shell instrumentation can falsify the census.** The first worktree inventory used `path` as a
   zsh loop variable, overwriting the executable search path and making containment checks invalid.
   It was discarded and rerun with a non-special variable before this handover was written.
7. **Provider state is navigation.** Exact durable envelopes and protected bytes remain the review
   and authority record; provider reviews can persist past or disappear across changed heads.
8. **Operator execution authority is not a reusable seat precedent.** This binding performed
   implementation and publication only when the Operator explicitly directed it. The standing
   Principal role still decides scope, release and disposition; it does not silently absorb Master
   execution or self-review future work.
9. **Detection is not cleanup authority.** A known dirty worktree or expired endpoint is a fact to
   reconcile, not permission to delete, restore, kill or release it.

Channel audit: all decisions, ruling requests and material findings from this final session are
filed in the integrated post-merge frontier brief or this handover: **yes**. The Operator's rotation
direction remains the authority for preparing this artifact; the external publication receipt will
be the durable transport record.

## 13. Review and transition gate

Independent review should attempt to falsify:

1. outgoing identity and ACTIVE occupancy;
2. protected heads, issue cutoffs and current PR state;
3. PR #518 integration and brief digest;
4. the implemented-versus-production-enrolled lifecycle distinction;
5. the APP-V0-versus-APP-LIVE0 boundary;
6. the meeting adapter gaps and duplicate SOW-02 hazard;
7. the worktree counts, ancestry claims and dirty Brief 85 state; and
8. the claim that no current zep4 poller or production lifecycle endpoint exists.

Only after exact-head acceptance may the rotation advance to successor provisioning. The outgoing
binding remains ACTIVE until the successor ResumeReceipt is admitted and the cutover is separately
authorized.

The publication receipt must supply this file's full remote commit, advertised ref, byte count and
SHA-256. Those values cannot be embedded here without changing the bytes they identify.

**RESTING STATE: `HANDOVER_READY / ZEP4_ACTIVE / SUCCESSOR_NOT_PROVISIONED`.**
