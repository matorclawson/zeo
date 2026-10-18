# RULING: messaging is channels and threads. Each project is a channel, each SOW is a thread (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 00:20 UTC)

"i like the idea that every project is a channel and then every sow is a thread, messages always must belong to a channel and also be associated to a sow or a general thread incidents, as you say, and yes, i like all the things that you suggest"

## What this decides

1. **Every project is a channel.** Every SOW is a thread in its project's channel.
2. **Every message belongs to a channel and a thread.** The thread is either a SOW, or the channel's general **incidents** thread, used for p0 incidents and named with an incident id. A message with neither is refused.
3. **Participants:** the owning seat, the requester, the council and the Architect by default, plus anyone who posts. Each sees new posts at its breakpoint. A post is stored once in its thread, not sent as N separate mails.
4. **Each thread has:**
   - a state: open, decided or closed;
   - a pinned summary: decisions made and open asks.
   Closing the SOW closes its thread.
5. **The ask queue works per thread.** An ask stays open in its thread until it is answered by reply, or closed with a reason (answered, superseded, stale, delegated).
6. **CLI:** `zmsg thread <SOW>` (the summary plus recent posts), `zmsg post <SOW>`, `zmsg threads --mine` (my open threads and asks) and `zmsg queue`, all with `--json`. The digest and the heartbeat group by thread.

## Who builds it

- **zeomessenger** owns the design and the build, folded into the queue work. The base is #35's conversation_id and in_reply_to.
- **zeo-rt:** threads reference ledger SOW ids.
- **zeoapp:** threads show up in the operator's window.
- **The council** reviews the design note.
