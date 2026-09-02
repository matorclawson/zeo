# RUNBOOK — SESSION LIVENESS (canonical, all five boot roles route here)

**Created:** 2026-09-01 (C4, watchdog-t0-orgchart-stage-a) — **Status:** ACTIVE — the single
canonical liveness runbook every boot document points to instead of each carrying its own copy.

> **What this file is for.** Every arriving actor — Principal, Master, Sparring, Steward, or an
> executing Subagent/Stream — needs one answer to "how do I prove I'm alive and reachable, and
> what does the fleet actually see if I go quiet." This runbook is that one answer. Each boot
> document carries a short SESSION LIVENESS section that links here rather than restating this
> text, so the mechanism is resynced in one place, not five (the exact failure mode C4 exists to
> close — see `roles/ORG-CHART.md`'s restructure note for the same lesson applied to chart tables).

## 0. The state of the mechanism today — read this before anything else

`tools/seat-watchdog/` (T0 core, checkpoint C2) implements the sweep/reconciliation engine, the
typed `StatusProbe`/`StatusReceipt` contract, the 10-minute receipt SLA with the busy exemption,
and the `zeo watch ensure|status|doctor|retire` command surface — **but only in dry-run**.
Verified against the code, not asserted from memory: `cli.py`'s `doctor` subcommand refuses
without `--observation-file` because there is "no live launchd introspection wired yet," and
`sweep`/`plist` refuse outright without `--dry-run` because "no live runtime injection" and "no
live launchd load" exist in this checkpoint. There has been no real `launchd` load, no real
restart-recovery cycle, no real `gh` `AUTH_REQUIRED` observed live, and no plist installed on any
host.

**This means: there is no standing LaunchAgent today.** The mechanism exists and is tested
end-to-end against typed fixtures — see `tools/seat-watchdog/test_watchdog.py` (33 test
functions) — but "the code exists and passes its own tests" is not "the service is running and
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

Once the standing service exists, the same shape of check applies without a person running a
loop: `zeo watch status --seat <qualified-seat> --instance <instance-id> --json` reports whether
the plist exists, the service is loaded, the process is running, the inbox poll is current and
the heartbeat is recent — five separate fields, because "installed" alone does not satisfy the
gate (`tools/seat-watchdog/service_doctor.py`; SOW-01 §5.5, probes 11 and 28). `zeo watch doctor`
reports and can repair safe drift. **Today, both subcommands only evaluate a supplied
`--observation-file` fixture** — they do not yet introspect a real `launchd` job, because none is
installed. When the real gate lands, this section is the one place that changes; no boot document
needs a second edit.

## 2. What a StatusReceipt is, and what it proves

`tools/seat-watchdog/watchdog.py` defines the typed contract. A `StatusProbe` goes out when a
seat is due (60 minutes since the last qualifying event, or two due causes coalesced into one
probe — never two separate probes for one seat). A `StatusReceipt` answers it, and is accepted
only if every typed field is present — an `AVAILABLE`/`BUSY`/`BLOCKED` state, evidence, and (for
`BLOCKED`) a blocker owner and a next-wake commitment. A receipt that omits a required field is
refused, not guessed into (probe 13, probe 22 — this is why `ollama_parse.py` exists only to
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
(`tools/seat-watchdog/inbox_scan.py`). A provider or credential failure renders inbox health
`AUTH_REQUIRED` (or `UNKNOWN` for other failures), leaves the cursor exactly where it was, and
adds a finding — it can never claim the inbox was read (probe 29, probe 49). This is exactly the
busy-exemption logic applied to reading, not just to answering: a failure to check is recorded
honestly, never rendered as if the check had happened and come back clean.

## 5. Presence: what silence means, and what heartbeat authorizes (both, precisely)

`tools/seat-registry/presence.py` (C3) projects five public states plus the two fail-closed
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
14, probe 47; `resolve_membership.py`'s docstring states directly that it has "NO verb that grants
a lease, allocates a handle, accepts an event, releases, re-seats, merges, or mutates any
repository"). The presence projection is **navigation** — it tells a reader where to look — **not
evidence of authority**, and it grants nothing downstream. Every remote observation it folds is
labeled `LEGACY_UNLEASED` for exactly this reason: so no consumer mistakes a rendered row for a
lease grant.

## 6. Presence lookup — where to look, and what it's for

`python3 tools/seat-registry/render_orgchart.py` prints the current best-effort chart from org
issue #182 (the append-only journal `roles/ORG-CHART.md` describes). `resolve_membership.py`
gives the fail-closed strict view — exit 0 clean, exit 2 governed refusal (`AMBIGUOUS`,
`AUTH_REQUIRED`, `UNKNOWN`) with typed JSON still on stdout, exit 1 only for an internal defect
with stdout left empty. `presence.py` writes the local, disposable, gitignored
`.zeo/orgchart-presence.md` and `.zeo/orgchart-presence.json` views. None of the three is a
place to claim, release, or re-seat anything — that happens on org issue #182 itself, per
`roles/ORG-CHART.md`.

## 7. The no-authority boundary, stated once more because it is the whole point

Nothing in this runbook, in `tools/seat-watchdog/`, or in `tools/seat-registry/` can grant,
release, re-seat, merge, or mutate a work repository, accept an Operator decision, or expand a
seat's scope. Every module cited above is diagnostic by construction and is tested to stay that
way (`tools/seat-watchdog/test_watchdog.py` probe 34/35 coverage; `resolve_membership.py`'s
Stage A probe 16 contract). If a future edit to any of these modules adds a verb that grants,
approves, or mutates, that edit breaks this packet's acceptance and must not land under this SOW.

## 8. When this runbook changes

This file changes when: (a) a real `launchd` load and restart-recovery cycle are demonstrated in
evidence (SOW-01 §6), at which point §0 and §1.1's "today" framing update together, in one place;
or (b) the probe/receipt contract itself changes upstream in `tools/seat-watchdog/`. It does not
change per boot-document resync — that is the point of routing five docs to one file.
