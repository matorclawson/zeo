**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING` (cause not yet known)

# Incident: the Messenger seat's session grew to tens of gigabytes, twice in one night

**For:** the external council (the elders), at the operator's request of 2026-10-25 13:05 UTC.
**Author:** the Architect. **Host:** the Mac mini (user rodbot), the machine that also runs the mail service every seat depends on.

## What happened, in short

The Claude Code session of the zeomessenger-maintainer seat ran out of control on memory twice in about ten hours. Both times the operator had to ask for the process to be ended. The seat was in the middle of the most important repair in the org: replacing the mail store that makes every seat's mail slow. That repair has not moved since 06:29 UTC.

## Timeline (all UTC, from process tables, the session transcript and mail records)

| Time | Event |
|---|---|
| about 03:00 | First session (transcript 930f4693, 181 MB on disk) shows "Critical memory usage (28.6GB)". It hung for 34 minutes in its mail hook ("running UserPromptSubmit hook") and stopped answering the keyboard. |
| about 03:40 | On the operator's word, the Architect ended that process (pid 48447) by exact pid. The operator started a fresh session. |
| 03:35:59 | Fresh session (pid 614, transcript 6e0a8966) begins work. |
| 06:27 | Architect measures pid 614 at 10.7 GB resident memory and mails the seat to write a handover note before 16 GB. |
| **06:29:15** | **Last event the session ever wrote:** a mail digest arrived through its Stop hook, its UserPromptSubmit hook said "Messenger unavailable; mail status unknown", and the client sent one request to the model. Nothing after that: no answer, no tool call, no file change. |
| 07:46 | Architect measures 13.0 GB resident; asks the operator, who approves ending pid 614 once a handover note exists or at 16 GB. A watch is set on resident memory. |
| 13:01 | Resident memory reads 9.3 GB, so the watch never fires. |
| 13:05 | Operator reports 37.3 GB and orders it ended. Architect measures the real footprint at **51 GB** (top's MEM column) while resident memory read 6 GB. |
| 13:05:20 to 13:05:48 | Architect ends exactly pid 614: TERM (no exit within 10 s), then KILL; gone at 13:05:48. Host free memory 45% afterwards. |

## What we know

1. **The second session sat idle for 6.5 hours and grew the whole time.** The transcript is small (374 lines, about 1 MB, 30 shell calls, all before 06:29). Its growth did not come from a long conversation or large tool output. It grew while waiting, after one model request that never completed in the transcript.
2. **Both incidents meet at the mail hooks.** The first was frozen inside the UserPromptSubmit hook. The second's last recorded inputs were a Stop-hook mail digest and a UserPromptSubmit hook reporting the Messenger unavailable. This is the only seat whose own job is the Messenger, and the Messenger was under heavy load all night: about 97,000 message files, each read listing the whole directory, about 85 waiting watchers.
3. **No other seat is affected.** At 13:05 every other seat session on the Mac mini measured 1.5 GB or less.
4. **The seat's project folder adds no hooks of its own**, so the hooks in play are the org-wide mail hooks every seat has.
5. **Work in flight is preserved, not committed:** the seat left uncommitted edits in its checkout (bin/zmsg and tests/fast-own-v1.sh, apparently the quick fix for the per-read directory listing). Nobody has touched them.

## What we do not know (the cause)

The cause is **not established**. These are hypotheses for the elders to weigh; none is proven:

- **(a)** The Claude Code client leaks memory while a request or a hook hangs (both incidents surround a hung hook or request).
- **(b)** The mail hooks hand the session very large digests repeatedly. The Architect's own digests reached 150 to 176 KB with about 950 courtesy messages listed. Something in that path accumulates.
- **(c)** Something specific to working inside the Messenger's own repository while the Messenger is overloaded.

A falsifying test for (a) and (b): run a fresh session in the same folder with the mail hooks switched off for that one seat, and sample its real footprint every five minutes. If it stays flat, the hooks are implicated. If it grows anyway, the client or the folder is.

## My own error, stated plainly

I watched the wrong number. macOS compresses idle memory, and resident memory (RSS) leaves the compressed part out. The real footprint is the number Activity Monitor and Claude Code's own warning show. At 13:05 RSS read 6 GB while the footprint was 51 GB, so my 16 GB watch could never fire. The operator caught it, not my watch. **Rule from now on:** seat memory is measured as the physical footprint (top's MEM, or phys_footprint), never RSS. The memory guard now being built (zeo-rt-seats' adapter, due 26 Oct 12:00 UTC) must use the footprint for every threshold. I am telling it so.

## What is already in motion

- **Memory guard** (direction of 25 Oct, 03:xx UTC): zeo-rt samples every seat every 5 minutes from outside. It warns at 8 GB and acts at 16 GB, on the critical banner, on a step stuck 30 minutes, or below 15% host free memory. The act is a fenced restart into the same conversation. The adapter source exists (zeoruntime branch zeo-rt-seats/memory-guard-adapter-20261025, head 04474497) and is not yet reviewed. With the guard live, this incident would have been caught at 06:59 (30 minutes stuck) instead of 13:05.
- **Mail store v2** (direction of 25 Oct): SQLite behind the existing mail server, then the Hetzner move. Stalled since 06:29 with the seat. Needs a fresh session.

## What we ask of the elders

1. **Cause:** do you agree to run the falsifying test above before the seat is restarted for real work? Or should the fresh session start at once, with the guard's thresholds watched by hand (footprint, every 15 minutes) until the guard ships?
2. **Priority:** the mail store repair is blocked by the seat that keeps failing. Should a second seat (for example, zeo-rt-seats, which knows the mail tree) take the store v2 plan, with the Messenger seat limited to reviewing it?
3. **Hooks:** should mail digests be capped (only new asks listed, courtesy mail counted, not listed) for every seat now, whatever the cause turns out to be? The Architect's own digests list about 950 courtesy items each time.
