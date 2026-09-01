---
brief: orgchart-stage-a-master-implementation
n: 27
slug: orgchart-stage-a-master-implementation-brief-2026-09-01
project: zero-employee
genre: brief
created: '2026-09-01'
updated: '2026-09-01'
status: ACTIVE
prepared_by: 'Principal zep3; binding principal-zeroemployee-zep3-20260901-0035'
requested_by: 'Operator direction 2026-09-01: store the hard-byte comparison and Master implementation boundary in org briefings'
authority: 'Implementation scope derives from the accepted R-OC1 through R-OC6 ruling; this briefing makes Stage A executable and releases no Stage B work.'
org_base: '7c743c34687553714ec2d0bb0d57d974b410b647'
work_repo_base: '185e3dda74bbdc3bac7c99d6fcd5020883cc3454'
correlation: corr_orgchart_membership_reliability
answers:
  - 'What remains missing after the DuckTyper Sparring found the duplicate transcription procedure in roles/ORG-CHART.md?'
  - 'What exact files, command contract, fixtures, gates and refusal behavior must Master implement for the already-authorized Stage A repair?'
cites:
  - 'projects/zero-employee/ruling/SPARRING-COSIGN-ORGCHART-MEMBERSHIP-RELIABILITY-2026-09-01.md'
  - 'org issue #182 comment 5486517888, Principal R-OC1 through R-OC6 request'
  - 'org issue #182 comment 5486572963, Sparring verdict'
  - 'org issue #182 comment 5487798514, DuckTyper Sparring contradiction incident'
---

# Org-chart Stage A — Master implementation briefing

## 0. Outcome

The DuckTyper Sparring incident is correct but narrower than the accepted repair.
Marking the stale transcription paragraph superseded repairs one contradictory instruction;
it does not implement Stage A.

At the audited org base, issue #182 is still described as authoritative, append-only truth;
the renderer still accepts unauthenticated mutable comment text; current observations still
render as authority-like `ACTIVE`; and a real exclusive-seat conflict exits green. No Stage A
SOW, v2 resolver, fixtures or repository gate exists on `origin/main`.

Master is ready to charter and implement the bounded Stage A compatibility repair described
here. Stage A is documentation plus a strict diagnostic resolver. It is not a lease
coordinator, membership authority, Unit 4A closure or permission to change the live runtime
identity substrate.

## 1. Binding grounds

### 1.1 Accepted decision

`projects/zero-employee/ruling/SPARRING-COSIGN-ORGCHART-MEMBERSHIP-RELIABILITY-2026-09-01.md`
cosigns all six Principal holdings:

1. issue #182 is messenger/provider evidence, never truth;
2. membership separates SeatDefinition, ActorInstance, SeatLease, accepted journal and
   OrgChartProjection;
3. real authority ultimately uses coordinator-issued renewable leases and monotonic epochs;
4. Stage A compatibility repair is authorized now;
5. present issue claims are `LEGACY_UNLEASED` observations and ambiguity refuses;
6. handles are immutable aliases, not self-minted authority tokens.

The ruling's implementation boundary is `roles/`, boot documents and
`tools/seat-registry/`, with independent fixtures and probe 16. Stage B remains Unit 4A.

### 1.2 Audited repository bases

```text
org origin/main       7c743c34687553714ec2d0bb0d57d974b410b647
zero-employee main    185e3dda74bbdc3bac7c99d6fcd5020883cc3454
issue #182 observed   through comment 5487803292
```

The shared org checkout was another actor's dirty branch during this audit. Every org claim
below was read with `git show origin/main:<path>` or executed by piping the exact
`origin/main` script bytes. No claim depends on ambient checkout state.

## 2. Current hard-byte state

### 2.1 Doctrine remains internally contradictory

At `roles/ORG-CHART.md`:

- lines 8–10 call issue #182 append-only organizational truth;
- lines 20–38 say claims are immediately effective and retire transcription entirely;
- lines 41–61 repeat the older procedure and command transcription by Master or another
  seat with `roles/` access;
