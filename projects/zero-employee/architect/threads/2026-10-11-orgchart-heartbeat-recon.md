# Org chart, heartbeat, wake: what exists, what happened (recon for the operator)

**Created:** 2026-10-11 · **Status:** FINDING · **Author:** the Architect (read-only agent recon, spot-checked)
**Asked by:** the operator, 2026-10-11: "1) improve our messenger and 2) have zeort improve the heartbeat? 3) zeort had implemented an orgchart or topology ... we need to bring it back and improve it"

## Org chart
- **Sow-lint era: designed, never built.**
  - DOCS-SORT-SOW-72 (2026-07-18) proposed `sow-lint --board --all` with an ORG-CHART header. RULING-020 approved it.
  - docs-sort-SOW-88:174-181 records it as "RULED, NOT BUILT", orphaned at the handoff.
- **Built 2026-08-31 to 09-03: the seat registry plus presence**, by the zero-employee Master.
  - The journal was org issue #182, rendered by render_orgchart.py.
  - It tracked presence states VACANT, OCCUPIED-ACTIVE, OCCUPIED-QUIET and OCCUPIED-UNRESPONSIVE (roles/ORG-CHART.md, roles/RUNBOOK-SESSION-LIVENESS.md).
  - Its chain is watchdog-t0-orgchart-stage-a SOW-01..05; SOW-04 left it RESTING-DRY-RUN.
  - It never recorded host, cwd or current task.
- **2026-09-12: ported to Go** as `zeo org-tools registry orgchart|status|render`, in internal/orgseatregistry and internal/orgwatchdog.
  - The live render gets no clocks: command.go:132-175 fills evidence only from --from-file fixtures.
  - The watchdog models a supervisor; it is not one.
- **The journal stopped 2026-09-11T00:19Z**, when mail moved to zmsg. No zmsg-era seat ever wrote a claim.

## Heartbeat
- zeo-rt standingrecovery (detection.go:15-65) raises RESPONSIVENESS_OVERDUE and PROGRESS_UNOBSERVED.
- It runs only with `zeo daemon --recovery-proposals`. The live daemon (pid 1054, binary dated Sep 26, started Oct 1) has no such flag.
- The attention ladder (nudge, then a STALE report to the Architect) is a design response only (ans_e87f5f56278f75b8).

## Data that exists today
- **instances/<seat>.json** (17 seats): runtime only. status is a fixed "active", and last_heartbeat is the registration time. host, worktree and current_sow are null.
- **The codex-wake map on matormini:** 4 seats.
- **attention/<seat>.json:** all 13 say "unknown".
- **zmsgd-requests.tsv:** the only real host record.
  - eng-uk-0006: ducktyper, pomar, pomar-cc.
  - matormini: the rest.

## Consequence
- DuckTyper and Pomar run on ENG-UK, where no wake runs. The matormini codex-wake can never wake them.
- Pomar's inbox also times out. Its last request reached zmsgd at 23:00:09Z.
