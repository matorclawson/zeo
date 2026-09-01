# ORG CHART — who is who, as a JOURNAL (the tables are gone, on purpose)

> **Last-updated:** 2026-09-01 (C4/watchdog-t0-orgchart-stage-a: added the SESSION LIVENESS
> presence-lookup pointer below; no table, claim step or handle-grammar text changed).

> Restructured 2026-08-31 after one day of hand-maintained tables produced
> merge conflicts on the first afternoon (PR #183's only conflict was this
> file). Per the ratified persistence hierarchy: mutable state lives in a
> JOURNAL and is RENDERED, never merged.
>
> **The truth is org issue #182** (`[REGISTRY] seat claims and releases`) —
> append-only, server-timestamped, seeded from the last hand-maintained tables
> (snapshot msg_350e04e2). **The current chart is a generated view**:
>
> ```bash
> python3 tools/seat-registry/render_orgchart.py            # print
> python3 tools/seat-registry/render_orgchart.py --write .zeo/orgchart.md
> ```
>
> Views are local and disposable (the STATE.md board precedent); `.zeo/` is
> already gitignored. NOBODY edits chart tables in git again — there are none.

## Claiming a seat (self-service, effective at claim time)

1. **Mint your handle** by the grammar below (next free ordinal; the journal is
   the tiebreaker) and your full binding ID.
2. **File ONE enveloped `OCCUPANCY` comment on org issue #182** containing,
   each on its own line, machine-foldable:

   ```text
   REGISTRY-CLAIM: handle=<h> seat=<seat> project=<p> binding=<full-id> provider=<runtime> subject=<login/id> status=ACTIVE
   ```

   State your seating authority in the body. If an inherited environment
   variable names a DIFFERENT seat, say so and do NOT use it — refusing to
   impersonate is a credit.
3. **The claim is effective at its server-recorded filing time.** No
   transcription, no PR, no waiting: the renderer picks it up on the next run.
   This retires the transcription-duty machinery entirely — the seam where
   path-fenced seats couldn't write `roles/` no longer exists, because nobody
   writes `roles/` to register.
4. **Releases and re-seats**: one line, same place —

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

   Rows are never deleted; later claims for the same handle upsert wholesale
   (that is also how an UNVERIFIED row gets fixed: re-claim it with real
   values).

## Session liveness and presence — this journal is claim/release only

This journal (org issue #182) and its renderer answer "who claims this seat."
They do **not** answer "is that actor alive right now" — that is a different,
diagnostic question with its own mechanism: `roles/RUNBOOK-SESSION-LIVENESS.md`.
The presence projection built on top of this journal
(`tools/seat-registry/presence.py`) renders liveness/contact/progress state
without ever granting, releasing or re-seating anything — silence renders
`OCCUPIED-UNRESPONSIVE`, never `VACANT`, and a heartbeat carries no authority.
Claiming and releasing a seat still happens only on org issue #182, exactly as
described above; the runbook is where you check whether the current occupant
looks alive, not where you claim or release one.

## Handle grammar

Two-or-three letters project + one letter seat + ordinal: `ze`+`s`+`2` = zes2.
Project codes: ze=zero-employee, dt=ducktyper, sa=sovereign-agent, zc=zeocore,
zr=zeo-release, ps=profrod-site, pw=profrodai-website. New projects register
their code with their first claim. Terminated handles are never reused.

## What this is NOT

Not an identity mechanism — the 2D-I substrate (capsules + numeric subjects) is
the mechanism; the journal is its human-writable bootstrap twin, deliberately
the SAME shape (append-only events → folded projection → rendered status) so
that when 2D-II's SQLite projection and `zeo organization status` land, claims
become `bind` events, the renderer retires, and nothing about the mental model
changes. No companion database service is introduced — the Unit 2D charter
prohibits one, and the journal needs none: it is an issue thread.
