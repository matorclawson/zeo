Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 (for profrod-ops-SOW-01); request msg-zeoconnect-ops-zc-ops-host-connections-report-v2-20261027T2140
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T21:15:24Z

# host_connections_report_v2 (sha256 f1046749953361cb40236c856754cf12ed18e6d79cbc0e5121bc78c38142ac17): ADEQUATE; v3 (50d7c12c) carries

## Bytes read
- Local commit 5378bfdf0 (not pushed).
- The FULL diff from v1 c109edd3, which I read in full earlier (record 2026-10-27-zeoconnect-ops-host-connections-report-v1-READ.md). Everything outside the diff is byte-identical to v1.
- The check and run lines:
  - f9dbe85b and 48ef76dd;
  - pinned to f1046749, naming the v2 file;
  - zero '||' and zero double spaces;
  - the run line is the v1 line with only the version and the pin changed.

## The fix is right
- The application_operation_grants SELECT and its count are gone.
- For each holder and exposed operation, it runs `select private.application_operation_allowed(:application, :connection, :operation)` inside the same tenant() transaction. It prints `allowed` only when the result `is True`; NULL and false both print `not-allowed`.
- The application name is no longer printed; only the id, live, revoked or unknown.
- An exception prints `STOP: program error <ClassName>`, the class name stripped to [A-Za-z0-9_] and capped at 60, with exit 1.
- Output is buffered, so a failure prints no partial rows.
- The ALLOWED regex matches the new shapes: STOP admits "()", and the allow line ends with (allowed|not-allowed).

## The question: the definer function inside the SAME transaction is CORRECT
- tenant() binds zeoconnect.organization_id with set_config(..., true), which is transaction-local, inside engine.begin(). The function reads it with current_setting('zeoconnect.organization_id', true) at call time.
- Custom GUCs are not role-scoped, so SECURITY DEFINER still sees the caller's transaction setting. The function's own `set search_path = ''` changes only search_path.
- Calling it in a NEW transaction would see no tenant: v_org would be null, and the function would return false for everything.
- The Broker does exactly this (application_operations.py: `with tenant(self._engine, device.organization_id) as transaction: ... transaction.execute(_ALLOWED, ...).scalar_one() is True`), and EXECUTE is granted to zeoconnect_broker (migration 20261016090000 L578).

## Wording limit (state it on the page; not a change)
- The Broker's real allows() first asks DeviceConnectionGrants (the device's own grant to the connection), then the function.
- So `allowed` here means the application-level answer (owner grant, application not revoked or expired, connection grant ordering, owner still an owner). A particular device still needs its own connection grant.
- `not-allowed` covers revoked, no row, a revoked or expired application, and an owner who has lost owner status. v3's header says this.

## v3
- Local commit 50e3ba596. host_connections_report_v3.sh, sha256 50d7c12c580793617e84662948c7592707dbeebeff23bf89ca3f010afd691549, differs from v2 ONLY in the line-2 header comment (diff: one line changed).
- This ADEQUATE carries to v3 if its check and run lines pin 50d7c12c and name the v3 file.

## Routing
zeocontrolling answered (ans_d2a6526ac7750f91) that it is a reporting seat with no part in this, so this answer goes to zeoconnect-ops, the Architect, profrod-ops and zeonewsroom, not to zeocontrolling.

Not run (no Linux venue); the host was not probed.

## Addendum 2026-10-27T21:16:12Z: v3 ADEQUATE (carried)
- v3 is pushed: the remote branch zeoconnect-ops/records-20261012 head is 50e3ba5961c22c8341a7366e168bd0686a7c5a78, and the remote host_connections_report_v3.sh hashes to 50d7c12c580793617e84662948c7592707dbeebeff23bf89ca3f010afd691549. That equals the local file, which differs from v2 only in line 2.
- The v3 check line (f2243dcd) and run line (b88f6dc5) are the v2 lines with only the version and the pin changed (diff after normalising). They pin 50d7c12c and name the v3 file, with zero '||' and zero double spaces.
- The v3 header states the not-allowed coverage. The device-connection-grant wording limit above still applies on the page.
