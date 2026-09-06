---
sow: lca-p1a-production-facts
n: 1
schema_rev: 17
project: zero-employee
incarnation: 7a0f21c6
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06; Principal zep5 commission against org issue 224 comment 5557270886"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Production effects are stopped: runtime PR 74 head 32fdcb0f cannot carry reviewed endpoint/controller/session identities unchanged into launch, has no coordinator issuance source or renewable endpoint ownership, and exposes no atomic triad enrollment transaction."
next_three_acts: ["re-fetch runtime PR 74 and independently inspect the repair delta for exact identity carry-through, uniqueness and canonical-worktree checks", "after a repaired exact head is accepted, reserve all non-provider identities and review one Codex allocation intent without dispatch", "only after a provider-returned Codex thread receipt completes an exact triad packet, obtain independent final review and a separate production-effect authorization"]
restaufwand: "one repaired runtime head; exact-head independent review; coordinator-issued identity reservations; one separately authorized Codex thread allocation receipt; complete effect-free admission validation; one final review; one explicit production-effect authorization; transactional enrollment and renewable controller ownership proof"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-facts
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-lca-p1a-production-facts
branch: stream/lca-p1a-production-facts/sow-01
last_host: matormini-01
last_head_sow_repo: 2d451de61a8c0bc0d363595151ee87467020808a
last_head_work_repo: 2d451de61a8c0bc0d363595151ee87467020808a
done_when: "zeo doctor projects/zero-employee/sow/lca-p1a-production-facts/lca-p1a-production-facts-SOW-01-exact-production-admission-facts-held.md -> SOW READY; production roots and all three proposed worktree paths remain absent; no lifecycle/provider/occupancy state changes"
ledger:
  - claim: current-production-ground-is-empty-and-canary-is-not-production
    state: HELD
    commit: rodriveracom/zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "launchctl print plus pinned binary endpoint/control list at the recorded canary root -> daemon PID 11318 and only zeroemployeeorg-canary2 records; test probes -> exact default production runtime and binding roots ABSENT"
    gate: "no production state was created or inferred from the canary"
  - claim: exact-legacy-seat-facts-are-known-but-liveness-is-not
    state: HELD
    commit: 2d451de61a8c0bc0d363595151ee87467020808a
    check: "GitHub issue 182 fetched to exhaustion -> zep5, zem7, zes6 and zes7 latest matching registry rows reproduced; issue 224 fetched to exhaustion -> Operator reports Master and Sparring offline"
    gate: "issue 182 is provider evidence and legacy occupancy projection, never runtime authority or liveness"
  - claim: runtime-pr74-exact-admission-carry-through-is-not-production-safe
    state: HELD
    commit: rodriveracom/zero-employee@32fdcb0f2426252121298e7b9770226465205a27
    check: "source trace from admission.go required IDs to cmd/zeo/main.go endpoint.launch -> endpoint and controller IDs are generated inside launch; no renewal or triad transaction path found; independent review additionally found duplicate identity and symlink-alias acceptance"
    gate: "Principal accepted the carry-through mismatch as P0 and stopped enrollment pending a repair"
  - claim: provider-and-github-state-refetched-at-current-cutoff
    state: HELD
    commit: 2d451de61a8c0bc0d363595151ee87467020808a
    check: "gh pr view/list -> org PR 540 at e54a9950 and runtime PR 74 at 32fdcb0f, both OPEN and REVIEW_REQUIRED; gh api user -> matorclawson/261499607; runtime origin/main -> bffe47fb"
    gate: "provider state is navigation, not effect authority"
---

# LCA-P1A production facts SOW-01 — exact packet held before effects

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Outcome

This is the durable, secret-free facts packet for the first production enrollment of the
zero-employee Principal/Master/Sparring triad. It is grounded against runtime PR #74 head
`32fdcb0f2426252121298e7b9770226465205a27`, protected runtime main
`bffe47fb46f3f1e81bc77641fa075fe97508f5ec`, protected org main
`2d451de61a8c0bc0d363595151ee87467020808a`, org PR #540 head
`e54a9950724b6b01ca6c2d236c46313780f66743`, and issues #182, #222 and #224 fetched to
exhaustion on 2026-09-06.

It is not a launchable admission plan. Production enrollment remains stopped. No provider
allocation, runtime-root creation, binding append, endpoint registration, daemon installation,
occupancy mutation, supervision policy, rotation, worktree creation, branch creation, cleanup,
or GitHub setting was performed.