- lines 63–65 again describe last-write-wins row updates;
- lines 74–82 call the issue journal the native substrate's bootstrap twin and still say
  it is the journal of truth.

The contradiction is propagated beyond that file:

- all five `roles/BOOT-{MASTER,SPARRING,PRINCIPAL,STEWARD,SUBAGENT}.md` documents say
  handles resolve in `roles/ORG-CHART.md`, although that file intentionally contains no
  rows;
- `roles/COMMS-FAQ.md` section 5 says the claim is effective at filing time and still
  requires row transcription;
- `roles/BRANCH-IDENTITY.md` lines 34–38 repeat self-minting and transcription;
- the current renderer's module and output banners still say the GitHub issue is truth.

The requested one-line supersession at `ORG-CHART.md:50-58` is therefore necessary but not
sufficient. Every live consumer above must converge in the same change.

### 2.2 The renderer is a permissive text fold

`tools/seat-registry/render_orgchart.py` currently:

- uses regex to collect any matching line from any comment body;
- ignores canonical envelope validity, message type, message ID and ECHO;
- does not compare the comment author or numeric GitHub subject with the declared subject;
- accepts partial claims containing only a handle;
- applies later claims to a handle wholesale, without immutable-identity conflict checks;
- accepts arbitrary status values and illegal transitions;
- creates a row when releasing an unknown handle;
- allows any snapshot at any time to replace the entire state;
- ignores malformed snapshots rather than refusing;
- sorts by `created_at` alone, without stable comment-ID tie-breaking;
- ignores `updated_at`, deletion and body digest;
- has no cutoff, staleness, findings or source digest;
- never enforces one live occupant for an exclusive `(project, seat)`;
- emits Markdown only and normally exits zero;
- has no tests and no repository gate.

Presence in its output proves only that matching text was folded. It proves neither
membership, liveness nor authority.

### 2.3 Live reproduction: ambiguity currently passes

Running the exact `origin/main` renderer against issue #182 currently produces both:

```text
| zero-employee | sparring | zes2 | Claude Code | profrod-ai/210677307 |
| zero-employee | sparring | zes3 | Claude Code | profrod-ai/210677307 |
```

Both are rendered `ACTIVE`, and the process exits zero. The accepted Stage A result is
`SEAT_OCCUPANCY_AMBIGUOUS`, both observations preserved for diagnosis, and exit 2. The
resolver must not infer that `zes2` ended; no durable release line exists for it.

The DuckTyper rows cited by Sparring are present and correctly folded by the old algorithm:
`dtm2`, `dtp1` and `dts2` appear ACTIVE and `dtm1` appears RELEASED. That discharges only
the immediate discoverability/transcription question. It does not discharge membership
reliability.

### 2.4 Live compatibility debt that strict parsing will encounter

The issue currently has one snapshot, ten actual claim lines and one actual release line.
The current history includes:

| Case | Current bytes | Required Stage A treatment |
|---|---|---|
| `zes2` + `zes3` | two ACTIVE observations for one exclusive seat | `SEAT_OCCUPANCY_AMBIGUOUS`; preserve both; exit 2 |
| `dtm1` | release encoded as `REGISTRY-CLAIM status=RELEASED` | legacy transition finding; preserve diagnostic result |
| `zep2` | release encoded as `REGISTRY-CLAIM status=RELEASED` | legacy transition finding; preserve diagnostic result |
| `zcm1` | release line includes fields outside the declared release grammar | legacy grammar finding |
| `zcs1` | declared subject is `profrod-ai`, without numeric ID | legacy subject finding; observed author ID is recorded separately |
| `sas1` | declared subject is `profrod-ai`, without numeric ID | legacy subject finding; observed author ID is recorded separately |
| `dtm1` seed/transcription | comment author differs from declared occupant subject | legacy transcriber finding; never accepted as self-authentication |
| seed snapshot | includes unverified placeholder rows | preserve as legacy evidence with findings |

