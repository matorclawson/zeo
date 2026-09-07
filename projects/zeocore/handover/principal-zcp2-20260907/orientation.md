**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — Zeocore zcp2 to incoming successor

This is the cognitive half of `zeo.seat-handover/v1` for the outgoing Zeocore
Principal binding `zcp2`. Reachable bytes prevail over this summary. The incoming
binding must verify the bundle digest, re-fetch every mutable observation, record
all discrepancies, claim a fresh registry handle, and file a ResumeReceipt before
making a Zeocore decision.

## 1. Identity, authority, and cutover

The Operator directed this Principal on 2026-09-07 to prepare a successor handover
and execute the seat handover. That direction authorizes this bundle and release
of the outgoing registry binding after the bundle is remotely preserved. It does
not preselect or provision a successor runtime, grant the successor authority
before a fresh registry claim, manufacture independent review, or transfer the
outgoing runtime identity.

Outgoing identity at cutoff:

- seat: `principal`;
- project: `zeocore`;
- handle: `zcp2`;
- binding: `principal-zeocore-zcp2-20260906-0458`;
- provider: `Codex`;
- subject: `matorclawson/261499607`; and
- registry state at packet cutoff: `ACTIVE`.

The successor uses the next never-used handle, expected to be `zcp3`, only after
re-reading the live journal. It mints a new full binding ID. It never reuses
`zcp2`, never claims to be this runtime, and never treats possession of this
packet as authority.

The relay has no Principal seat constructor or address. At cutoff,
`zeo relay resolve --seat principal --json` refuses the seat type. Therefore the
bootstrap transport is this remotely preserved bundle plus org issue #533, and
the authority transition is the append-only registry on org issue #182.

## 2. Durable anchors at cutoff

Mutable observations were freshly fetched at 2026-09-07T00:45:24Z:

| Surface | Exact state |
|---|---|
| Org protected `main` | `352209a674f23270af728aba0955c6c2abdecc28` |
| Zeocore protected `main` | `0a65423154c0d25384c19f534e88ee3598fef89e` |
| ZEOconnect protected `main` | `fc82b60c0d22c1e0cf4702142e4459f3ac28e198` |
| Sovereign Agent Resources protected `main` | `0aa22c10df440ff0d9f156c2ff24904551a3a4f1` |
| Latest public Zeocore release | `v0.9.0`, published 2026-09-06T03:10:17Z |
| Zeocore open PRs | none |
| ZEOconnect open PRs | none |
| Resources PR #16 | `OPEN`, base `main`, head `39379b3690ffec0117cf40ce90eca1d872cfcab6`, `REVIEW_REQUIRED`, required hosted checks green |
| Resources PR #14 | `OPEN`, base `main`, head `209f99f5d419c5232d7df9de000cd3fcfee92a4b`, `REVIEW_REQUIRED`, required hosted checks green |
| Resources integration paths on `main` | neither Notion nor Supabase path present |
| Org open PRs owned by zcp2 | none |
| Org recovery PR #553 | merged as `038981c217d6e06dd78695ac448f64392eb9c5d9`; source head `09861b6f95e554515c8e5df1d50d9863bcd7d343` |

The canonical thread is:

`https://github.com/rodriveracom/org-zeroemployeeorg/issues/533`

The active Resources review surfaces are:

- `https://github.com/profrodai/sovereign-agent-resources/pull/16`; and
- `https://github.com/profrodai/sovereign-agent-resources/pull/14`.

Every mutable fact above must be re-fetched. A green check attached to a changed
head is stale evidence, and a `MERGED` PR whose base is not `main` is not proof of
product delivery.

## 3. Seat topology at cutoff

The org journal renders `zcp2` ACTIVE. It renders Zeocore Sparring handle `zcs4`
ACTIVE, but `zeo relay resolve --seat sparring --json` returns no instances and
`should_spawn: true`; the Operator also reported the Sparring runtime down. This
is `REGISTERED_BUT_UNREACHABLE`, not vacancy and not a license to impersonate it.

The journal has no active Zeocore Master after released handle `zcm6`, and
`zeo relay resolve --seat master --json` likewise returns no instances with
`should_spawn: true`. The successor re-runs both registry and relay probes; these
observations may change independently.

## 4. What zcp2 completed

