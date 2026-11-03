sow: zeoconnect-ops-SOW-11

# Rasa HubSpot move: RESULT (2026-10-20, 05:16:01Z)

Source of the result: the Architect's msg-architect-20261020T051646Z-6c2165, quoting the operator's output of the single run of rebind_move_v4 (ZEONEWSROOM-SOW-56). Ops did not run it and has not read the database; this record holds only what was reported.

- Script: rebind_move_v4.sh sha256 1337a6c448aee7f9a38393c485e803a2f15e59ba4ed039876d2239207208eeb5 (council ADEQUATE ans_3766deeb64c85370, commit 2ba2fc04c). Release it ran from: 0.1.21 (feed 000021-1f655542bd1f, receipt 0.1.21-21, 2026-10-20T04:58:45Z), manifest target_account_id acct-dd4c08dd0f444bc3837fbeaeaf590b94, attempt 1.
- Reported: DRY-RUN exit 0, MOVE exit 0 ("Moved. The source is revoked and its key deleted from custody"), REPORT exit 0.
- New connection: con_hubspot_1d936b95720857baa9b1056c8df875ac in rasahq. Source con_d4f97822-3d7a-4168-bd13-de9f7befc241 is out of zeroemployeeorg (revoked). Both at 05:16:01Z.
- Wording of the move itself: the source's key is deleted from custody (logical); backups and point-in-time recovery keep a copy for their window and the key stays valid at HubSpot until rotated there.
- Run history, in order (all by the operator, each stopped before any change until this one): v2 stopped at the manifest read (the app package is in the venv's site-packages, not the release dir); v3 stopped at the dry run (Settings profile; the unit's Environment lines); v4 moved. Fixes: v3 (6f15f1320), v4 (2ba2fc04c).
- Open: the connector_revision move (hubspot.newsroom@1 to @2) memo (49ef0884c) was written for the OLD connection; the active HubSpot row is now the new one. Whether @2 is needed is zeoconnect's answer to the five questions.
- Standing statement: credential restorability is UNPROVEN until the SOW-13 test-credential restore passes; no promise that no connection needs re-consent.
