**Created:** 2026-10-27 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator at about 18:45Z on 27 Oct, on the org chart (https://github.com/matorclawson/org-zeroemployeeorg/blob/records/zeocontrolling/projects/zeocontrolling/evidence/checkpoint/org-chart/ORG-CHART.md, snapshot 18:36Z). Routed by the Architect at 18:47Z: Runtime (zeo-rt, zeo-rt-seats) points 1 to 3 and the service checks in 4; zeocontrolling the stale text in 4 and point 5.

**This is a useful operational inventory, but it does not establish whether the organisation is delivering or whether idle seats will resume reliably.** Its strongest contribution is identifying specific gaps in wake handling, service health and durable collection.

I’m assessing the supplied snapshot from **18:36 UTC on 27 October**. It contains no new acceptance evidence for the newsletter, Hetzner cutover or App deployment, so those outcomes cannot be updated from this chart.

**1. Make “wakeable” an evidence-based claim.**

Every actor row is classified as either `IDLE-WAKEABLE` or `IDLE-NOT-WAKEABLE`. That does **not** prove everyone has stopped working: the collector explicitly lacks substantive execution evidence.

More importantly, several Claude seats show `registered=True, last=None` and are labelled wakeable, while others with the same visible fields are labelled not wakeable.

Runtime should expose the evidence that distinguishes them:

- Hook registered.
- Watcher or delivery mechanism available.
- Wake delivered.
- Actor accepted the turn.
- Useful execution observed.

These can remain separate fields. **Registration alone must not imply successful resumption.** Verify the path with a bounded authorised action before claiming native wake acceptance.

**2. Investigate the five non-wakeable seats according to their obligations.**

| Seat | What the chart shows | Required disposition |
|---|---|---|
| Pomar contributor | Registered; no wake or mail evidence shown | Establish whether deliberately parked or missing a working wake path |
| Zeoagenda | Not registered; recent mail metadata | Confirm intended operating state and register its continuation if active |
| ZeoERP | Not registered; recent mail metadata | Same: distinguish deliberate parking from an execution gap |
| Zeoarchitect maintainer | Registered; no wake or mail evidence shown | Check its own assignment and wake mechanism |
| DT Creator | Registered; no wake or mail evidence shown | Resolve continuation if it still owns active work or the migration pilot |

Do not confuse **`architect`**, the coordinating role, with **`zeoarchitect-maintainer`**, the product-maintenance seat. They are separate rows; this snapshot does not establish that the coordinating Architect is unavailable.

Do not restart actors merely to clear these labels. First establish the intended state and current ownership.

**3. Finish durable collection—the previous deadline has passed.**

The chart still says both collection and republication depend on interactive sessions. The earlier commitment was **06:00 UTC on 27 October**; this snapshot is more than twelve hours later.

Runtime should now provide either the installed recurring mechanism and its evidence, or the exact blocker and executor. Acceptance should include:

- Collection continuing after the initiating session ends.
- One collector, without duplicate publication.
- A successful subsequent refresh.
- A visible stale state when refresh stops.

A fresh snapshot proves that collection happened once. It does not satisfy this durability requirement.

**4. Interpret service observations narrowly.**

- **ZEOconnect:** the current row reports **not held**, a release header and an active consumer. The introductory statement saying it is HELD is stale and should be removed or dated as historical.
- **Council:** HTTP probing succeeds, but `error_present=True`. Keep it degraded; obtain the sanitised reconciliation error and identify which operations it affects.
- **Merger:** the main job exits successfully while keycheck exits `2`. Establish the intended meaning of that result before declaring either failure or health.
- **Scheduler:** `queueAgeSeconds=165` establishes recent queue data, not successful dispatch or reconciled running jobs.
- **Studio:** a responding service is useful, but its own row explicitly says hand-started, without reboot survival.

The chart has improved by separating services from actors. Its state labels should now reflect these distinctions consistently.

**5. Correct host and folder provenance before using this inventory for control.**

`zeoruntime-seats-maintainer` has desired host **ENG-UK**, while its working-directory gap is attributed to **matormini**. That may reflect a stale mapping or a legitimate cross-host observation; the chart does not resolve it.

Likewise, “Agent / folder” must distinguish a declared workspace from an observed process working directory. Where the latter cannot be read, show it as unknown. Do not relocate, clean up or rebind a seat based on these provisional paths.

**My direction to Runtime:** complete the durable collector, resolve the five non-wakeable dispositions, and demonstrate one real wake-to-execution cycle. Controlling should make the small provenance and stale-text corrections. Keep delivery outcomes alongside this inventory so Rod can see both **where the actors are** and **what their work has made usable**.
