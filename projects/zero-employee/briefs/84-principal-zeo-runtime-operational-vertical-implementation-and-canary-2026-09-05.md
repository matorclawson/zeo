---
genre: principal-recon-amendment
project: zero-employee
scope: "zeo-runtime:rim0+lifecycle+supervision+app-v0; canary:managed-rotation"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator direction to implement the zeo-runtime operational vertical to a real managed canary, commit it, and continue until the lifecycle proof completed. This record grants no authority to merge an unreviewed follow-up, enable production auto-merge, create GitHub App credentials, or terminate legacy unowned processes."
correlation_id: corr_zeo_runtime_operational_vertical_20260905
org_ground: cbb81b5d026effa107f341c818e6842f9be2465a
work_ground_before: a4870e3d83bd4f73001b04df1eeef0ff2abb01db
work_integrated_merge: 773fe114296e4a9bea01a953de861890d6d4c34d
work_followup_head: 4c1591069be53ea7702954b1769916e8d5c9900d
work_pr_integrated: 55
work_pr_followup: 57
canary_rotation: rotation_ca7a12e20260905b0004
---

# Principal implementation record — zeo-runtime operational vertical and managed canary

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 1. Outcome

ZEO Runtime now has a real local control plane for the actor lifecycle rather than an
issue-comment approximation. The protected work trunk contains the main implementation
through PR 55. A launchd-owned canary daemon then completed the full sequence without an
Operator relay:

```text
exact-session status probe
→ mechanical context observation
→ positively scoped handover request
→ remote-preserved handover verification
→ independent Sparring review
→ provisional successor launch
→ exact reviewed-handover orientation
→ atomic binding-epoch cutover
→ exact predecessor process stop
→ successor ACTIVE / predecessor RETIRED
```

At the 2026-09-05T02:12:57Z cutoff, the canary daemon was running under launchd and the
final projection showed:

| Seat | Binding | Epoch | State |
|---|---|---:|---|
| Master predecessor | `binding-canary2-master-1` | 1 | `RETIRED` |
| Master successor | `binding-canary2-master-2` | 2 | `ACTIVE` |
| Sparring reviewer | `binding-canary2-sparring-1` | 1 | `ACTIVE` |

The follow-up restore repair earned during the live canary is remote-preserved on work
PR 57 at `4c1591069be53ea7702954b1769916e8d5c9900d` and awaits independent exact-head review.

## 2. Object model — what an actor is

The implementation settles the overloaded noun:

- a **seat** is the stable organizational authority slot (`principal`, `master`, or
  `sparring` within one exact organization and project);
- a **binding** is one epoch-fenced occupancy lease for that seat;
- an **actor endpoint** is the provider runtime/session and owned process attached to
  that binding; and
- a **model turn** is work performed through an actor endpoint, never the actor or seat
  itself.

Provider identity, process identity and organizational authority therefore remain
separate. A Claude process cannot make itself Master, silence cannot make a seat vacant,
and launching a provisional successor grants no seat authority.

## 3. Implemented bytes

### 3.1 RIM0 identity and authority migration

The runtime now carries organization and project identity through bindings, commands,
packets and lifecycle records. Active occupancy is exclusive on
`(organization_id, project_id, seat)`; `lease_epoch` is a strictly monotonic fence, not
part of the uniqueness key. Cutover writes one atomic receipt binding predecessor and
successor events. A host file lock serializes the binding journal; unsupported operating
systems refuse rather than pretend to provide the same lock.

The implementation also refuses cross-organization packet use and compares timestamps
as instants rather than selector strings. No legacy Unit 2D store was found on this host,
so no data rewrite was invented.

### 3.2 Managed actor lifecycle

The runtime owns immutable endpoint registration, exact binding and generation fences,
managed Claude/Codex provider processes, injection acceptance, consumption polling,
bounded follow-ups, structured receipts, context observations, rotation events,
handover verification, provisional successor launch and exact-process termination.

The handover verifier requires all of the following simultaneously:

1. an absolute regular file inside the predecessor worktree;
2. a lowercase full SHA-256 matching the file bytes;
3. a tracked and clean path whose bytes equal the `HEAD` blob;
4. a latest commit that changes exactly that handover path; and
5. the exact `HEAD` present on an `origin` remote ref.

A handover on local disk, an unpushed commit, a mixed-purpose commit or a digest-shaped
string cannot advance the rotation.

### 3.3 Standing coordination and context supervision

