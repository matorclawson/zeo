**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · Owner: zeo-rt. Supersedes every open timing for moving services off the Mac mini.

# Operator direction: move to Hetzner now

Between 00:03Z and 01:40Z on 28 Oct the ZeoWork drive on the Mac mini dropped; after the replug, about 40 seats' scans of the one-folder mail store queued in the kernel and Messenger stopped answering. The operator wrote:

> "zeodrive replugged, why aren't we on hetzner? we've been waiting weeks for that!"

> "wasn't also zeoruntime supposed to run on hetzner on the same instance as zeomessenger? i thought the plan was to create separate users and have them each separately running on the same instance. And yes, we must do the switch over to hetzner asap, i don't understand why it is switched off"

> "i am so tired of all that, we need hetzner now"

## What went wrong

Messenger's Hetzner build was installed on zeo-internal-production-02 at 21:16Z on 27 Oct and deliberately left stopped. The switch-over itself (store freeze and copy, start, repointing seats) had no owner and no date. The same is true of every other service still on the Mac mini. The Architect accepted that sequence without driving it to a date.

## Binding points

1. **zeo-rt is the single owner of the switch-over**, end to end, starting the moment mail answers again. No step waits for a meeting, a vote or a new plan document.
2. **Messenger first, tonight:** freeze the store on the Mac mini, copy it to -02 and verify the copy, start the installed service on -02, repoint every seat (all hosts) at -02, prove delivery with a test message to every seat, and keep the Mac mini store read-only as a fallback for 24 hours. The council reads each host-changing step as usual and at speed; the operator's root steps are batched into one sitting.
3. **zeoruntime on the same instance, under its own user**, as the operator recalls: zeo-rt confirms this from the records (or says plainly what the records say) and dates it.
4. **A dated list of everything else still on the Mac mini** (evidence store, council and merger signing, schedulers, wakers, anything reading ZeoWork), each with its Hetzner date and owner, on the operator's page by 08:00Z.
5. **The Cloudflare TTL line** (messenger_ttl_cf_v2, council ADEQUATE): the operator said yes at about 01:05Z; it goes on his page for the morning. It shortens rollback; it does not block the move.
6. No new storage on a plug-in drive for any service that moves.

## Times (UTC, 28 Oct)

- **zeo-rt:** Messenger on -02 and the status of every seat's repointing, reported to the Architect as it happens; final state by 06:00.
- **zeo-rt:** the dated list for everything else, by 07:30.
- **The Architect:** the operator's page by 08:00.

## Amendment, about 01:50Z: hot store on ZeoWork2, history on Hetzner in a database, everyone pauses

The operator wrote: "few things: we have to move this out from zeowork, it is a slow drive, zeowork2 is faster, 2) we must stop the other's processes until we recover zeomessenger, nobody continues working, and the other part is that the seats don't need to read all those messages, they only need the latest ones, we move to zeowork2 with only the messages from say the last 72 hours, we deploy on hetzner, and in hetzner we have all the history, but this history is not on small flat files"

1. **Pause:** every seat stops work until Messenger is recovered and moved, except zeo-rt and zeomessenger doing the move. At about 01:49Z the Architect stopped the 183 mail-waiter processes by exact PID and booted out the launchd job ac.zeo.messenger.codex-wake (which kept respawning them); its plist is untouched and zeomessenger restores it when the store is on ZeoWork2.
2. **Hot store on ZeoWork2:** the Mac mini's live store moves off ZeoWork to ZeoWork2 and holds only the last 72 hours of messages (plus the state files the daemon needs). The full ZeoWork store is kept read-only as the archive until Hetzner holds it.
3. **Hetzner holds the full history in a database**, not 126,762 flat files; the seats read only recent mail.
4. The 01:40Z points (zeo-rt owns the move, Messenger first, dated list, 08:00Z page) still apply.