### Zeocore 0.9 Resources migration

The maintained Sovereign Agent Resources catalog now consumes public Zeocore
0.9.0. Migration PR #12 reached `main` as
`0aa22c10df440ff0d9f156c2ff24904551a3a4f1`. The repository-owned migration
writer updated root and maintained-project pins plus lockfiles. Full local and
hosted catalog gates passed.

Adversarial diff review found that the migration writer and both catalog gates
left a tutorial's displayed runtime version at 0.6.0. Direct execution returned
0.9.0. The stale output line was corrected and all gates rerun. The migration
tooling itself was not expanded inside the resource-scoped PR.

### Governed Notion example

The resource builds a real Zeocore 0.9 `notion.page.upsert` request with cited
content, destination-bound idempotency marker, strict-field rejection, and zero
provider calls. It requires neither account nor credential and explicitly reports
`SIMULATED_CONTRACT_ONLY`.

Original PR #13 was approved and merged as
`726ae03f23513214037a9f39c9b3687e55ea2012`, but into the already-merged
migration branch rather than `main`. The resource did not reach the catalog.
Recovery PR #16 was replayed from fresh `origin/main`; it preserves the
intervening ZeoCreator catalog row and passes focused, full local, and hosted
checks at `39379b3690ffec0117cf40ce90eca1d872cfcab6`.

### Bounded Supabase example

The resource passes an in-memory SDK-shaped boundary through released
`SupabaseClient` and `SupabaseIntegration`. It exercises typed select, insert,
and upsert, proves invalid-table and excessive-limit refusal before execution,
records zero network calls, and validates a credential-canary detector with a
positive control.

PR #14 was retargeted from the migration branch to `main`, rebased onto fresh
`origin/main`, and resolved only at the shared catalog row. Its focused, full
local, and hosted gates pass at
`209f99f5d419c5232d7df9de000cd3fcfee92a4b`. The base/head change correctly
dismissed the old approval.

### Durable governance record

Org PR #537 preserved the initial cold-start finding, implementation brief,
and SOW-01. Org PR #553 preserved the main-delivery self-correction, SOW-02,
and returning-seat brief. Both are now contained in org `main`.

The current stream chain is:

`projects/zeocore/sow/zeocore-resources-integration-showcase/`

Its current pre-handover tail is SOW-02, `HELD`, with no open ruling question.

## 5. Active correlations and decision queue

### First: finish Resources delivery

1. Re-fetch PR #16 and require its base to be `main`, its head to remain
   `39379b3690ffec0117cf40ce90eca1d872cfcab6`, its diff to contain exactly one
   resource plus one catalog row, and all required checks to remain green.
2. Obtain real independent review. If accepted, merge PR #16 normally.
3. Fetch fresh Resources `main` and assert the Notion path is present.
4. Re-evaluate PR #14 against the new `main`. Any rebase creates a new review
   surface and invalidates the current approval/check receipt.
5. After independent review, merge PR #14 normally, assert both paths from fresh
   `origin/main`, and run `make check-all KEEP_GOING=1` from a clean checkout.
6. Append SOW-04 closeout after this handover SOW; do not edit prior revisions.

The merge order is Notion then Supabase because PR #14 may need refresh after
Notion changes the shared index. The successor may reverse the order only with a
freshly documented, byte-grounded reason and the same exact-head safeguards.

### Second: inherited native ZEOconnect path

The predecessor packet's remaining product sequence is still open and was not
restarted by zcp2:

1. ZEOconnect private server Slice B;
2. connection-bearing Resources Slice C; and
3. live cross-repository acceptance Slice D.

Zeocore `main` contains native ZEOconnect client Slice A but it post-dates public
release 0.9.0. The successor reads the current
`projects/zeocore/sow/native-zeoconnect-profile/` and
`projects/zeocore/sow/hosted-readiness-zeoconnect-alpha/` tails before deciding
anything. No post-0.9.0 version has been selected.

### Third: inherited meeting-v1 packet

The zcp1 ResumeReceipt recorded an unconsumed bounded meeting-v1 adapter request
and placed its sequencing against Slice B through D in the Principal queue. zcp2
did not disposition it. The successor must re-read the cited issue #533 evidence
and current project bytes rather than infer that elapsed time resolved the fork.

### Credential admission

