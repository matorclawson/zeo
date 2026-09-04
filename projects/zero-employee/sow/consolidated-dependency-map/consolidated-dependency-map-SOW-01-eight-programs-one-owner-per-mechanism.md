---
sow: consolidated-dependency-map
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
done_when: Every live program has exactly one mechanism owner, a named prerequisite, a
  path lease that collides with no other row, and a durable-state citation; and no two
  rows are represented as advancing at once without a separately chartered executor
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: msg_6fb68cea-054c-4f6e-be38-803c24fc58c2
---

# Consolidated dependency map — one owner per mechanism

Required by briefs 39 and 40 and sequenced as step 3 of brief 42's binding
resumption order. Steps 1 and 2 are discharged: Section C is
`TARGET_INTEGRATED` at work main `c0732cea5ade754fe7abc07e604cedd185503c1d`,
and the Master handover at org main `6f2c8d48ced3707ea6e66713ef7751b4108343f9`.

**Every state below was read from a remote or trunk at authoring time, not from
memory and not from a local worktree.**

## 0. The two rules this map exists to enforce

**One owner per mechanism.** COORD-G0 F3 established that COORD-T0 *is* T0's
live half and COORD-T1 *is* MG-A. A packet minted twice under two names is the
rival-mechanism defect the coordination brief was written to end. Rows below name
the mechanism, not the label it arrived under.

**Disjoint paths do not create an executor.** G0 H5: parallel DD execution
requires a *separately chartered* executor; disjointness is necessary for
parallelism and not sufficient. There is one Master seat and one clock. **No two
rows in this map advance simultaneously.** A schedule showing otherwise would be
a claim about capacity that no seat can honour — the ornamental-instrument class
this fleet catalogued four times on 2026-09-02.

## 1. The map

**Rows are numbered by program, NOT by execution order.** The execution order is
brief 42's binding resumption order, which is not the table's row order — APP-V0
D/E are rows 1–2 by program grouping but run LAST in brief 42's sequence. Read the
cursor below for what executes when.

### Execution cursor

```text
DONE     step 1  APP-V0 Section C integrated + certified   work main c0732cea…
DONE     step 2  Master handover integrated                org main  6f2c8d48…
DONE     step 3  this consolidated dependency map          org PR #353
DONE     step 4  T0 R1/R2/R3 pass → RESTING-DRY-RUN declared        watchdog-t0-orgchart-stage-a SOW-04 (n:4)
NOW  ►   step 5  RIM0 Rev 2 — exact-head preflight + new release   (row 7)
THEN             G0     Integrate brief 47 candidate-freshness disposition
                 APP-D  Concrete GitHub App provider clients,
                        SHA-fenced merge effect                    (row 1)
                 APP-E  Packaging, launchd/service boundary,
                        key custody, runbook                       (row 2)
                 APP-L0 Emit + re-fetch real App-owned checks
                        on a no-merge fixture
                 APP-L1 Execute one governed exact-head merge +
                        post-merge certification fixture
                 LC0-P0 Falsify Woodpecker APP-V0 addon seam
                        against Buildbot fallback — read-only,
                        no repo connect, no OAuth cred, no webhook,
                        no persistent server, no live GitHub effect
                 LC0-S  Create isolated `zeoci` Colima substrate +
                        doctor + backup/retention — excludes
                        `coolify`, never touches active user context
                 LC1    Shadow local CI against hosted Actions
                 LC2    VerificationReceipt + App-owned local-CI
                        projections
                 LC3    Required-check cutover
LATER            T0 live half / COORD-T0                           (row 4)
                 AG1–AG7 after Principal release + lease           (row 5)
                 MG-A after RIM0 disposes                          (row 6)
UNOWNED          DD0/DD1 — needs a chartered executor              (row 8)
```

Merge reconciliation note: PR #383 recorded step 4 as `NOW` and step 5 as
`NEXT`; trunk subsequently completed step 4 and advanced step 5 to `NOW`.
The active cursor above preserves that later state, while PR #383's full
nine-step `THEN` expansion replaces trunk's former two-item APP-V0 D/E
placeholder. History is preserved without presenting two simultaneous `NOW`
rows.

Exactly one row carries `NOW ►` at any time. If two ever do, the map is lying
about capacity — see §0. The THEN block is brief 49's revised sequence
(`projects/zero-employee/briefs/49-principal-local-ci-amendments-and-app-v0-sequence-2026-09-03.md`
§5), added here per that brief's item 7.4 ("Runtime Master adds the sequence and
exclusive ownership rows"). It replaces the prior two-item "APP-V0 D, then E"
placeholder, which understated the distance between here and a live robot — nine
named steps, not two, with LC0-P0 explicitly fenced to read-only research and no
local-CI clock starting while APP-V0 remains a kernel without hands.

**Exclusive ownership, stated once so no row is chartered twice:** APP-D and
APP-E stay Master work under their existing packet — this update does not expand
that lease. LC0-P0 through LC3 belong to the same executor sequence; no seat
opens a parallel local-CI packet ahead of APP-L1 landing. Operator participation
is limited to the key-custody/install verification and required-context settings
ceremonies, at exact accepted bytes, when ready — the Operator does not hand a
key to a model or run a routine effect.

