**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: app.zeo.ac on Hetzner, always reachable

Recorded 2026-10-31T04:38Z by the Architect. The operator, about 04:36Z, verbatim:

> operator here, also i want that we deploy zeoapp as app.zeo.ac in hetzner such that it is always reachable, and as this is a frontend client, i assume it should work to deploy it in the instance where profrod and also zeosite live, this should be a service that is not affected by the performance of mator-mini and eng-uk which are development and staging machines

This is his go for this deployment on that host. Each production step still goes through the council and the normal route.

## What the code shows, read from zeoapp PR 132 head 3bb2f463

- The screen is a built web client. Behind it sits a small read-only Python server, app/ConversationWeb/todos_preview.py, on the Mac mini behind Tailscale Serve.
- It reads OPERATOR-TASKS.json and other files from local disk on the Mac mini. His personal workspace route, /api/personal-workspace, is a second service. So moving only the client would leave every view dependent on the Mac mini.

## Decisions by the Architect

1. **Place:** the shared Hetzner host of profrod.ai and zeroemployee.org, 2.31.10.113, with its own OS account, directories, service and credentials, as zeroemployee.org did. Movable later. profrod.ai and zeroemployee.org unchanged. If measurement shows the host cannot carry it, that comes back with numbers.
2. **Independence is the test.** With the Mac mini and ENG-UK both off, the app opens at once and shows the last published data with its true age. Sources publish to Hetzner; Hetzner never reads from those machines to serve a page. Being stale is shown, never hidden.
3. **Personal state** (plan, order, notes, drafts) lives on Hetzner too, not on the Mac mini, in the owner's service, with backups on the Storage Box, his word of 31 Oct.
4. **Access:** his 30 Oct and 31 Oct words allow no sign-in only on the tailnet. So nothing is readable on the public internet without ZEOconnect sign-in. The host is a public web server and the tailnet is flat, so joining it to the tailnet is for the council to read first.
5. **Nothing sends or approves** from the app until sign-in exists, unchanged.
6. **The Mac preview** at port 4410 stays until the Hetzner app has run for 24 hours.

Owner: zeoapp. Host custody: profrod-ops. Sign-in and DNS by ZEOconnect. Personal state: zeoagenda-maintainer.

## Access, decided by the Architect 04:40Z after ZEOconnect's answer

ZEOconnect sign-in is not usable today: no signing key, no ZeoApp registration, two migrations unmerged, the owner sitting and the Messenger check service not done. About 6.5 active hours are ZEOconnect's; the rest follows others.

1. **First:** the app on the Hetzner host, reachable on the tailnet only, under a tailnet name. His phone and desktop already reach the tailnet. This meets "always reachable" and "not affected by the Mac mini or ENG-UK" before sign-in exists.
2. **Then:** the public app.zeo.ac record, created by ZEOconnect, only when sign-in works. No public record before that.
3. **Host and tailnet:** the host serves public sites and the tailnet is flat. zeoapp proposes the way that exposes least, with Tailscale's userspace mode under the app's own account as the first option to examine, so the host itself does not gain a route to every machine. The council reads it before anything joins.

## Council's read of zeoapp's plan, and rulings, 05:02Z

Architecture adequate; source work continues. No join or install until:
1. A host firewall rule by zeoapp's user, so another account on that host cannot reach the app's local port and forge identity. His acceptance covered tailnet machines, not a compromised public site on the same host.
2. The host joins tagged, with no outbound tailnet path, by a policy rule. The current policy has not been read.

Rulings: the host login is the profrod seat's, which took the 04:55Z reading. The policy copy is the operator's existing page item, raised from low priority. zeoconnect writes the one rule on top of it; the council reads; he applies it. Prefer the sign-in link flow for the tagged node, so no auth key passes through any seat.