An immutable supervision policy issues the bounded project status pulse to the exact
Principal endpoint, requires the five-key structured report, injects that report only
into the named Master and Sparring endpoints, observes the exact enrolled contexts and
either schedules the next cycle or starts a pre-reviewed exact successor plan. One live
policy is permitted per organization/project. Disjoint paths never invent another
executor, and the supervisor refuses to invent a successor when no exact plan exists.

This is the deterministic replacement for the Operator asking “what is the status?” and
copying the answer between terminals. It is implemented and mechanically tested. It was
not enrolled against production seats in this canary because no governed Principal
endpoint or production successor plan was supplied; pretending otherwise would collapse
the authority boundary the mechanism exists to preserve.

### 3.4 APP-V0 delivery effects

The integrated bytes add real GitHub App JWT and installation-token exchange, exact
repository and permission verification, check-run create/update/refetch, live base and
head evidence, exact-SHA merge submission, and durable effect-intent/submission markers
that refuse an ambiguous retry. The CLI exposes the governed integration file path and
the release manifest records the five-permission floor.

This completes the code path for APP-V0 sections D/E. It does **not** claim the production
GitHub App key exists in Keychain, the App is installed with those permissions, or the
two App-owned contexts are required on protected main. Those are deliberate Operator
credential/settings acts after independent review, not facts code may fabricate.

## 4. Live canary, including every paid failure

The canary root is:

`/Users/rodbot/Library/Application Support/Zero Employee Canary 2`

The installed exact-head binary is:

`/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`

The launchd label is `org.zeroemployee.zeo.canary2`. At the cutoff it owned daemon PID
11318; process identifiers are observations at a cutoff, not durable identities.

### 4.1 Receipt vocabulary and mutation authority

The first canary status prompt rendered the placeholder
`<allowed result for STATUS_PROBE>`. The actor guessed `ok`; runtime admission correctly
held because only `STATUS_REPORTED` is valid. The same prompt told the actor to persist
claims unless explicitly forbidden. “Grants no new authority” was insufficiently
positive, and the actor created and pushed an unauthorized board-triage SOW.

The repair now:

- prints the one exact allowed result for every command kind;
- positively forbids repository, provider, occupancy and authority mutation for status,
  review and orientation turns;
- positively authorizes only one named handover directory for handover turns;
- durably preserves rejected structured receipts as evidence without admitting them; and
- requires the handover commit to contain no piggyback path.

The unauthorized output was not deleted or laundered. It remains remote-preserved on
`master/canary2/board-triage-20260905`; org PR 464 exposes it together with the authorized
canary handovers and explicitly requests separate disposition.

An earlier canary also left an actor-authored handover untracked in this Principal
worktree. Its original SOW-path bytes fail the current corpus schema (`schema_rev: 18`
against canonical 17 and the obsolete scalar open-question shape), so it was not filed as
a canonical SOW. The exact bytes are quarantined at
`projects/zero-employee/evidence/runtime-canary1/UNFILED-MASTER-HANDOVER-ORIGINAL-BYTES-2026-09-05.md`
with SHA-256 `19b4e243544e65c8aaae650311d0f1fcdebecc5b8789e9143208d2ff27f73b78`.
The move was digest-checked before and after. Preservation does not cure its schema or
grant its instructions authority.

### 4.2 Context capacity

Adding only cached and uncached input tokens against a configured 200,000-token window
produced a false over-capacity interpretation for Claude Opus 5. The provider result
showed its actual `modelUsage.contextWindow` as 1,000,000. Runtime now uses the largest
reported model context window and includes cache creation/read tokens in used capacity.
The successful canary observed 170,903 / 1,000,000 before requesting handover.

### 4.3 Non-interactive permission mode

A managed handover initially stalled because the provider process waited on an
interactive permission decision that no human was present to answer. The daemon now
requires an explicit validated Claude permission mode; the canary was launched with
`bypassPermissions`. This is a provider execution setting, not organizational authority:
the binding, command kind, exact prompt scope and receipt admission still fence every act.

### 4.4 Zero-turn daemon recovery

The independent reviewer endpoint had been registered but had never consumed a turn.
After daemon restart, `--resume` failed with “No conversation found”: Claude does not
persist an empty `--session-id`. The follow-up repair inspects durable injection history.
An endpoint with zero provider turns starts with the same exact session ID; an endpoint
with any recorded injection must resume and may not silently restart. The live retry then
delivered the review normally.

This repair is the sole delta on work PR 57. The binary used for the final canary ran its
pre-rebase commit `0e83171bc9de2ce4a6b54e50f22aa544bc46c40a`; a path-scoped diff over
`cmd`, `internal`, `go.mod` and `go.sum` proved it byte-equivalent to rebased review head
`4c1591069be53ea7702954b1769916e8d5c9900d`. The daemon was then rebuilt and restarted
from the exact review head.

