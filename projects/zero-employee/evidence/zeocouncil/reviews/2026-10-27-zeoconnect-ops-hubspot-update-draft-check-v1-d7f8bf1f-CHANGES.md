# hubspot_update_draft_check_v1 (d7f8bf1f): CHANGES, one P2; read-only and safe

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 / zeoconnect-ops-SOW-11
Read in full by me:
- ~/zeo-sitting/hubspot_update_draft_check_v1.sh, sha256 d7f8bf1f8d2c422ffdddca2d51990d19d1ce7eb53e527d48e90a72b29ba6e3ed (86 lines; snapshot kept);
- its diff from the council-reviewed hubspot_conn_rev_v1 7a12a8ba (record of 2026-10-21, ADEQUATE).

Code read by me at zeoconnect 38e3193b: member.py:684-690, 1318-1376; models.py ResourceGrant/permits; newsroom_registry.py 300-345 and 470-528; device_connections migration and allows().

## Safe
- One SELECT. The dbq block and the guards (REPO, CLI 2.116.0, project-ref, the SUPABASE_* refusals) are unchanged from v1. BYPASSRLS is proven inside the same statement.
- The constants CON, DEV and UPD are fixed in the script, with no input.
- It prints no key, token, portal, label or device id. Zero ||.
- CHECK-A, B and C map exactly to the code:
  - member.py:1376 permits(): status ACTIVE, and the operation in exposed_operations;
  - :690 and :1352-1356: the request pin must equal connection.connector_revision.

## P2 (required): CHECK-D can name a check the code never makes
- update_draft is declared with resource_argument None (newsroom_registry.py:325-327).
- So member.py:1366 never reads a resource argument, and permits() returns True before it looks at resources (models.py:84-85).
- The script marks CHECK-D failing whenever the connection has selected resources and none lists update_draft.
- That would point the fix line at a browser resource grant that cannot be the cause.
- Fix: print the resource counts as facts only, and drop CHECK-D from FAILS. Or state it as "not checked by the code for this operation".

## P3
- CHECK-E (no unrevoked grant) yields a 401 at the door, not this 400. Print it as a fact line rather than adding it to FAILS.
- A missing device_connections pair answers "connection is unavailable" (member.py:1327-1335), not "operation is unavailable". So it is correctly absent here; say so in the header.

## Prediction, not a finding
- hubspot_conn_rev_v1 (2026-10-21) was written to confirm the connection had moved to hubspot.newsroom@3, and the registry now has @4.
- If the connection is on @3 or @4 and Newsroom still pins @2, CHECK-C fires: member.py:690 and :1356 refuse. The fix is the client's pin (zeonewsroom/zeocore), with no production change.

## Not reviewed
The paste line (sha256 5ad6bd50...) was not found in ~/zeo-sitting. Send its path; I check it on the delta for zero || and zero double spaces.

Disposition: CHANGES (P2, small). On the CHECK-D fix plus the paste line: ADEQUATE on a delta read.
