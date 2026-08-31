# ORG CHART — who is who, as bytes

> Created 2026-08-31 under Operator directive. This file is the LIVE REGISTRY
> that makes `master/<handle>/...` resolvable to an actual actor. Two tables:
> the SEAT MAP (current occupancy per project) and the HANDLE LEDGER
> (append-only; every runtime binding ever, including the dead ones).
>
> MAINTENANCE LAW: every ResumeReceipt, recovery declaration, or seating act
> ADDS OR UPDATES exactly one ledger row in the same PR or its next filing.
> A binding without a row is anonymous; anonymous bindings get refused by
> reviewers citing `roles/BRANCH-IDENTITY.md`. Rows are never deleted —
> status changes instead. UNVERIFIED means exactly that; fill it, don't guess it.

## Seat map (current occupancy — update on every seating change)

| Project | Master | Sparring | Principal | Steward |
| --- | --- | --- | --- | --- |
| zero-employee | **zem3** (Claude Code; declaration pending at 2026-08-31 mint) | **zes2** (Claude Code, active) | VACANT — seating prepared (`handover/PRINCIPAL-SEAT-MEMORY-2026-08-31.md`) | VACANT |
| ducktyper | **dtm1** (active; binding details UNVERIFIED — owner: that seat's next filing) | **dts1** (active per D5-P0 verdicts; UNVERIFIED) | VACANT — scaffold `projects/ducktyper/handover/PRINCIPAL-SEATING-01.md` | VACANT |
| sovereign-agent | own-repo governance | **sas1** (active; compiled the Principal handover) | VACANT — their `.principal-handover/PRINCIPAL-HANDOVER.md` | VACANT |
| zeocore | **zcm1** (active per RULING-405/406/407; UNVERIFIED) | — | VACANT — scaffold in `projects/zeocore/handover/` | VACANT |
| zeo | **zrm1** (zeo-release lineage; UNVERIFIED) | — | VACANT — scaffold in `projects/zeo/handover/` | VACANT |
| profrod-site (org-profrodai) | UNVERIFIED | — | VACANT — scaffold in that corpus | VACANT |
| profrodai-website (org-profrodai) | UNVERIFIED | — | VACANT — scaffold in that corpus | VACANT |
| org-level | — | — | — | — (Operator: the only org-level seat) |

## Handle ledger (append-only)

| Handle | Seat | Project | Full binding ID | Provider runtime | GitHub subject | Status | First seen | Last event |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| zes1 | sparring | zero-employee | sparring-zeroemployee-1 | Claude Code | profrod-ai / 210677307 | ENDED (handover issue #120) | pre-2026-08-31 | occupancy ENDED 2026-08-31T00:02:18Z |
| zes2 | sparring | zero-employee | sparring-zeroemployee-2 | Claude Code | profrod-ai / 210677307 | ACTIVE | 2026-08-31T00:11:26Z (ResumeReceipt) | this PR |
| zem1 | master | zero-employee | (original 2D-II binding; long ID UNVERIFIED) | Codex | matorclawson / 261499607 | TERMINATED (STALLED-UNCURED window 2; msg_63407155) | pre-2026-08-31 | last durable 2026-08-31T02:15:45Z |
| zem2 | master | zero-employee | master-zeroemployee-recovery-20260831-1445 | Codex | matorclawson / 261499607 | TERMINATED (STALLED-UNCURED; Operator swap directive) | 2026-08-31T14:44:59Z | last durable 15:19:21Z push |
| zem3 | master | zero-employee | (to be minted in its recovery declaration) | Claude Code | (subject in its declaration) | SEATED-PENDING-DECLARATION | Operator seating 2026-08-31 | — |
| zep1 | principal | zero-employee | (predecessor: cloud runtime, lost to OOM, no ID recovered) | was: cloud; next: Codex | — | PREDECESSOR-LOST / SUCCESSOR-UNSEATED | — | estate: `handover/principal-trace/` |
| dtm1 | master | ducktyper | master-ducktyper-renderer-grounded-containment-p0-20260830 | Claude Code | matorclawson / 261499607 (verified: `gh api user`) | ACTIVE | observed 2026-08-31 | org issue #176; SOW-48 |
| dts1 | sparring | ducktyper | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE (D5-P0 verdict series) | observed 2026-08-31 | SOW-41 verdict |
| dts2 | sparring | ducktyper | sparring-ducktyper-1 | Claude Code (per Operator swap directive 2026-08-31) | profrod-ai (verified: author of org issue #176, PR #167, PR #175) | ACTIVE | 2026-08-31 (successor seating) | org issue #176; row appended by dtm1 at that seat's request, its path gate refuses `roles/` |
| sas1 | sparring | sovereign-agent | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE | msg_0ff71436 2026-08-31 | Principal handover compiled |
| zcm1 | master | zeocore | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE | RULING-405..407 era | secrets disposition |
| zrm1 | master | zeo (release) | UNVERIFIED | UNVERIFIED | UNVERIFIED | UNKNOWN | v0.8.0 branch era | — |

## Handle grammar

Two-or-three letters project + one letter seat + ordinal: `ze`+`s`+`2` = zes2.
Project codes: ze=zero-employee, dt=ducktyper, sa=sovereign-agent, zc=zeocore,
zr=zeo-release, ps=profrod-site, pw=profrodai-website. New projects register
their code here when their first handle is minted. Collisions are resolved by
whoever files first; the ledger is the tiebreaker.

## What this chart is NOT

Not an identity mechanism — the 2D-I substrate (capsules + numeric subjects) is
the mechanism; this chart is the human-readable projection of it, maintained by
doctrine until the native `zeo organization status` projection replaces it
(routed: post-2D-II, the chart's data model maps 1:1 onto the substrate's
binding events — this file is designed to be generated, then retired).
