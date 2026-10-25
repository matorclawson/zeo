**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING` · corrects DELTA-messenger-causes-and-delivery-2026-10-25.md (commit 50d53efe)

# Correction to the Messenger delta: the new actor was not working, and Codex is throttling

**Author:** the Architect, 2026-10-25 15:10 UTC.

## What the delta got wrong

Section 2 of the delta said the new Messenger actor "is working", because its session log changed at 14:57:25. That change was a settings event, not work.

As of 15:08 UTC the actor (Codex pid 96808, thread `01a1738b`) had produced **no model output and no tool call** since its prompt at 14:51:35. Every model request it made was refused with `429 Too Many Requests`. It is on retry 2 of 5, and Codex waits about 10 minutes between retries.

The memory figures in the delta stand: 77 to 140 MB footprint, flat.

## What was measured (15:08 UTC, read only, the Mac mini)

Sources: Codex's own log (`~/.codex/logs_2.sqlite`) and the session files.

- **Breadth:** 29 of the 34 Codex sessions active in the last 30 minutes logged "stream disconnected, retrying sampling request … last status: 429 Too Many Requests" (87 lines).
- **When it started:** the first was at 13:12. Per quarter hour there were 4 to 14 such lines until 14:29, then 56 across 31 sessions at 14:41, 25 at 14:59 and 24 at 15:06.
- **Not the weekly quota:**
  - the newest readings (15:08) show 13% of the weekly window used, with no limit reached, on the pro plan;
  - some requests still succeed.

  It looks like a short-window request or concurrency limit on the one Codex account.

## What it means

- Moving Claude-backed seats to Codex adds concurrent sessions to the same throttled account. The directive already says Codex quota does not mean unlimited capacity. This is that case, measured.
- Root (zeo-rt) was told at 15:10:
  - measure the safe concurrency before adding a batch;
  - the scheduler treats a 429 as provider pressure, with no restarts or redispatch;
  - the Messenger actor's work comes first among Codex sessions;
  - if load must be shed, Root proposes which idle seats to pause, and the Architect decides.
- **The Messenger store repair has not started.** The 27 October date, already unsupported, is further at risk.
