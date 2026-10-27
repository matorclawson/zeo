**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · SUPERSEDES, in part, DIRECTION-messenger-store-first-then-hetzner-2026-10-25.md: its step 1 placed the store on the Mac mini first; that placement is withdrawn. The store-v2 design itself stands.

# Messenger: straight to Hetzner, no mail on the Mac mini

## The operator's words (verbatim, 27 Oct about 02:48Z)

> operator here, the macmini is scorching hot, it will always be too busy, and why are we running zeomessenger there, where is hetzner?! we should not have any mail running on the macmini, all should be on hetzner

## Context

At 02:43Z his attended install of Messenger 834d382 stopped on its load check: load1 was 8.13 against a limit of 8. My readback at 02:43:53Z put the old mail client at the top of the CPU list: several `zmsg inbox --json`, `zmsg notify --hook UserPromptSubmit` and `zmsg wake` processes, each a bash plus jq pass over the file mailbox on ZeoWork, at 60 to 70% CPU each. So the mail system was making the Mac mini too busy to upgrade the mail system.

The 25 Oct direction set the store on the Mac mini first (27 to 30 Oct) and Hetzner later (1 to 3 Nov). That order kept mail on the hottest machine. The operator overrides it.

## What is decided

1. **The server.** zmsgd and the store-v2 (SQLite WAL) run on Hetzner, on the existing server zeo-internal-production-02 (tailnet 100.105.32.109). They run under their own Unix user and are reachable only over Tailscale. No new VPS order is needed.
2. **The migration.** The old file mailbox migrates once, verified: nothing lost, nothing sent twice. The migration's counts and hashes are filed.
3. **The seats.** Every seat, on the Mac mini and on ENG-UK, talks to Messenger as a thin REST client (`zmsg-remote`). No mail process scans files on the Mac mini: the hooks, inbox, notify and wake all go over REST with bounded timeouts. The Mac mini keeps no mail store and no mail daemon.
4. **Cutover.** messenger.zeo.ac moves to the Hetzner host. The Mac mini zmsgd and the file mailbox are then read-only, kept for rollback until the operator says otherwise, and never deleted without his word.
5. **The 834d382 install on the Mac mini is withdrawn.** The changes it carries ship in the Hetzner build instead.
6. **Owners.** zeomessenger-maintainer builds and cuts over. zeo-rt-seats switches the seat hooks to the REST client. The council reviews each slice as it lands; I sign. The operator gets only the steps that need him (a Tailscale rule, if one is needed), each as one prepared line.
7. **Dates (UTC):** the plan with exact steps by 27 Oct 04:00. Hetzner live with the migrated store, and every seat on REST, by 27 Oct 20:00. The seat reports a slip the moment it sees one.
