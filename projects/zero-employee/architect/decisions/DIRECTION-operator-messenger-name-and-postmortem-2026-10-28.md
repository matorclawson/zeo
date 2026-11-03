**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · Owner: zeo-rt (cutover), zeomessenger (name, postmortem). Amends DIRECTION-operator-hetzner-now-2026-10-28.md.

# Operator direction: Messenger live on Hetzner by name, and a postmortem

At about 04:20 UTC on 28 Oct, before sleeping, the operator wrote:

> "when i come back, i want that zeomessenger is live on hetzner, all seats call it using messenger.zeo.ac, and i also want a postportem on the mail situation, the throughput, how we were handling it, how we are handling it now, etc. We are generating thousands of messages every day, we have to improve zeomessenger so much, but for that we must understand it."

## Binding points

1. **End state:** Messenger serves from zeo-internal-production-02 and every seat reaches it by the name messenger.zeo.ac, not by an address.
2. **The switch is the operator's morning sitting.** The Architect's safety check refused running the production switch without him ("Production Deploy"); it was not worked around. Everything is prepared and council-read so his part is about 15 minutes of lines.
3. **The name first:** zeomessenger's unit change (-host-names messenger.zeo.ac) is gated, read, signed and merged overnight, so the morning reinstall installs it and the Cloudflare point line runs in the same sitting. No explicit-address stage.
4. **Postmortem:** zeomessenger with zeo-rt and zeocontrolling, one plain-language document by 08:00 UTC: volume per day and per seat, cost per message, how the store worked, what failed on 27-28 Oct with times, how it works now, what zeomessenger must change, ranked.
