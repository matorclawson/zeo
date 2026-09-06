---
sow: production-admission-prereqs
n: 1
schema_rev: 17
project: zero-employee
incarnation: eb94f4ad
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06; Principal decision msg_0eaf2ac1-e9e6-4fe5-924a-a61c9d6b34c6 at org issue 224 comment 5560161182"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Recon grounded the production roots, worktrees, accepted build, daemon/socket procedure, capsule gap, and Principal transition; the Principal chartered two repairs while existing-thread adoption remains undecided and no production effect is authorized."
next_three_acts: ["independently review the chartered binding-root and capsule implementation at one exact runtime head", "Principal decides the active zep5 provider-thread transition without trusting environment presence or creating a duplicate Principal", "after both gates pass, refresh every production absence, ref, worktree, subject, build, socket, and canary fact before requesting production authorization"]
restaufwand: "one accepted prerequisite-repair head; one Principal-thread transition decision and any required implementation; refreshed preflight; separate production-effect authorization"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-admission-prereqs
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-production-admission-prereqs
branch: stream/production-admission-prereqs/sow-01
last_host: matormini-01
last_head_sow_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
last_head_work_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
done_when: "zeo doctor projects/zero-employee/sow/production-admission-prereqs/production-admission-prereqs-SOW-01-production-admission-prerequisite-recon-held.md -> SOW READY; production root and worktrees remain absent; PID 11318 remains the canary"
ledger:
  - claim: prerequisite-ground-is-exact-and-effect-free
    state: HELD
    commit: rodriveracom/zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "filesystem, git ls-remote, ps, launchctl, and exact-source probes -> production root, production daemon, three worktrees, and three branches absent/free; canary PID 11318 unchanged"
    gate: "dated cutoff only; refresh before effects"
  - claim: build-and-daemon-plan-is-grounded
    state: HELD
    commit: rodriveracom/zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "source trace -> daemon install owns runtime-root/service and plist; daemon run owns the coordinator fence and <runtime-root>/service/zeo.sock; reservation requires existing roots, worktrees, and capsules"
    gate: "accepted SHA is PR 74 head, not runtime main; no build/install/start is authorized"
  - claim: capsule-and-binding-forks-have-a-separate-repair-decision
    state: HELD
    commit: e32012b1c51220c1dabaa4547b3a4f362d7f8494
    check: "issue 224 comment 5560161182 -> manual binding mkdir rejected; daemon install bootstrap and zeo.production-admission-capsule/v1 specified"
    gate: "implementation/review only; no production provisioning"
  - claim: active-principal-transition-is-unresolved
    state: HELD
    commit: rodriveracom/zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "runtime trace -> thread/start is the sole issuance path and VerifyCodexAllocation refuses hand-entered sessions; environment variable names provide no coordinator receipt"
    gate: "no fresh thread may duplicate the active Principal"
  - claim: org-project-gate-remains-unavailable-at-this-base
    state: HELD
    commit: e32012b1c51220c1dabaa4547b3a4f362d7f8494
    check: "make verify -> No rule to make target verify"
    gate: "SOW lint and zeo doctor remain required and pass; the missing org gate is reported, never bypassed"
---

# Production admission prerequisites SOW-01 — grounded plan held before effects

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Outcome

This is the read-only prerequisite record for the first production enrollment of the
zero-employee Principal, Master, and runtime-review Sparring. It is grounded against org remote
main `e32012b1c51220c1dabaa4547b3a4f362d7f8494`, accepted runtime
`f7ad850d1416ef75c4326d0cb20e826fbda47c2a`, production-facts PR #543 commit
`8aec1889af14ab62bffe15c86f59df891d4eea2e`, and lifecycle SOWs 01 through 05.

No production root, worktree, branch, capsule, daemon, socket, reservation, provider session,
endpoint, occupancy, supervision, or rotation was created. The synthetic canary was not signaled,
stopped, restarted, repurposed, or written.

The org root at this exact base has no `make verify` target. The attempted mandated gate failed
with `No rule to make target verify`; this known corpus-tooling drift is reported, not converted
into a pass. The exact SOW passes its available `sow-lint` and `zeo doctor` gates.

Principal decision `msg_0eaf2ac1-e9e6-4fe5-924a-a61c9d6b34c6` is at
<https://github.com/rodriveracom/org-zeroemployeeorg/issues/224#issuecomment-5560161182>.
It charters safe product-owned binding bootstrap and an initial capsule schema, but leaves the
active Principal transition undecided and authorizes no production or provider operation.

## 2. Absence and canary ground

The code-defined production root and binding root were absent:

- `/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000`
- `/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000/bindings`

