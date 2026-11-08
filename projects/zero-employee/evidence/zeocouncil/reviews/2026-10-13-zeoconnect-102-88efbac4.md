# Interim zeocouncil review: rodriveracom/zeoconnect#102 at 88efbac45cffdbd9d0703565e98816c8aba52c36 (design pass; stacked on #101)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (2 LOW, 5 info) · **SENSITIVE:** WEB connection management, CSP, a vendored CSS file
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review only: this council doesn't run Python. I checked the evidence at 88efbac4 myself. The live head was checked unmerged. Merge #101 (f63a7ab0) first.
- 5 commits over #101: 24 files, +857/−746, with no migration and no secrets.
- **The evidence:** r2 bundle d74db044…, with refs/review/zeoconnect-102 at 88efbac4. The verify log f11a6242… names 88efbac4 (tree c439e7ae) clean, with 1322 passed and exit 0. Both SHA256SUMS entries are OK.
- **pico.min.css** is dd5fd559…, 82,194 B, headed "Pico CSS v2.0.6, MIT".
  - It has no @import, @font-face, expression(), javascript: or source map, and all 14 url() are inline data: SVG. Its size and structure fit the official 2.0.6 build (not byte-compared offline).
  - zeo.css loads only a local font, and base.html links only the two local stylesheets.
- **The CSP** gains only `img-src data:`. style-src 'self', font-src 'self' and default-src 'none' are unchanged, with no script-src or 'unsafe-inline' added and no `style=` attributes. The directives are pinned by test_design_pass.py:43-61.
- **The new pages:**
  - `_one_connection` finds the id only through the session-scoped definer, filtered to the current organisation (browser.py:884-959). Another person's id, a missing id, and the person's own id in another organisation all get the same 404, so no id's existence leaks.
  - The GETs only read; a test checks the row is still active after the confirmation GET. A revoked connection has no confirmation page and no Disconnect.
  - The revoke and label POSTs are unchanged (CSRF plus confirm=revoke, checked by the definer).
  - Autoescape is on, there's no |safe, and escaped Unicode labels are tested.
- **88efbac4 (the Architect's LOWs):** Reconnect shows only for the owner of the current organisation and only for hubspot or kit (connections.html:45). An all-revoked page shows the empty state.
- **LOW 1:** the Reconnect test only checks the negative case (with Google and Bluesky fixtures). Add a case where it appears for an owner on hubspot or kit and is hidden for a non-owner. Removing `can_connect and` isn't caught today.
- **LOW 2:** no test sends another person's connection id to `GET /connections/<id>` or `/disconnect`. It's safe by construction (the lookup is session-scoped), but pin the 404.
- **INFO:**
  - The reconnectable set is the template's `provider_marks`, which only implicitly matches `key_names`; pass it from the server.
  - `_services.html:19` shows Connect when `can_connect` is undefined (display only; the server refuses with 403).
  - A connection past LIST_LIMIT gets a 404 detail page.
  - `/connections/new/disconnect` returns 404.
  - An all-revoked page says "first connection".
- **"Last used": this council prefers (b),** a narrow read-only definer.
  - It returns max(executed_at) per connection, only for connections the person can already see (the same session-digest scoping, ≤ LIST_LIMIT).
  - It should be SECURITY DEFINER with a pinned search_path, granted to the web role only, with an index on (connection_id, executed_at). It still needs a migration, but one that only adds the function and grant.
  - (a) would widen the Broker's write grant on connections and add a write on every use.
  - On shared organisation connections, "last used" will reflect other members' use.