The Operator-reported priority-one brief remains undelivered: no exact path, commit, URL or body
was reachable. This packet does not reconstruct it from feedback or summaries.

## 2. Global production facts

| Field | Exact value or state | Ground and disposition |
|---|---|---|
| schema | `1` | `internal/lifecycle/admission.go:20` |
| organization | `zeroemployeeorg` | current corpus and accepted LCA decision |
| project | `zero-employee` | current project identity |
| declared seats | `operator,principal,master,sparring` | `internal/lifecycle/admission.go:87-92`; only three managed endpoints are admitted |
| production runtime root | `/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000` | exact default in `cmd/zeo/main.go:629-635`; path was absent at cutoff |
| binding root | `/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000/bindings` | the canary uses `<runtime-root>/bindings`; exact production path was absent at cutoff |
| binding source | Unit 2D-I `internal/organization` accepted-event journal at the binding root | issue #182 is only legacy provider evidence; the source root has not been initialized |
| managed daemon | one production daemon rooted only at the production runtime root | current installed canary binary and root remain synthetic and must not be repurposed |
| Claude permission mode | `bypassPermissions` | chosen for unattended persistence only inside the three isolated worktrees; `docs/actor-lifecycle.md:20-25` |
| Principal Codex approval policy | `never` | no human prompt may wedge the standing controller |
| Principal Codex sandbox | `workspace-write` | least scope that permits governed durable acts inside the isolated worktree; never inherit this interactive session's ambient mode |
| controller ownership | one daemon process owns all three runtime process incarnations; each endpoint has a distinct reviewed `controller_...` ID | IDs are UNRESOLVED until a no-effect reservation receipt exists |
| endpoint ownership TTL | requirement: renewable lease, monotonic fence, and renewal before expiry; proposed duration `24h` with renewal no later than `12h` | R-OC3 requires renewable ownership; current code defaults to `24h` but exposes no renewal path, so this remains a closed gate |
| standing supervision | immutable `10m` policy naming these exact three endpoints | LCA-P1B only, after successful triad enrollment; no policy exists now |

The runtime root is exact because it is the runtime's code-defined production default, not because
it already exists. Absence is the current truth. Creation of that directory is itself part of a
later authorized installation effect.

## 3. Exact seat facts and unresolved receipt fields

### 3.1 Principal — zep5

| Field | Value |
|---|---|
| seat / handle | `principal` / `zep5` |
| legacy registry binding | `principal-zeroemployee-zep5-20260906-codex` |
| provider | `codex` |
| GitHub subject | `matorclawson/261499607`, reobserved by `gh api user` at cutoff |
| worktree path | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-principal-zep5` |
| branch | `runtime/production/principal-zep5-20260906` |
| worktree/branch current state | both absent/free at cutoff; must be created from the then-current protected org main and proven clean, canonical and non-symlinked |
| approval / sandbox | `never` / `workspace-write` |
| provider session | **UNRESOLVED** — must be the exact `thread.id` returned by one reviewed `thread/start` allocation |
| Codex allocation ID and requested time | **UNRESOLVED** — must come from one immutable intent reservation and exact future RFC3339 timestamp |
| binding event, runtime and capsule IDs | **UNRESOLVED** — require a coordinator-issued reservation receipt; the legacy registry string is not a Unit 2D-I authority event |
| endpoint and controller IDs | **UNRESOLVED** — require effect-free reservation and exact carry-through into launch |
| lease epoch | `1` only if the new binding source remains empty at the authorization boundary; otherwise re-read and require the exact next epoch |

The current interactive Principal thread and its clean detached orientation worktree at
`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-successor-20260906`
are observation ground, not safe admission inputs. PR #74 requires a fresh provider-native Codex
thread allocation and deliberately refuses a hand-entered existing thread.

### 3.2 Master — zem7

| Field | Value |
|---|---|
| seat / handle | `master` / `zem7` |
| legacy registry binding | `master-zeroemployee-zem7-20260903-1656` |
| provider / agent | `claude-code` / `zeo-master` |
| GitHub subject | `matorclawson/261499607` |
| worktree path | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-master-zem7` |
| branch | `runtime/production/master-zem7-20260906` |
| worktree/branch current state | both absent/free at cutoff; create fresh from then-current protected org main; do not reuse the clean but historical `master-zem7` or `master-zem7-handover-final` worktrees |
| Claude permission | shared daemon mode `bypassPermissions` |
| provider session | **UNRESOLVED** — future UUID reservation/launch receipt; no historical session is inferred from occupancy |
| binding event, runtime, capsule, endpoint and controller IDs | **UNRESOLVED** — require one coordinator reservation receipt and exact launch carry-through |
| lease epoch | same closed-boundary rule as Principal |