The default plist `/Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.plist` and launchd
service `gui/501/org.zeroemployee.zeo` were absent. The three paths and six branch refs in §3 were
free. Those are cutoff observations, never effect authority.

PID `11318` and `launchctl print gui/501/org.zeroemployee.zeo.canary2` still agreed on the pinned
binary `/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`, runtime root
`/Users/rodbot/Library/Application Support/Zero Employee Canary 2`, explicit
`bypassPermissions`, and socket `<canary-root>/service/zeo.sock`. The canary is synthetic evidence,
not a production bootstrap source.

## 3. Worktree plan

After a fresh remote-main cutoff and separate authorization, create all three from the same exact
remote ref:

| Seat | Canonical path | Branch |
|---|---|---|
| Principal `zep5` | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-principal-zep5` | `runtime/production/principal-zep5-20260906` |
| Master `zem7` | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-master-zem7` | `runtime/production/master-zem7-20260906` |
| Sparring `zes7` | `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-sparring-zes7` | `runtime/production/sparring-zes7-20260906` |

Require clean trees, exact equal heads, canonical non-symlink realpaths, distinct roots/inodes, and
no shared writable checkout. Drift or collision is `HELD`.

## 4. Reviewed build and daemon plan

Runtime `f7ad850d...` is `refs/pull/74/head`, not runtime main. The established canary pattern is:

1. detached build worktree at the full SHA;
2. `make verify` and `make build-go` there;
3. install the binary under `/Users/rodbot/.local/lib/zeo/` using the existing
   `zeo-operational-<short-sha>` convention;
4. record full source SHA, binary SHA-256, permissions, and `go version -m`;
5. install/start label `org.zeroemployee.zeo` at the exact production root with explicit
   `bypassPermissions`; and
6. require installed/loaded/running, owner-only root/service, and mode-`0600` socket exactly at
   `<runtime-root>/service/zeo.sock`.

Accepted source proves daemon install writes the plist and service directory; daemon run creates
lifecycle state and owns the fence/socket. It did not create `bindings`, yet reservation required
that directory to exist. The Principal rejected manual mkdir and chartered daemon install to
create it idempotently as owner mode `0700`, refusing symlinks, wrong type/owner, or unsafe mode.
That repair requires independent exact-head acceptance before this plan can execute.

## 5. Capsule decision

Canary endpoints have capsule IDs but null refs/digests. Accepted production admission previously
hashed opaque existing files and parsed no schema. `zeo.boot-capsule/v1` is rotation-only and
requires a rotation, accepted handover, provisional binding, and epoch, so it cannot honestly be
reused for initial admission.

The Principal therefore defined canonical JSON `zeo.production-admission-capsule/v1`, with exact
organization/project, seat/handle/provider/subject, repository/worktree/branch/head, accepted
runtime SHA, authority message, bounded `first_acts`, and bounded `must_not`. It contains no minted
binding, runtime, capsule, endpoint, controller, allocation, or provider-session ID, avoiding a
reservation cycle. The separately chartered repair must reject unknown, noncanonical,
secret-shaped, mismatched, aliased, or drifted inputs and bind the reservation to exact bytes.
No capsule path or bytes exist yet.

## 6. Principal transition remains held

The environment exposes the names `CODEX_SESSION_ID` and `CODEX_THREAD_ID`; values were neither
read nor trusted. Presence is not provider attestation, coordinator issuance, or binding evidence.
The inherited `ZEO_INSTANCE_ID` resolves to another stale Master instance and is unusable.

Accepted runtime records only provider-native `thread/start` allocation and deliberately rejects a
hand-entered thread in `VerifyCodexAllocation`; it exposes no adopt/import method. A fresh
allocation while `zep5` remains active would duplicate the Principal thread. The safe fork is:

- implement and review provider-validated coordinator adoption plus an atomic bootstrap-to-managed
  transition without launching a second session; or
- hand over and stand down the current Principal at a proven boundary, then separately authorize
  one fresh allocation.

Principal will decide this from grounded Codex app-server behavior. This SOW does not choose.

## 7. Downstream order and resume

After both repairs and the transition are independently accepted: refresh all facts; create and
verify worktrees/capsules; build, hash, install, and start the daemon; reserve; create the
authoritative Principal allocation/adoption receipt; append three exact Unit 2D-I bindings;
prepare the byte-identical admission plan; obtain independent review; then request a new explicit
authorization before apply or supervision. Accepted source verifies all three bindings before any
provider start.

Resume from the Principal decision, accepted runtime SHA, and this chain. Re-run every absence and
canary probe immediately before later mutation.

All decisions, ruling requests, and findings from this stream are filed in this SOW chain: yes.
