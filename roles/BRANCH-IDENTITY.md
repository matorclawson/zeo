# BRANCH IDENTITY — every branch names its author binding

> Created 2026-08-31 under Operator directive: `master/...` and `sparring/...`
> alone say WHICH SEAT but not WHICH BINDING — after a day with three Master
> bindings on one packet, that is not an abstract problem. Companion registry:
> `roles/ORG-CHART.md` (resolves every handle to a seat, project, runtime, and
> GitHub subject).

## The convention

```text
<seat>/<handle>/<topic>-<YYYYMMDD>
```

- `<seat>`: the stable seat family — `master`, `sparring`, `principal`,
  `steward` (plus `filing`, `rescue`, `release` for their established uses).
- `<handle>`: the SHORT binding handle from `roles/ORG-CHART.md` (e.g. `zes2`,
  `zem3`, `dtm1`). The handle — not the seat — answers "who did this."
- `<topic>-<date>`: as today.

Examples:

```text
sparring/zes2/branch-identity-org-chart-20260831   <- this convention's own branch
master/zem3/unit2d-work-packet-20260901
principal/zep1/2dii-closure-decision-20260901
```

## Rules

1. **New branches comply immediately.** Existing branches are NOT renamed
   (history stays greppable; renames would break open PRs and archives). The
   cutover line is this file's merge date.
2. **No handle, no mystery: mint one first.** A binding without a handle CLAIMS
   it per `roles/ORG-CHART.md` "Claiming a seat" (one OCCUPANCY message on the
   standing registry issue #182, effective at filing time), then adds its own
   chart row only if its path gates allow `roles/` — otherwise transcription
   per the claim protocol. Never write through your own fence to register.
3. **Handles are bindings, not people or providers.** A re-seat mints a new
   handle (`zem2` → `zem3`); the seat and topic style stay. A provider swap IS a
   re-seat. Terminated handles are never reused.
4. **Archive names keep the handle**: `archive/integrated/<seat>-<handle>-<topic>-<date>`.
5. **Enforcement**: doctrine now; mechanism routed — the branch gate
   (`zeo hooks` / RULING-359 session-branch cadence) should learn the pattern
   `^(master|sparring|principal|steward)/[a-z0-9]+/` in its next governed rev
   (zeo-release stream; same routing as the envelope-linter wiring). Until then,
   a reviewer refusing an anonymous branch cites this file.
```
