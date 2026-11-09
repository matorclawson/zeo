Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #200 at EXACT head 937e195b6495e4edf953417640c7b270a84bd565 (supersedes 032a18bb; PR base 1160f9e1, merge-base d94c18a2; 21 files, +2076/-3). Static review by a Council agent at 11:12Z. Verdict: CHANGES (three P2). The MIGRATION SQL is clean, and the escaper and draft_url are sound.
IDENTITY:
- supabase/ is byte-identical between 032a18bb and 937e195b.
- The receipt sha 727b95b1 is the sha256 of 20261020070000_approval_snapshot.sql, not of the run file. The run file snapshot-run2.json hashes to aa6d51d0. Label the receipt that way.
- The run shows 65 migrations applied, 569 PG tests passed, and the 4 snapshot cases passed. .source names c267e349 (clean tree, and the tree matches). c267e349..937e195b touches no SQL.
- The gate at 937e195b has the head on its first and last lines, dirty 0, exit 0, and 2859 passed (9 new tests).
MIGRATION, verified clean:
- Both functions are SECURITY DEFINER with search_path '', owned by zeoconnect_web_definer. EXECUTE is revoked from public, anon, authenticated, service_role and broker, and granted only to zeoconnect_web. The ALTER OWNER has the schema CREATE granted and then revoked.
- web_view_approval's predicates equal 20261009230000.
- web_pending_approvals:
  - The caller comes only from the zeoconnect.session_digest GUC, with the session active, browser_digest set and the session unexpired.
  - The membership must be active in column and document, unexpired, with the same issuer, subject and org, and the document role must be owner. The approval's account must equal the membership's account, as decide requires.
  - There is no org or user parameter. The after_* cursor is a position only.
  - Revoked owners are excluded. The primary keys make duplicate rows impossible.
  - Order (expires_at NOT NULL, approval_id PK) is total, and the row comparison matches ORDER BY. limit 51 is fixed in SQL.
  - Every RLS read is at least as wide as the filter. The only deliberate narrowing is application_name, null for a non-owner.
- web_decide_approval and the digest are untouched.
ESCAPER and DRAFT_URL, sound:
- Everything goes through html.escape(quote=True). Text is cut on raw values before escaping, and the render is cut only between whole sections, so there is no half entity and no half tag.
- class values are literals. data-widget is escaped inside double quotes. alt is always empty.
- src must start with literal lowercase https://, be at most 500 characters, and contain only code points 33-126. So HTTPS:, javascript:, data:, //host, spaces, control and Unicode characters all become a span.
- completeness is hard-coded "partial".
- draft_url: the host is only regex-matched app(-region).hubspot.com from HubSpot's own uiDomain text, falling back to app.hubspot.com. The portal is external_subject. The id comes from own_draft_id. It is built only for update_draft on HubSpot, and any error gives null.
- malicious.json, traced by hand, is safe. All five fixture digests recompute.
REQUIRED:
P2-1 (app/broker/snapshot.py; the contract's "Bounds"): the stated bounds are NOT enforced.
- _cut (2000) covers only subject, name, plain_text and widget leaves. These are never cut: from_name, from_email, reply_to, template_path, Kit email_address, widget keys, module, path, field_names and flex_area_keys.
- _fit (around :323-337) can only pop widgets and halve plain_text, then breaks while still over 16 KiB.
- The snapshot is built from raw arguments, before strict dispatch validation. So a request with a 1 MB from_name stores about a 1 MB snapshot, and the pending list can return 51 of them.
- render() leaves the h1, p.from and p.plain parts unchecked. html.escape can grow text up to 6x: 2000 " characters become a 12,000-character <p> while limits.truncated stays false.
- MAX_RENDER counts characters where the contract says KiB, and nothing checks the 24 KiB whole.
- A render cut does not set limits.truncated.
- The test covers only the friendly fixtures.
- Fix: cut EVERY string field, size-check the header parts after escaping, measure UTF-8 bytes, check the whole snapshot at the end, set truncated on any cut, and add an oversized fixture.
P2-2 (app/broker/web_approvals.py _application_name, around :222): SQLite parity. SQLite returns application_name to a non-owner member, where PG returns null through RLS. Add the ownership check, and a member-viewer test on both backends.
P2-3 (contract/approval-snapshot-v1.md:17-19 against the "Rendering" section): the contract contradicts itself. It says images are "shown as its address, never loaded", but the render emits <img src="https://...">. Any https URL passes, so a requester can place a tracking pixel, and the approver's browser reports when, from where and with which user agent the approval was opened. Pick one rule: spans only in v1, a Connect proxy, or a rewrite of lines 17-19 that names the exposure. Council recommends spans only in v1.
P3:
- (1) PG tests are missing: a second person's pending rows, an org with no membership, a revoked or expired membership, an expired session, a null browser_digest, a catalog check for web_pending_approvals (owner, prosecdef, proconfig), and any non-null application_name.
- (2) hubspot_draft_url's str.isdigit() accepts Unicode digits. Use fullmatch [0-9]+. This affects the path only.
- (3) Escaped text is not neutralised: bidi and invisible characters can spoof the displayed subject.
- (4) The Kit audience is always "specified", with a null summary.
- (5) Fields missing from the snapshot: Kit preview_text and description, and HubSpot kind, subscription_id, office_location_id and campaign_id. Kit HTML is labelled plain_text.
- (6) ROLLOUT: apply the migration BEFORE the WEB code. ApprovalRecord is extra=forbid, so a Broker rolled back past this PR cannot load snapshot-bearing approvals. This becomes a rollout condition on the verdict.
- (7) "Immutable" is by convention only: the Broker role can UPDATE the document, and snapshot_digest is a content id, not a seal.
- (8) The view now shows non-owner members the requester's device_id and device_name, by design.
NOT RUN: python3, the tests, make, PG. The venue run and the gate are the owner's; Council read them.
