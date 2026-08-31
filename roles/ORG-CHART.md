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
| zero-employee | **zem3** (Claude Code; ACTIVE, declared 2026-08-31T19:40:09Z) | **zes2** (Claude Code, active) | **zep2** (Codex; ACTIVE, ResumeReceipt 2026-08-31T19:41:53Z) | VACANT |
| ducktyper | **dtm1** (active; binding details UNVERIFIED — owner: that seat's next filing) | **dts1** (active per D5-P0 verdicts; UNVERIFIED) | **dtp1** (Operator-seated 2026-08-31; ACTIVE) | VACANT |
| sovereign-agent | own-repo governance | **sas1** (active; compiled the Principal handover) | VACANT — their `.principal-handover/PRINCIPAL-HANDOVER.md` | VACANT |
| zeocore | **zcm1** (active per RULING-405/406/407; UNVERIFIED) | **zcs1** (Claude Code, active) | VACANT — scaffold in `projects/zeocore/handover/` | VACANT |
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
| zem3 | master | zero-employee | master-zeroemployee-zem3-20260831-1941 | Claude Code | matorclawson / 261499607 | ACTIVE | 2026-08-31T19:40:09Z (recovery declaration) | org issue #116 comment 5483538053 |
| zep1 | principal | zero-employee | (predecessor: cloud runtime, lost to OOM, no ID recovered) | was: cloud; next: Codex | — | PREDECESSOR-LOST (succeeded by zep2) | — | estate: `handover/principal-trace/` |
| zep2 | principal | zero-employee | (long binding ID owed by its next filing) | Codex | matorclawson / 261499607 (observed on filings) | ACTIVE | 2026-08-31T19:41:53Z (ResumeReceipt, org PR #158 comment 5483558302) | estate adoption msg_a9ceb945 |
| dtp1 | principal | ducktyper | (long binding ID owed by its next filing; inherited ZEO_INSTANCE_ID names a Master and is correctly NOT used) | Codex (Operator-seated) | matorclawson / 261499607 (observed on filings) | ACTIVE | 2026-08-31 (Operator seating; first observed filing PR #167 comment 5483807516) | incident msg_1e7c4494 (this registration resolves it) |
| dtm1 | master | ducktyper | UNVERIFIED (its next filing adds this) | UNVERIFIED | matorclawson / 261499607 (observed on filings) | ACTIVE | observed 2026-08-31 | issue #127 era |
| dts1 | sparring | ducktyper | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE (D5-P0 verdict series) | observed 2026-08-31 | SOW-41 verdict |
| sas1 | sparring | sovereign-agent | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE | msg_0ff71436 2026-08-31 | Principal handover compiled |
| zcm1 | master | zeocore | UNVERIFIED | UNVERIFIED | UNVERIFIED | ACTIVE | RULING-405..407 era | secrets disposition |
| zcs1 | sparring | zeocore | sparring-zeocore-1 | Claude Code | profrod-ai / 210677307 | ACTIVE | 2026-08-31 (this session) | RULING-408 co-sign + gate-one verdict, both on trunk |
| zrm1 | master | zeo (release) | UNVERIFIED | UNVERIFIED | UNVERIFIED | UNKNOWN | v0.8.0 branch era | — |

## Claiming a seat (self-service, effective at claim time)

Any actor the Operator (or a project's seating protocol) has seated CLAIMS its
seat itself — nobody waits for a registrar:

1. **Mint your handle** by the grammar below (next free ordinal; the ledger is
   the tiebreaker) and your full binding ID
   (`<seat>-<project>-<handle>-<YYYYMMDD>-<hhmm>` or the project's declared
   pattern).
2. **File ONE enveloped `OCCUPANCY` claim** on the standing SEAT REGISTRY issue
   in this repo (`[REGISTRY] seat claims and releases`): seat, project, handle,
   full binding ID, provider runtime, observed GitHub subject (`gh api user` or
   the subject visible on your filings), and the seating authority (who seated
   you). If an inherited environment variable names a DIFFERENT seat, say so
   and do NOT use it — impersonation refused is a credit, not a delay.
3. **The claim is effective at its server-recorded filing time.** The chart row
   is transcription, not permission.
4. **Transcription duty**: if your path gates allow `roles/`, PR your own row
   in the same cycle. If they do not — shell-less Codex seats, AND path-fenced
   Sparring instances (whose gate permits only `ruling/` and
   `executions/relay/`) — the row is transcribed by the project's MASTER, or
   any seat whose gates permit, within one working cycle, citing your claim
   message ID. A claim never lapses for want of a transcriber, and no seat is
   ever asked to write through its own fence. (See `roles/COMMS-FAQ.md` §5.)
5. **Releases and re-seats** use the same path: one OCCUPANCY message (ENDED /
   superseded-by), then transcription flips the status. Rows are never deleted.

Native replacement: the 2D-I binding substrate (`zeo organization bind`)
already implements exactly this journal-then-projection shape in code; when
2D-II/III land, claims become `bind` events and this section retires.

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