Strict does not mean silently dropping legacy rows or pretending they were valid. The v2
resolver reports them as observations plus findings. Nothing in Stage A upgrades any one
of them into accepted authority.

## 3. Current versus accepted Stage A

| Accepted requirement | Current bytes | Master deliverable |
|---|---|---|
| Issue #182 is transport/evidence | Called authoritative truth | Rewrite doctrine and output banners |
| One resolver contract | Duplicate procedure and stale boot pointers | Reconcile every live consumer |
| Canonical event validation | Permissive regex fold | Envelope, identity and transition validator |
| Exclusive occupancy refuses ambiguity | Multiple ACTIVE rows render green | `(project, seat)` collision detection |
| Claims are `LEGACY_UNLEASED` | Rendered simply as `ACTIVE` | Separate observation from authority |
| Provider mutation is detectable | `updated_at` and body digest ignored | Comment-ID/digest checkpoint comparison |
| One seed snapshot only | Every snapshot may replace state | Snapshot cardinality refusal |
| Stable message/event identity | Message IDs ignored | Idempotency and body-conflict checks |
| JSON, filters, cutoff and exit classes | Markdown only | Formal command/output contract |
| Projection cannot grant | Output calls itself truth | Projection-only contract plus negative test |
| Independent fixtures and gate | None | Tests plus deterministic repository gate |

## 4. Exact Stage A implementation scope

### 4.1 Fixed-name doctrine and runbook files

Update these fixed-name index documents in place, with current dated revision headers where
their format requires one:

```text
roles/ORG-CHART.md
roles/BOOT-MASTER.md
roles/BOOT-SPARRING.md
roles/BOOT-PRINCIPAL.md
roles/BOOT-STEWARD.md
roles/BOOT-SUBAGENT.md
roles/COMMS-FAQ.md
roles/BRANCH-IDENTITY.md
roles/TOOL-RUNBOOK.md
```

Every one must state consistently:

- issue #182 is mutable transport and diagnostic provider evidence;
- a claim is not organizationally authoritative merely because it was filed;
- no row-transcription PR exists;
- handles are aliases, never authority tokens;
- current observations carry `LEGACY_UNLEASED`;
- all roles use one strict resolver command;
- an ambiguous exclusive seat refuses rather than selecting a winner;
- only Stage B's accepted journal/lease substrate can grant membership authority.

### 4.2 Append-only resolver implementation

Do not edit `tools/seat-registry/render_orgchart.py` in place. It is a script, and script
artifacts are append-only under doctrine. Retain it as historical v1 diagnostic code and
create a new uniquely named implementation, proposed path:

```text
tools/seat-registry/resolve_orgchart_v2.py
```

All live docs point to v2 after the change. The v1 file remains reachable only as history
and is explicitly identified as retired diagnostic prior art.

The v2 resolver must:

1. fetch or read a supplied issue-comment fixture;
2. identify events by stable GitHub comment ID plus canonical message ID;
3. record comment author login/numeric ID, `created_at`, `updated_at` and body digest;
4. validate canonical envelope, `OCCUPANCY` type, exact ECHO and controlled transition;
5. validate required claim/release fields and controlled status values;
6. compare declared subject to observed comment author without treating legacy transcriber
   records as self-authenticated;
7. detect same message ID with different body, conflicting immutable handle reuse and
   non-idempotent duplicate events;
8. permit exactly one seed snapshot and refuse every later snapshot;
9. use stable ordering by server timestamp plus comment ID;
10. detect multiple live observations for one exclusive `(project, seat)`;
11. retain invalid/legacy observations as findings rather than silently ignoring them;
12. carry cutoff, source digest and findings in every projection;
13. expose no grant, lease, bind, acceptance or authority-writing verb.

### 4.3 Command contract

Stage A is currently authorized in the org corpus, not as a cross-repository ZEO package
release. The initial canonical invocation is therefore the exact org-local v2 command,
documented once in `TOOL-RUNBOOK.md`, for example:

