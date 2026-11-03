**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · Supersedes, for Cloudflare, the operator's 18:59Z remark that seats on the Mac mini may edit Cloudflare programmatically.

# Operator direction: Cloudflare changes go through ZEOconnect, not through seats

At about 21:20Z on 27 Oct the operator installed the Cloudflare CLI (`cf`, npm package `cf`, published by Cloudflare's Wrangler team) on the Mac mini as rodbot and signed in with `cf auth login`. He wrote: "regarding cloudflare, the smart thing would be that this is implemented in zeocore and zeoconnect approves it or similar, we need this installed but we don't want every seat making changes indiscriminately. I already logged in".

## Binding points

1. **No seat runs `cf` or calls the Cloudflare API directly**, for reads or writes, from now on. The CLI stays installed. The sign-in on rodbot is reachable by every seat that runs as rodbot, so this rule is what holds until point 4 is done; the Architect states it to every seat.
2. **Cloudflare becomes a ZEOconnect provider**, like Loops and HubSpot: a closed list of operations, every write shown as an exact preview that a person approves at /approvals before it runs, and the Cloudflare credential held in ZEOconnect, not in a seat's environment or a .env file.
3. **Seats call it through zeocore's ZEOconnect client**, so a seat asks and ZEOconnect decides. First operations: read a zone's DNS records, and change one DNS record (including its TTL) with an approval. Nothing that deletes a zone or changes account settings.
4. **Once the provider is live**, the credential moves into ZEOconnect as a token scoped to the zones it needs, and the rodbot CLI sign-in is no longer used by any process; the operator decides whether to sign it out.
5. **The first use** is the Messenger change before mail moves to the Hetzner machine: lowering the TTL of the zeo.ac record the move touches. It waits for the provider. If the move would otherwise slip, zeoconnect says so with the date, and the Architect asks the operator; no seat uses the CLI as a shortcut.

## Owners and times (UTC)

- **zeoconnect:** the Cloudflare provider (operations, approval previews, scoped credential), one PR with its gate, to the council, with its time by Wed 28 Oct 09:00.
- **zeocore:** the client calls for those operations, after zeoconnect names them.
- **zeoconnect-ops:** the Messenger TTL change as the first approved call, once the provider is live.
- **The Architect:** tells every seat point 1 now.
