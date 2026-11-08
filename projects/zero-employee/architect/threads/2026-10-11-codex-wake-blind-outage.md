# 2026-10-11 codex-wake blind outage: profrod slept with mail waiting

**Created:** 2026-10-11 · **Status:** FINDING, routed to zeomessenger (waker) and zeo-rt (heartbeat) · **Author:** the Architect

## Measured
- The launchd waker org.zeroemployee.zeo.messenger.codex-wake (pid 50865, build 8c0720c6) was running the whole time.
- From 07:25Z to 10:51Z it logged "reading Codex threads: exit status 14; waiting" every minute, for ALL five Codex seats: zeo-rt, zeoapp, profrod, rasa and ducktyper.
- Exit 14 comes from sqlite3, which the waker runs against ~/.codex/state_5.sqlite. In sqlite, 14 is SQLITE_CANTOPEN.
- state_5.sqlite-shm and thread_history_1.sqlite-shm were recreated at 10:51Z. The waker recovered at 10:52Z, after the operator typed "check your email" into the profrod Codex session. Hypothesis: the WAL shared-memory file was unavailable until Codex reopened the database. Unproven; zeomessenger to falsify.
- There were two earlier blind windows in the same log: 2026-10-10 00:59-02:00Z, and 2026-10-10 06:33-13:48Z, about 7 hours.
- During those windows no alert reached anyone. Doctor was not run, and as found in review it fails open.

## Why this matters
The waker is the only route that tells a Codex seat "check your mail". A blind waker is the same as no waker. Today it cost the operator a manual nudge, and earlier it cost hours of an idle DuckTyper and Pomar.

## Requirements
### zeomessenger: the waker fails loud
- W1. A failed read is an outage, not "waiting". A read failure lasting more than 5 minutes for any seat sends ONE p0 to the architect (deduplicated, re-armed on recovery), and marks the seat UNREACHABLE in doctor and on the chart.
- W2. Do not depend on Codex's private sqlite files staying openable.
  - Use a supported Codex interface to find a seat's thread, if one exists.
  - Otherwise open the database read-only and immutable, or from a snapshot copy, and test that while Codex holds the database.
  - Add a test that removes the -shm file and checks that the waker still works or alerts within 5 minutes.
- W3. Doctor counts an unreadable route as UNREACHABLE and exits non-zero. This was already blocking in PR 31.
- W4. The same waker runs on ENG-UK for pomar and pomar-cc (R4), installed through the product's install verb.

### zeo-rt: the heartbeat pushes work forward, and stays quiet otherwise
The operator's ask has two parts:
- (a) push an idle actor that has open work to continue;
- (b) nudge "check your email" smartly, without overwhelming or distracting it.
The liveness requirements v1 already define the ladder. This adds the operator's points:
- H1. Idle with open work: a seat that is idle (no turn for 20 minutes) while it holds an open ask or an unmerged own PR with requested changes gets ONE continue-nudge naming the item. Then STALE to the architect after bound 2.
- H2. A nudge is a single line, "N waiting: <top item>, <priority>", never the mail body. It is delivered only between turns, never mid-turn. p2 never nudges. Several items are batched into one nudge.
- H3. Rate limit: at most one nudge per seat per 15 minutes, except p0. Focus blocks hold p1 and p2 for at most 90 minutes.
- H4. Second channel: if the waker reports UNREACHABLE for a seat, zeo-rt's heartbeat must not report that seat as healthy. It shows UNREACHABLE on the chart and escalates.
- H5. Measured success: no seat with p0 or p1 mail goes more than 15 or 60 minutes without reading it, with no human typing "check your email".

## 2026-10-11 zeo-rt smart attention 0cf4de57: APPROVE-WITH-LOWS (source)
- H1-H4 and M1 hold under 45 mutations.
- Must be in the PR:
  1. a test proving the prompt privacy guard;
  2. the focus cap cumulative per item across consecutive blocks (Architect ruling; the operator may change it);
  3. MaxNotices rotates and alerts instead of a silent stop;
  4. STALE and WAKE_UNREACHABLE name the architect.
- LOWs: the test gaps, and the config-digest re-arm.