```bash
python3 tools/seat-registry/resolve_orgchart_v2.py --project ducktyper --json
python3 tools/seat-registry/resolve_orgchart_v2.py --handle dtm2 --json
python3 tools/seat-registry/resolve_orgchart_v2.py --self --json
```

Required selectors:

```text
--json
--self
--handle <handle>
--project <project>
--cutoff <RFC3339>
--repo <owner/name>
--issue <number>
--fixture <path>
```

`--fixture` is mandatory for deterministic tests. Network and fixture inputs flow through
the same parser/fold code.

A later `zeo seat status` packaging change belongs to the governed zeo-release path. Stage
A does not silently modify the zero-employee product package merely to obtain a shorter
command.

### 4.4 Exit contract

The accepted ruling names exits `0/1/2`; the dossier describes four semantic outcomes.
Resolve that apparent mismatch as follows:

```text
0  unique routing observation produced
1  provider, authentication or internal tool failure
2  absent, stale, invalid or ambiguous observation
```

Exit 0 never means authorized. It means only that the requested diagnostic routing
observation is unique enough to display.

On exit 2, the resolver still emits machine-readable findings and any safely displayable
observations. It must not hide the two sides of an ambiguity.

### 4.5 JSON projection contract

Minimum top-level shape:

```json
{
  "schema_version": 1,
  "source": {
    "repo": "rodriveracom/org-zeroemployeeorg",
    "issue": 182,
    "cutoff": "<RFC3339>",
    "digest": "sha256:<hex>"
  },
  "decision": "OBSERVED|REFUSED",
  "authority_class": "LEGACY_UNLEASED",
  "observations": [],
  "findings": []
}
```

Each observation carries handle, project, seat, binding, provider, declared subject,
observed author login/numeric ID, lifecycle text, comment/message identity, timestamps,
body digest and classification.

Minimum deterministic finding codes:

```text
SEAT_OCCUPANCY_AMBIGUOUS
REGISTRY_EVENT_INVALID
REGISTRY_MESSAGE_ID_CONFLICT
REGISTRY_HANDLE_IDENTITY_CONFLICT
REGISTRY_SUBJECT_MISMATCH
REGISTRY_STATUS_INVALID
REGISTRY_TRANSITION_INVALID
REGISTRY_SNAPSHOT_REPEATED
REGISTRY_COMMENT_MUTATED
REGISTRY_OBSERVATION_STALE
REGISTRY_PROVIDER_FAILED
```

### 4.6 Desired-topology input

Ambiguity cannot be detected honestly without knowing which seats are exclusive. Stage A
must consume one versioned, read-only desired-topology fixture/catalog rather than infer
exclusivity from issue comments. It contains at least organization, project, seat kind,
exclusive flag and handle prefix. It grants nothing and is not a runtime registry.

Proposed bounded home:

```text
tools/seat-registry/fixtures/seat-definitions-v1.json
```

This is compatibility input for v2. Stage B later replaces it with governed
SeatDefinition contracts; Stage A must not create a rival mutable catalog.

## 5. Independent fixtures and tests

Proposed new paths:

```text
tools/seat-registry/fixtures/issue-182-through-5487803292.json
tools/seat-registry/fixtures/issue-182-through-5487803292.expected.json
tools/seat-registry/fixtures/seat-definitions-v1.json
tools/seat-registry/test_resolve_orgchart_v2.py
```

The expected projection is independently authored from the accepted doctrine. It must not
be generated by either renderer.

Required Stage A cases:

1. the pinned live issue #182 sequence;
2. two ACTIVE claims for one exclusive seat;
3. conflicting reuse of the same handle;
4. duplicate identical message/event replay;
5. same message ID with different bytes;
6. wrong comment author/numeric subject;
7. unknown status and missing required field;
8. legacy release-through-claim;
9. release of an unknown handle;
10. second snapshot;
11. malformed snapshot;
12. edited comment versus checkpoint digest;
13. deleted prior comment versus checkpoint;
14. provider unavailable;
15. stale cutoff;
16. deterministic replay/source digest;
17. projection cannot grant authority and exposes no grant verb.

