# Interim zeocouncil review of rodriveracom/zeoconnect#97 at ecd5cdb10f53a2f8d520720d3fd7caffb2c3bfc8

**Request:** msg-zeoconnect-20261012T180644Z-fe3749 (p1)
**Verdict when sent:** REQUEST_CHANGES (1 medium, 1 low, 4 info), SENSITIVE, two voices.
- The subagent rated the seed issue LOW. **The development session raises it to MEDIUM**, because a deploy that silently reverses an operator's stop goes against the lane's own principle that absence is never permission.
- Static only: zeoconnect is Python.
- Re-check the live head before sending.

## Evidence
The bundle (4aee5e66…) and GitHub agree on ecd5cdb1 over main 3c9bf93a, pre-merge. The verify log (52519b5c…) shows 1310 passed. The venue result (ef06f04d…) shows 30/30 migrations and 85 PostgreSQL tests. The migration 200000's sha (68ad22d7…) equals the venue's, and 190000 is untouched. No dependency change and no secrets.

## Facts (the claims hold)
1. **require_owner_confirmed_admission** works as described:
   - it calls `require(OWNER_INTAKE, provider)`, so a missing or non-true global row refuses (controls.py:146-147);
   - it then refuses on a provider `admission` row that is off (:165-177);
   - global admission and revisions are no longer read;
   - Revolut fails closed.
2. **Owner re-check:** the owner is re-checked inside the connection-and-pin transaction (repository.py:81-87, processor.py:472-486). NoLongerOwner is an ActivationRefused; the vault entry is deleted and the result maps to NOT_OWNER, which is tested.
3. **The CHECK:** owner_confirmed requires proposed_subject.
4. **Member API:** owner_intake never reaches it, and the contract is unchanged.
5. **Citations and tests:** the schema.py citation is fixed, a PostgreSQL test drives still_owner, and SQLite tests cover the pre-check.

## Findings
1. **MEDIUM: applying the migration reopens owner intake over the operator's production stop.**
   - Where: 20261012200000_owner_intake.sql:24-31 seeds owner_intake ON in every database.
   - The changelog (changelog.d/97-owner-intake.md:25) and the test comment (test_confirm_first_connect.py:204) say production global admission was set OFF at 16:33. Under #96 that stop (revision >1) refused owner-confirmed keys.
   - After #97's migration, owner-confirmed keys connect again in production with no control change by any actor, because global admission no longer decides them.
   - **Fix (either):**
     - The migration seeds owner_intake to mirror the current state: OFF when global admission is off at revision >1, otherwise ON. Read back and record which.
     - Or seed OFF everywhere, and the operator turns it ON explicitly (audited).
   - Either way, the deploy note states the production state before and after.
2. **LOW: two surfaces still name admission as the incident stop.**
   - scripts/zeoconnect_admin.py:8: the example incident command sets only admission off.
   - AGENTS.md:36 and :49 list only "admission, dispatch, refresh".
   - deploy/hetzner/README.md:33-37 and the `controls show` footer are correct.
   - **Fix:** set both in the example and add owner_intake to AGENTS.md. The Architect should confirm the issue-722 stop procedure (outside the repo) now sets BOTH.
3. **INFO:**
   - No operator approval is cited for seeding owner_intake ON; only "the Architect on #96". The Architect should confirm that C2 (session possession is "revisited before admission is turned on") covers it.
   - The CHECK doesn't tie owner_confirmed to a confirmed row: a pending→admitted update that also sets proposed_subject passes, though only the Broker can do that. Separately, test_owner_confirmed_needs_a_proposed_row uses a bare `pytest.raises(DBAPIError)` and doesn't assert the constraint name.
   - test_key_intake_web.py:128 cites 190000 instead of 200000.
   - Carried over from #96: the activation re-check takes no FOR SHARE (now inside one transaction); custody put still runs before the check, though the orphan is cleaned on both refusal paths; the plain re-paste message is still deferred.

**Sent:** Sent 2026-10-12 after 21:00Z, after the operator allowed this session to resume verdicts. The live head was re-read unchanged just before sending.