Credential admission remains false. No live provider mutation, Notion tenancy,
Supabase RLS behavior, ZEOconnect deployment, customer credential, or production
journey was established by the offline resources examples.

## 6. Must not restart, infer, or bypass

- Do not rebuild or re-migrate the Zeocore 0.9 catalog work already on `main`.
- Do not recreate the Notion or Supabase examples; continue PRs #16 and #14.
- Do not treat original Notion PR #13's merged badge as trunk delivery.
- Do not carry an approval or CI verdict across a changed base or head.
- Do not self-approve, lower required-review counts, impersonate `zcs4`, or use
  an administrative bypass.
- Do not restart Zeocore 0.8/0.9 releases, AuthResult repair, execution kernel,
  Notion API, Supabase integration, ZEOconnect foundation, custody correction,
  or native profile Slice A.
- Do not transfer `rodriveracom/zeoconnect` or expose its Supabase project to the
  public Zeocore integration.
- Do not admit live credentials on the strength of offline examples or green
  repository gates.
- Do not delete historical branches or worktrees without a fresh ownership,
  reachability, and unique-commit audit.

## 7. Paid failures worth carrying

1. **Merged does not mean delivered.** PR #13 merged into a feature branch. The
   only dispositive proof is merge reachability and expected-path presence from
   fresh protected `origin/main`.
2. **A repository migration writer can leave narrative output stale.** Version
   pins and locks moved while one observed-output line did not; both gates were
   green. Execute the documentation command, do not trust synchronized-looking
   text.
3. **Changing a base invalidates review even when implementation intent is
   unchanged.** PR #14's earlier approval was properly dismissed after retarget
   and rebase.
4. **Registry and reachability are separate facts.** `zcs4` is ACTIVE in the
   journal yet absent from relay resolution. Never convert silence into vacancy
   or authority.
5. The predecessor packet contains additional security and testing failures.
   Read it rather than relying on this shorter continuation:
   `projects/zeocore/handover/principal-zcp1-20260906/orientation.md`.

## 8. Worktrees and hygiene

zcp2 used isolated worktrees and left the shared dirty checkouts untouched. The
relevant remotely preserved branches are:

- `principal/zcp2/zeocore-resources-showcase-20260906` for org records;
- `principal/zcp2/zeocore-notion-main-recovery-20260906` for PR #16; and
- `principal/zcp2/zeocore-supabase-bounded-data-20260906` for PR #14.

At cutoff, the working trees used to cite the active heads were clean. Branch
existence is not cleanup authority. The successor inventories every worktree
again before reuse or removal.

## 9. Successor boot protocol

1. Read `handover.yaml`, `manifest.sha256`, and this file to EOF; recompute the
   SHA-256 digest and verify the schema and handover identity.
2. Read `roles/BOOT-PRINCIPAL.md`, `roles/ORG-CHART.md`, and the current
   message-envelope skill.
3. Re-fetch org, Zeocore, ZEOconnect, and Resources protected heads, releases,
   PRs, checks, expected paths, issue #533, and registry events.
4. Re-run relay resolution for Master and Sparring. Record registry/relay
   disagreements; do not spawn or impersonate a registered occupant.
5. Under explicit Operator seating, claim the next free Principal handle on org
   issue #182 with a new binding ID.
6. File a canonical ResumeReceipt on issue #533 containing the packet digest,
   exact reverified observations, every discrepancy, and the first decision
   queue. Only then act.

The first technical continuation is Resources PR #16, not new Zeocore code.

## 10. Limitations and resting state

Installed ZEO 0.12.0 has no native Principal SeatHandover command, and the relay
does not address Principal instances. Git, protected PRs, the issue journal, and
this content-addressed bundle are therefore the honest bootstrap substrate.

This packet does not select the successor, approve either Resources PR, merge
anything, prove live providers, admit credentials, choose a release version, or
resolve meeting-v1 sequencing.

**RESTING STATE: `HANDOVER_ISSUED / ZCP2_RELEASE_AUTHORIZED_AFTER_REMOTE_PRESERVATION / SUCCESSOR_UNSEATED / RESOURCES_PRS_16_AND_14_REVIEW_REQUIRED / SLICE_B_STILL_NEXT / CREDENTIAL_ADMISSION_HELD`.**
