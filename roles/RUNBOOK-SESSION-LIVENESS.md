# RUNBOOK — SESSION LIVENESS (canonical, all five boot roles route here)

**Created:** 2026-09-01 · **Last-updated:** 2026-09-12 · **Status:** ACTIVE — the single
canonical liveness runbook every boot document points to instead of each carrying its own copy.

> **Go command fold, 2026-09-12:** CLAUDE.md Rev 17 diagnostic/no-authority
> semantics retained. Current examples and source pointers now name the Go runtime;
> the archived C4 support code and replacement evidence are recorded in
> `tools/corpus-verify/org-support-python-retirement-stage-b-20260912-v1.md`.
> This update does not activate a standing service or retire the interim poll loop.

> **What this file is for.** Every arriving actor — Principal, Master, Sparring, Steward, or an
> executing Subagent/Stream — needs one answer to "how do I prove I'm alive and reachable, and
> what does the fleet actually see if I go quiet." This runbook is that one answer. Each boot
> document carries a short SESSION LIVENESS section that links here rather than restating this
> text, so the mechanism is resynced in one place, not five (the exact failure mode C4 exists to
> close — see `roles/ORG-CHART.md`'s restructure note for the same lesson applied to chart tables).

## 0. The state of the mechanism today — read this before anything else

Runtime-owned Go `internal/orgwatchdog` implements the sweep/reconciliation engine, the
typed `StatusProbe`/`StatusReceipt` contract, the 10-minute receipt SLA with the busy exemption,
and the `zeo org-tools watchdog ensure|status|doctor|retire` command surface —
**a fixture-driven diagnostic model, not a live supervisor**. `doctor` requires
`--observation-file`; `status` accepts that fixture and otherwise reports from an
empty observation, never a live launchd probe. `sweep` and `plist` refuse without
`--dry-run`. `ensure` and `retire` return modeled results without loading or retiring
a host service. A dry-run `plist --out PATH` can write the explicitly requested
private output file but does not load it. The Go port's qualification proves none
of a real standing watchdog launchd load, restart-recovery cycle or installed plist.

**This means: this command does not establish a standing LaunchAgent.** The model
has 35 named controls in `zeo org-tools watchdog selftest`, plus runtime-owned Go
package tests, but "the code exists and passes its own tests" is not "the service is running and
survives a logout," and this runbook will not blur that line. SOW-01 §6 is explicit that a check
proving a file exists while the claim asserts survival-through-logout is the banned middle
ground, and file 25 §9's acceptance floor requires a real `launchd` gate plus a restart test
before this changes.

**Consequence for every seat, right now: the interim per-seat poll loop remains the law.** It is
not deprecated, not legacy, not a fallback — it is the only liveness mechanism that actually runs
today. This runbook exists to route boot text to one place, not to retire the loop; retiring it is
gated on the LaunchAgent being proven in evidence (SOW-01 §5.5, R3), and that has not happened.

## 1. What every arriving actor does — the canonical ensure/status gate

This is the one gate every one of the five boot roles points to. It has two halves: the
interim mechanism that is real today, and the native mechanism this packet is building toward.

### 1.1 Today: run the interim poll loop yourself (this is not optional)

1. **At boot, before anything else durable**: force one inbox check —
   `bash tools/seat-poll/seat-poll.sh --seat "<Seat> (<project>)" --handle <handle> --once`
2. **For the whole session**: keep the loop form running backgrounded
   (`--interval 30`), or an equivalent watcher with the same coverage.
3. **Before any clock-relevant filing** (declaration, heartbeat, checkpoint, verdict,
   correction): one more `--once` — never file against a stale view. This is the rule
   SOW-01 §8 names directly: a seat that re-fetches only its own artifacts, and not its
   inbox, will file a stale question — it happened in this very packet, corrected eight
   minutes later, and the fix is mechanical, not attentiveness.

No arriving actor — Principal, Master, Sparring, Steward, or an executing Subagent/Stream —
skips step 1. **No boot document tells the Operator to start this loop.** The seat starts it,
because the seat is the one with shell access to run it; asking the Operator to start a
background loop is asking a human to do a mechanical, repeatable act a session can do itself
every time it boots. The one narrow exception is stated plainly so it is not confused with the
general case: a shell-less Codex-hosted seat that has no way to background a process for its own
session may ask the Operator, once, to start the poller as environment setup for that session —
that is provisioning a missing capability, not asking the Operator to relay a message or stand in
for the seat's own liveness duty.

### 1.2 What the watchdog module already knows how to check (dry-run today, live later)

Use an explicit absolute `ZEO` path to the qualified Go artifact admitted for the
execution venue; the org Makefile records its digest/source requirements. These
examples do not grant host execution or provider authority:

```bash
: "${ZEO:?Set the explicit absolute admitted Go runtime path}"
"$ZEO" org-tools watchdog status --seat "<qualified-seat>" \
  --instance "<instance-id>" --observation-file observation.json --json
"$ZEO" org-tools watchdog doctor --observation-file observation.json --json
```

The supplied observations distinguish plist presence, loaded service, running
process, inbox freshness and heartbeat freshness; "installed" alone cannot prove
the gate (SOW-01 §5.5, probes 11 and 28). `doctor --repair` models safe repair
results but performs no live repair. The actual Go implementation is
`internal/orgwatchdog/doctor.go`; neither command introspects launchd. A future
real observation adapter requires its own qualification before this section changes.

## 2. What a StatusReceipt is, and what it proves

`internal/orgwatchdog/watchdog.go` in the runtime defines the typed contract. A `StatusProbe` goes out when a
seat is due (60 minutes since the last qualifying event, or two due causes coalesced into one
probe — never two separate probes for one seat). A `StatusReceipt` answers it, and is accepted
only if every typed field is present — an `AVAILABLE`/`BUSY`/`BLOCKED` state, evidence, and (for
`BLOCKED`) a blocker owner and a next-wake commitment. A receipt that omits a required field is
refused, not guessed into (probe 13, probe 22 — this is why the Go parser in `internal/orgwatchdog/support.go` exists only to
parse free text into typed fields and refuses rather than invents one it cannot fill).

A `NO_MATERIAL_CHANGE` receipt is valid and healthy — it says "I checked, nothing changed" — and
it advances the **contact** clock only. It never advances the **progress** clock.

## 3. The three clocks (not four) — what actually advances on what

SOW-01 §4.1 corrects an earlier miscount in this packet's own handover: there is no "four
separated clocks." There are three:

- **liveness** (`last_runtime_heartbeat_at`) — advances on a bare `PONG` only.
- **contact** (`last_accountable_contact_at`) — advances on `NO_MATERIAL_CHANGE` or any accepted
  `StatusReceipt`.
- **progress** (`last_material_progress_at`) — advances only on durable evidence: a commit, a
  filed SOW or ruling, an accepted receipt with `material=true`. Never inferred from the other
  two clocks.

A `PONG` alone advances liveness only — availability stays `UNKNOWN` (probe 39). Progress never
moves just because liveness or contact did (probe 41).

## 4. The eight fields, and the one field a compact label may call "last active"

The full detail and JSON surface carries eight non-collapsible timestamp fields (SOW-01 §4.1,
file 28 §2): `last_runtime_heartbeat_at`, `last_accountable_contact_at`,
`last_material_progress_at`, `last_occupancy_change_at`, `last_inbox_read_at`,
`last_durable_act_at`, `next_update_due_at`, `projection_cutoff`. **`last_durable_act_at` is the
only one of these a compact board label may call "last active."** A heartbeat is not a durable
act, and no boot document or dashboard should present one as though it were.

`last_inbox_read_at` advances only after a complete, successful provider scan
(`internal/orgwatchdog/support.go` in the runtime). A provider or credential failure renders inbox health
`AUTH_REQUIRED` (or `UNKNOWN` for other failures), leaves the cursor exactly where it was, and
adds a finding — it can never claim the inbox was read (probe 29, probe 49). This is exactly the
busy-exemption logic applied to reading, not just to answering: a failure to check is recorded
honestly, never rendered as if the check had happened and come back clean.

## 5. Presence: what silence means, and what heartbeat authorizes (both, precisely)

Runtime-owned `internal/orgseatregistry/presence.go` projects five public states plus the two fail-closed
outcomes: `VACANT`, `OCCUPIED-ACTIVE`, `OCCUPIED-QUIET`, `OCCUPIED-UNRESPONSIVE`,
`RELEASED-AWAITING-SUCCESSOR`, and `AMBIGUOUS`/`UNKNOWN` on refusal.

**Silence renders `OCCUPIED-UNRESPONSIVE`, never `VACANT`.** A live claim plus a recorded
liveness failure (R-HB5) is a distinct, occupied state — the seat is not vacated because its
actor went quiet (SOW-01 probe 38, non-goal list §7: "it does not vacate a seat because its actor
is stale or unresponsive"). Only an explicit release or replacement event moves a row out of
occupied.

**A heartbeat grants no authority, ever.** `PONG`, `NO_MATERIAL_CHANGE`, and every field this
runbook describes are diagnostic. They render and they refuse; none of them can approve, merge,
grant a lease, release a seat, re-seat an occupant, or accept an Operator decision (SOW-01 probe
14, probe 47; the Go registry CLI exposes only `status`, `render`, `orgchart` and
`selftest`, with no authority mutation verb). The presence projection is **navigation** — it tells a reader where to look — **not
evidence of authority**, and it grants nothing downstream. Every remote observation it folds is
labeled `LEGACY_UNLEASED` for exactly this reason: so no consumer mistakes a rendered row for a
lease grant.

## 6. Presence lookup — where to look, and what it's for

`"$ZEO" org-tools registry orgchart` prints the best-effort chart from org issue
#182 (the append-only journal `roles/ORG-CHART.md` describes). The strict view is
`"$ZEO" org-tools registry status --seat "<Seat>" --project "<project>"`:
exit 0 for a clean result and exit 2 for a governed refusal (`AMBIGUOUS`,
`AUTH_REQUIRED`, `UNKNOWN`), with typed JSON still on stdout. Input/internal
errors return 1 with a diagnostic, not a fabricated clean view.

`"$ZEO" org-tools registry render --seat "<Seat>" --project "<project>"`
writes local, disposable `.zeo/orgchart-presence.md` and
`.zeo/orgchart-presence.json`; `--no-write` suppresses those files and
`--out-dir DIR` chooses a different view directory. With `--from-file comments.json`,
`render` also requires `--clocks-file clocks.json`; that selects explicit fixture
inputs without a provider read. `orgchart` and `status` accept `--from-file` too.
Without it, the registry reads the existing provider journal; absent credentials
cannot establish a successful observation. No command claims, releases or re-seats
anything — that remains an explicit event on org issue #182.

## 7. The no-authority boundary, stated once more because it is the whole point

Nothing in this runbook's Go watchdog or registry commands can grant,
release, re-seat, merge, or mutate a work repository, accept an Operator decision, or expand a
seat's scope. Every module cited above is diagnostic by construction and is tested to stay that
way (runtime-owned watchdog selftest authority controls and registry fixture tests
retain the original Stage A probe 16 contract). If a future edit to any of these modules adds a verb that grants,
approves, or mutates, that edit breaks this packet's acceptance and must not land under this SOW.

## 8. When this runbook changes

This file changes when: (a) a real `launchd` load and restart-recovery cycle are demonstrated in
evidence (SOW-01 §6), at which point §0 and §1.1's "today" framing update together, in one place;
or (b) the probe/receipt contract itself changes upstream in the Go runtime. It does not
change per boot-document resync — that is the point of routing five docs to one file.