### 4.5 Disk incident — corrected cause

Repeated build and actor writes reported ENOSPC. Cache cleanup briefly changed `df` but
the volume returned to 117 MiB free. `lsof +L1` found the ground: PID 3757, an orphaned
local-voice `llama-cli` with parent PID 1, held a deleted temporary log with logical size
139,469,721,550 bytes open for stdout and stderr. Only that exact process received
`SIGTERM`. Its deletion-on-close storage was released; the volume then rendered 128 GiB
free at 70% use.

No repository, worktree, Docker/Colima production data, actor record or recoverable file
was deleted. Rebuildable dependency/cache trees were removed during diagnosis; they were
not the root cause. The second actor-authored handover records the retraction rather than
leaving the false `/private/tmp` cause in the successor packet.

## 5. Successful rotation evidence

The accepted actor-authored handover is:

- path: `projects/zero-employee/handover/MASTER-SEAT-HANDOVER-canary2-2026-09-05-2.md`;
- branch head: `bb7f8230ed8afa1dceca0963ecea1fb0fd2c7d3f`;
- SHA-256: `d61c683efcc97464693280acd60150a8f325f7927ec2f693332aff4d5d66e700`.

The review command `lifecycle_af5965ea99a198c535b0` returned `REVIEW_ACCEPTED` from
binding `binding-canary2-sparring-1`. The orientation command
`lifecycle_063781175c4691e7197b` returned `SUCCESSOR_READY` from provisional binding
`binding-canary2-master-2`. Rotation `rotation_ca7a12e20260905b0004` reached `COMPLETE`
at 2026-09-05T02:08:43.628968Z.

The binding journal contains:

- predecessor event `binding-canary2-master-1` at epoch 1;
- successor event `binding-canary2-master-2` at epoch 2, explicitly superseding the
  predecessor; and
- atomic cutover receipt `orgrec_79afb09482bcaf7a` binding those two event IDs.

Post-cutover process census showed the daemon, reviewer and successor only. The exact
predecessor Claude session `b5d39228-147f-4f4c-a7c6-e14894925733` was absent. This is
the hardware-level proof that a GitHub release comment alone could never provide.

## 6. Gates and delivery state

Before PR 55 integration:

- `make verify` passed;
- 1,083 Python tests passed with one declared structural skip;
- all Go packages passed;
- work pre-push passed; and
- GitHub checks for Python, Go, ZEO and macOS Unit 1 passed.

After the canary repairs:

- `go test ./internal/lifecycle` passed;
- `go test ./internal/service ./internal/lifecycle` passed;
- `make verify-go` passed all Go packages twice;
- both pre-push runs passed 1,083 Python tests with the same declared skip; and
- work PR 57 was opened at exact head
  `4c1591069be53ea7702954b1769916e8d5c9900d` after a current-base rebase.

Delivery conditions are deliberately separate:

| Artifact | State |
|---|---|
| PR 55 implementation through `a51516c3...` | `TARGET_INTEGRATED` on protected main via merge `773fe114...` |
| PR 57 zero-turn recovery fix | `REMOTE_PRESERVED`, independent review and checks pending |
| Canary runtime records | local durable runtime state, not corpus authority |
| Canary handovers and unauthorized SOW | `REMOTE_PRESERVED` on org PR 464, disposition pending |
| This implementation record | local org branch until its commit/push receipt is appended |

## 7. T0 cleanup boundary

Managed cleanup is proven: runtime stopped the exact predecessor process only after the
successor binding became active. The host still contains legacy pollers and sessions that
were not launched through this controller. Detection does not grant termination
authority, and those processes were not killed. Adoption requires binding-owned process
identity or a separately governed quarantine/claim step; PID pattern matching is not an
acceptable substitute.

## 8. Requested Sparring review

Review at exact heads and attempt to falsify:

1. the RIM0 active-triple/epoch fence and atomic cutover;
2. command-result and mutation-scope admission, including rejected-receipt persistence;
3. the five-part handover verifier and piggyback refusal;
4. zero-turn fresh-start versus injected-session resume selection;
5. the standing Principal→exact-peers supervision cycle and no-invented-successor rule;
6. APP-V0 ambiguous-effect refusal and exact-head provider re-verification;
7. the live canary event chain, binding receipts and process census; and
8. the containment of the unauthorized canary SOW on org PR 464.

No production fleet enrollment, GitHub App key ceremony, required-check settings change,
legacy-process termination or merge of PR 57/464 is authorized by this record.