The pinned live expected result includes:

```text
ducktyper/master/dtm2       LEGACY_UNLEASED unique observation
ducktyper/principal/dtp1    LEGACY_UNLEASED unique observation
ducktyper/sparring/dts2     LEGACY_UNLEASED unique observation
zero-employee/sparring      CONFLICT with zes2 and zes3, exit 2
```

## 6. Repository gate and path-fence correction

The accepted ruling asks for a repository gate but names only `roles/` and
`tools/seat-registry/` in its Stage A fence. A real CI gate requires one `.github/`
path. Master must declare this exact additional shared path in the Stage A packet before
mutation:

```text
.github/workflows/seat-registry.yml
```

The workflow runs the offline fixture suite on pull request and main. It does not query
live GitHub: live-provider behavior is a smoke instrument, while deterministic CI uses the
pinned fixture.

This is the only path-fence expansion authorized by this briefing. Master must not fold
unrelated workflow cleanup into the change.

## 7. Acceptance boundary

Stage A is accepted only when all of the following are true:

1. every live org document names one v2 resolver and none commands row transcription;
2. no live doctrine calls issue #182 truth, append-only or immediately authoritative;
3. the pinned live fixture returns exit 2 for the `zes2`/`zes3` conflict and preserves
   both observations;
4. unique DuckTyper rows resolve only as `LEGACY_UNLEASED` routing observations;
5. invalid events produce deterministic findings and never disappear silently;
6. a second snapshot refuses;
7. duplicate message IDs are idempotent only when bytes match;
8. edit/delete drift produces transport-integrity findings;
9. JSON and Markdown projections derive from the same typed result;
10. all outputs carry cutoff and source digest;
11. exit 0 is documented and tested as observation, never authority;
12. the v2 command contains no grant/bind/lease/accept verb;
13. offline fixture tests pass in the repository workflow;
14. running v1 and v2 against the pinned fixture demonstrates the paid failure: v1 green,
    v2 `SEAT_OCCUPANCY_AMBIGUOUS`;
15. Sparring reviews the exact PR head and independently reproduces the conflict/refusal.

## 8. Must not

Stage A must not:

- implement coordinator-issued leases, epochs or fencing tokens;
- implement heartbeats, `UNKNOWN → EXPIRED`, or takeover;
- allocate handles transactionally;
- write an accepted organizational event journal;
- treat a local checkpoint as authority;
- authorize messages, worktrees or external effects;
- infer that `zes2` ended or choose `zes3` merely because it is newer;
- delete or rewrite the v1 script;
- modify `internal/organization/` or `cmd/zeo/organization.go`;
- create a second database or handle service;
- claim Unit 4A or org-chart membership closure.

Those are Stage B and remain under Unit 4A sequencing. The current Go organization code is
prior substrate, not proof that renewable SeatLease/epoch semantics already exist.

## 9. Master execution order

1. File a Stage A SOW/design citing the accepted R-OC ruling and this brief.
2. Declare the exact path fence from sections 4–6 against a fresh `origin/main`.
3. Land pinned input and independently authored expected fixtures first.
4. Add v2 parser/fold and make the paid live ambiguity fixture red-to-green by the new
   contract, not by changing expected data.
5. Add JSON/selectors/exits and negative authority surface.
6. Reconcile all doctrine consumers in one pass.
7. Add the narrowly scoped offline workflow.
8. Run fixture suite, full corpus governance gate and diff checks.
9. Push one review-ready PR and request exact-head Sparring verdict.
10. Do not dispatch or begin Stage B from Stage A acceptance.

## 10. Resting state

This briefing is `ACTIVE`: the already-cosigned Stage A compatibility work is ready for
Master chartering. No execution has occurred, no worktree has been declared, and no Stage B
clock is armed by these bytes.