| # | Program | Mechanism owner | Prerequisite | Path lease | Durable state |
|---|---|---|---|---|---|
| 1 | **APP-V0 D** — merge effect + reconciliation | Master (zem5) | C integrated ✅ | `internal/delivery/**`, `cmd/zeo/delivery.go`, minimal `main.go` dispatch | C at work main `c0732cea…` |
| 2 | **APP-V0 E** — registration artifacts + runbook | Master | D gates green | `packaging/github-app/**`, `docs/decisions/autonomous-delivery-app-v0.md` | not started |
| 3 | **T0 ledger pass** — R-1/R-2/R-3 | Master | none (independent) | `projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/` | C1–C4 + F-a all on org main |
| 4 | **T0 live half = COORD-T0** | Master | ledger pass; T0 `RESTING-DRY-RUN` declared | `tools/seat-watchdog/**`, launchd plist | dry-run half integrated; **live half unbuilt** |
| 5 | **AG1–AG7** — governed-artifact durability gates | Master, after Principal release | brief 38 G-deltas; lease issued **before AG1**; **AG4 → consumes A2** | `tools/hooks/**`, CI workflow gate | brief 38 `REMOTE_PRESERVED` at PR #348 |
| 6 | **MG-A = COORD-T1** — governed message gateway | Master, after Principal release | RIM0 disposition | `internal/organization/**` | recon `REMOTE_PRESERVED` at PR #350, `2cc832e6…` |
| 7 | **RIM0 Rev 2** | Master | exact-head preflight + new Principal release | runtime identity paths; PF1's four sites | held behind APP-V0 |
| 8 | **DD0 / DD1** — doctrine distribution | **unassigned — needs a chartered executor** | G0 disposed ✅; DD1 defines admission-lease expiry + fencing before critical releases; **manifest binds a source commit verified integrated on corpus trunk**; signing-key custody = Operator | `zeo-runtime` distribution surface; **corpus trunk remains the authority boundary** | brief 45 at PR #349, `82c7ea19…` |
| A2 | **A2 managed-policy** — ZEO-managed policy distribution, trust, host admission, tamper refusal | **sovereign-agent** (owner of the mechanism) | — | sovereign-agent packet; **not leased by this project** | proposed; **AG4 consumes it, never rebuilds it** |

## 2. Collisions, and why there are none

- **`internal/delivery/**`** — rows 1–2 only, and they are sequential, not parallel.
- **`internal/organization/**`** — rows 6 and 7 both touch it. **They do not run
  together**; RIM0 disposes first, MG-A follows. This is the one genuine
  path overlap in the map and it is resolved by ordering, not by fencing.
- **`Makefile`** — **fenced**. No APP-V0 mutation while zeo-app draft PR #40 is
  open. Verified open at authoring time.
- **`tools/seat-watchdog/**`** — row 4 only. COORD-T0 is not a second packet.
- **`seat-poll`** — three claims exist: C4 made it law, C2 plans to supersede it,
  MG-A plans to supersede it. Ruled: **whichever lands first owns the boot-doc
  retirement, and states that obligation in its own done-when.** Rows 4 and 6.

## 2b. APP-V1 workspace containment binds rows 1–2

Documented and contained at org PR #349. It constrains work I own, so it is stated
here rather than left in a brief:

- **Forced local-worktree retirement is prohibited.**
- **APP-V0 D and E must leave branches and worktrees intact.** Rows 1–2 carry this
  as a hard constraint, not a preference.
- **No bulk legacy cleanup is authorized.**
- Any eventual reconciler must inventory, preserve unique bytes, certify
  integration, and only then retire local resources conservatively — in that order.

This is the same principle as brief 38 §6's *detection is not authority*: finding a
stale worktree does not license removing it.

## 3. Row 8 is the honest one

DD0/DD1 has **no owner**. G0 is disposed and the work is releasable, but H5 is
explicit: parallel execution needs a separately chartered executor and disjoint
leases do not conjure one. Assigning row 8 to this seat would mean either
serializing it behind seven other programs — in which case "parallel" is a
fiction — or claiming a capacity that does not exist.

**If doctrine distribution is wanted sooner, the lever is chartering a stream,
not resequencing the Master.** That is Sparring's phrasing and I adopt it
unchanged.

The signing-key custody act is the Operator's alone: the bootstrap root cannot
come from the release it validates, the same shape as the App private key, which
has not entered any agent context in this rotation.

## 4. What this map does not claim

It does not claim T0 is finished. `RESTING-DRY-RUN` (brief 42) means C1–C4
integrated and F-a cured — **it does not claim a standing LaunchAgent exists,
that restart survival works, or that any live sweep has run.** Row 4 remains the
fleet's smoke detector and remains unbuilt, and every Master-silence incident in
this rotation was caught by a seat choosing to look rather than by an instrument.

It does not claim any row is parallel with any other.

It does not claim a program is durable because a commit exists locally. Rows 5,
6 and 8 read `REMOTE_PRESERVED` — brief 36's vocabulary — and not
`TARGET_INTEGRATED`.
