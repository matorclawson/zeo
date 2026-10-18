# RULING: every seat runs inside a pomar environment; no naked instances, and off tmux (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Supersedes:** the host section of RULING-three-new-codex-seats-v2-on-eng-uk-2026-10-14.md (everything else in v2 stands) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 13:00 UTC)

"also pomar was working on creating its own tmux, so ideally, this migration entails that we start packing seats into pomar apple trees, and we never have naked instances, and we start moving out from tmux. Also in the list that you prepared, you are missing instances [...] THus, this means we don't have full oversight and control"

His own count, 23 seats:
- **Codex (8):** zeo-rt, ducktyper, profrod-site, zeoapp, pomar, rasa-community, rasa-community-benchmarks, zeo-site.
- **Claude Code (15):** the Architect, zeoconnect, zeocore, zbs, pomar, zeonewsroom, zeocreator, zeomessenger, zeoarchitect, profrod-ops, rasa-ops, zeoconnect-ops, ducktyper-ops, zeo-ledger, zeocouncil.

## What this decides

1. **No naked instances.** Every seat runs inside a pomar environment (a pomar VM, the "apple tree"), started with `pomar seat up SEAT` and stopped with `pomar seat stop SEAT`.
   - Those commands are idempotent and op-ID-deduped. The disk persists, and a driven seat's thread resumes automatically on boot (pomar-cc's facts, 10-14).
   - No more seats started by hand in a Terminal window or a tmux pane.
2. **Off tmux.** pomar's own session layer replaces tmux and Terminal windows as the way a seat runs and the way a person attaches to it. tmux is used only until each seat has moved.
3. **Where:** pomar environments on ENG-UK-0006 first, because it has the cores. matormini keeps only the protected services: the council serve, zeomerger, the zbs studio, the mail daemon and the operations seats, until each of those has its own plan.
4. **Order:**
   - **First:** the three new seats (profrod-book, profrod-profiles, zeonewsroom-scout) are born inside pomar environments on ENG-UK.
   - **Then:** existing seats move one at a time, by pomar's method: the writer goes quiet, a stopped receipt, a byte-verified handover, and an ACTIVE SOW before the first turn.
   - The 11-day-old Terminal-window Codex seats go first among the existing ones, starting with profrod, whose session is stale.
5. **Oversight is the first deliverable, not an extra.** `zeo orgchart` lists every seat on every host and in every pomar environment, with:
   - its tool and live model and effort, read from the session, not argv;
   - where it runs;
   - its ACTIVE SOW, heartbeat and health;
   - its usage.
   A seat the orgchart can't see counts as a defect. Today's gap: the two pomar seats aren't visible from matormini at all.

## Owners

- **pomar and pomar-cc:** the environments, `seat up/stop`, the session layer that replaces tmux, capacity admission on ENG-UK, and the move method.
- **zeo-rt:** seat registration, the orgchart verb, and the per-seat environment templates.
- The council reviews each step. The Architect sequences.
- The operator does only what needs him: one paste per host when an install needs root.
