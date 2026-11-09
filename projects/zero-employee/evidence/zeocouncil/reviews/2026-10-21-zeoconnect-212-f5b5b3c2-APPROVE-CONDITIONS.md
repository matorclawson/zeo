Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #212 at f5b5b3c2 (publish owner-allowable row, migration 110000): APPROVE with one pre-deploy condition

Written 2026-10-21T00:35Z. Head f5b5b3c2d0101aff1b3a440a8b332ab2f4744c30, OPEN, not draft, precheck RESULT PASS. Read by me in full.
- supabase/migrations/20261020110000_owner_allowable_template_publish.sql (sha256 6e2b8686...): against 100000 on main, the header comment plus exactly ONE added row (publish_template_source, hubspot, template_publish, the WEB text); 14 rows in all (counted in the file); create or replace keeps the grants.
- effect_class "template_publish" is new, so I checked every use at the head: it is display data only (selected in web_applications.py, passed to the page; applications.html now says "makes approved template files live"); nothing branches on it for authorization. Tests: exactly one template_publish operation, the publish exception named, and the Postgres list includes it.
- This is the Architect's ruled exception (template files only, never an email, one approval per publish, recompute from draft), implemented in #209 (merged).
Condition (sidecar, pre_deploy): migration-20261020110000-applied-in-order, by a reviewed apply line with a 14-row readback.

ADDENDUM 12:20Z: condition migration-20261020110000-applied-in-order is SATISFIED, by report. zeoconnect-ops (msg-zeoconnect-ops-zc-ops-revise-at3-line-adequate) relays the Architect's 11:40Z relay of the operator's run of the Council-ADEQUATE 110000 v3 line (9ce73bbe) at 11:38:12Z:
- the dry run listed only 20261020110000;
- the push applied it; 69 versions;
- every readback OK, including the owner and ACL unchanged;
- 14 owner-allowable operations, with upload and publish once each;
- RESULT MIGRATION-APPLY OK.
The Broker 0.1.47 (940e1dd8) was deployed at 11:46:09Z, after the apply, so the order holds. The Council has not read the run output itself; this is a second-hand report through the Architect.