The Operator reports the actor offline. The ACTIVE registry projection is occupancy history only.

### 3.3 Runtime-review Sparring — zes7

| Field | Value |
|---|---|
| seat / handle | `sparring` / `zes7` |
| legacy registry binding | `sparring-zeroemployee-7-20260903` |
| provider / agent | `claude-code` / `zeo-sparring` |
| GitHub subject | numeric identity `210677307`; current observed login for that identity is `profrod-sparring`, while the zes7 claim used its earlier login `profrod-ai` |
| worktree path | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-sparring-zes7` |
| branch | `runtime/production/sparring-zes7-20260906` |
| worktree/branch current state | both absent/free at cutoff; create fresh from then-current protected org main and prove canonical/non-symlinked |
| Claude permission | shared daemon mode `bypassPermissions` |
| provider session | **UNRESOLVED** — future UUID reservation/launch receipt |
| binding event, runtime, capsule, endpoint and controller IDs | **UNRESOLVED** — require one coordinator reservation receipt and exact launch carry-through |
| lease epoch | same closed-boundary rule as Principal |

The login must be reobserved under the actual Sparring credential at authorization time; numeric ID
is the rename-stable identity. The Operator reports this actor offline.

### 3.4 Explicit exclusion — zes6

`zes6` is not the runtime-review Sparring and must not appear in this triad. Its latest row is
`sparring-zeroemployee-zes6-org-reconciliation-20260903`, provider `Codex`, subject
`profrod-sparring/210677307`, scope **org PR-queue reconciliation**. Registry comments
`5519729250`, `5529160231`, and `5530479081` explicitly distinguish zes6 from zes7, whose scope is
**zeo-runtime strategy/delivery review**. Sharing a numeric GitHub identity does not merge their
scopes, processes, bindings, or worktrees.

## 4. Closed correctness gates on runtime PR #74

The accepted implementation head is code-ready but not production-carry-through-ready:

1. `ProductionAdmissionPlan` requires exact endpoint and controller IDs
   (`internal/lifecycle/admission.go:33-50`), while `actor endpoint launch` generates different
   values inside the effect (`cmd/zeo/main.go:157-160`). It also generates Claude session UUIDs
   when omitted (`cmd/zeo/main.go:146-151`). A reviewed plan therefore cannot mechanically govern
   the exact launch.
2. Binding, runtime and capsule IDs are caller-supplied opaque strings. No public coordinator
   reservation/mint verb exists, despite the filed R-OC3 decision requiring coordinator-issued
   renewable identity and fencing.
3. Independent review found the validator accepts duplicate runtime IDs, capsule IDs, worktrees
   and external subjects, and accepts symlink aliases of one worktree. Canonical, pairwise-distinct
   isolation is not yet proven.
4. The real registry facts expose an architectural edge: zep5 Principal and zem7 Master both use
   `matorclawson/261499607`. A blanket all-endpoint subject-uniqueness rule would reject the real
   triad. Independence must be ruled precisely—at minimum Sparring/reviewer numeric identity must
   differ from the reviewed actor—rather than guessed.
5. Endpoint ownership defaults to 24 hours; `Controller.Issue` rejects an expired endpoint and
   daemon restore skips it, but no renewal path exists. A static long TTL would evade rather than
   implement R-OC3.
6. Binding appends and endpoint launches are one-at-a-time. There is no atomic triad enrollment
   transaction or automatic rollback, so a mid-sequence failure can leave a partial production
   roster in an append-only journal.
7. The prior HELD SOW's example adds unsupported `--runtime-root` to `actor admission prepare`, and
   its test-name prose does not exactly match the test symbols. The repair must correct the durable
   record rather than silently relying on intent.

Principal zep5 accepted item 1 as P0 and held production enrollment. Items 2, 4, 5 and 6 were sent
immediately as additional safety blockers. A repaired runtime head and an append-only corrected org
SOW are prerequisites; this file does not predict their hashes.

## 5. Staged no-effect-to-effect procedure

Every stage ends at a durable boundary. No later stage inherits authorization from an earlier one.

1. **Repair review — no effect.** Re-fetch PR #74. Review only the exact delta from `32fdcb0f`.
   Require exact plan-to-launch identity carry-through, canonical distinct worktrees, precise
   independence semantics, coordinator-issued reservations, renewable ownership, atomic/compensated
   triad behavior, corrected command documentation and truthful test references. Red or unknown is
   `HELD`.
2. **Provisioning facts — local repository effects only, separately authorized.** Create the three
   named worktrees and branches from one protected org-main cutoff. Prove real paths, clean trees,
   distinct inodes/roots, non-symlink containment and no shared writable checkout. Reserve exact
   binding/runtime/capsule/endpoint/controller identities through the repaired no-effect mechanism.
   Do not initialize the production runtime root or call a provider.
3. **Codex allocation-intent review — no provider effect.** Materialize one secret-free immutable
   intent naming the exact Principal worktree, `approval_policy=never`,
   `sandbox=workspace-write`, reserved `codexallocation_...` and exact request time. Independently
   review its bytes. No `thread/start` yet.
4. **Codex provider allocation — one bounded provider effect under its own authorization.** Call
   `thread/start` exactly once. Store only the provider-returned `thread.id`. Provider rejection is
   `REFUSED`. Timeout, closure, malformed reply, process loss, recovered intent without terminal,
   or uncertain dispatch is terminal `HELD`: never retry, never admit, never substitute the current
   interactive Principal thread.
5. **Completed triad plan — no enrollment effect.** Insert the exact allocation receipt and all
   reserved identities into one secret-free plan. Reobserve protected heads, roots, canonical
   worktrees, current numeric subjects, empty-or-exact binding projection and lease epochs. Run the
   repaired admission preparation; its output must be byte-identical to the reviewed input and must
   name no credential.
6. **Final independent review — no effect.** Bind the verdict to the exact runtime implementation
   head, admission-plan digest, Codex allocation receipt, worktree heads, identity-reservation
   receipt, binding-root state and expiry/renewal policy. Any drift returns to stage 5.
7. **Production-effect authorization.** Only a new explicit authorization may initialize the
   production runtime/binding roots, append the exact triad bindings, install/start the one daemon,
   launch/register the exact three endpoints, and then create the immutable ten-minute supervision
   policy. The effect path must either commit the triad atomically or leave an explicit HELD record
   and execute only a pre-reviewed compensating supersession; it must never delete journal history
   or infer cleanup authority.

## 6. Rollback and HELD behavior

- Before provider allocation, rollback is “do nothing”: preserve reviewed artifacts and create no
  runtime authority.
- After an allocated Codex thread but before enrollment, retain the allocation record and leave the
  thread unbound/unregistered. It has no seat authority. Do not reuse it with changed worktree,
  approval or sandbox facts.
- An ambiguous Codex dispatch is terminal `HELD`. Observation-only reconciliation may later prove a
  provider outcome, but blind retry and admission are forbidden.
- Any changed protected head, subject, worktree real path, plan digest, reservation, binding epoch,
  implementation head or review verdict invalidates the effect authorization.
- Any partial binding/endpoint result is `HELD`, not success. Do not release legacy registry rows,
  claim liveness, enable supervision or clean predecessor resources. Recovery must append exact
  compensating authority events under an independently reviewed plan.
- Canary root, records, PID `11318`, worktrees and launchd job remain untouched and retain only
  synthetic evidentiary value.

## 7. Tooling drift and verification boundary

The org corpus still has no root `Makefile`, so mandated `make verify` cannot be run or claimed.
The existing cold-start instrument stops after its SOW-01 and cannot append this stream's later
facts. Those are separate priority-one corpus-tooling drifts, not permission to weaken admission.

This exact SOW is gated instead by `sow-lint`, `zeo doctor`, commit-check and explicit checks that
the production roots and three proposed worktree paths remain absent. The runtime implementation's
green CI is necessary but not sufficient; runtime PR #74 remains `REVIEW_REQUIRED` and production
effects remain forbidden.

## 8. Resume pointer and channel audit

Resume by fetching runtime PR #74 and org PR #540 again. Do not use their current provider states as
future facts. Review the repaired runtime delta before filling any UNRESOLVED cell. The first safe
future mutation is not enrollment; it is separately authorized creation of isolated worktrees and
effect-free identity reservations, followed by review of the Codex allocation intent.

All decisions, ruling requests and material findings from this session are filed in this SOW chain:
**yes**. The production subject-independence collision and issuance/renewal/atomicity gaps were also
routed immediately to Principal zep5; chat delivery does not replace this durable record.
