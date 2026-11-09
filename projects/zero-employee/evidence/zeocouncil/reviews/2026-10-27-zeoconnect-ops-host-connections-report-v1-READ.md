Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 (for profrod-ops-SOW-01); request msg-zeoconnect-ops-zc-ops-host-connections-report-v1-20261027T2130
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T21:12:48Z

# host_connections_report_v1 (sha256 c109edd31749a2ef36e30539cd8826300aa930798c14097401ae0853ac8d7460): CHANGES (one P1)

## Bytes read
- The script, all 200 lines, plus the check line (b396a37b) and the run line (06c2ad05).
- The commit 26ab64b944c64c33b116ee0521a9d1de0a52c561 is LOCAL on zeoconnect-ops/records-20261012 and NOT PUSHED; the remote branch head is fdf9e5ea. I read the bytes from the local clone, and the hash matches the request.
- zeoconnect source at the deployed commit 7958b5fd5b9a75e9dafe2e52b0bb07a918547511:
  - app/tenancy.py, app/identity/application_operations.py, app/connections/models.py, repository.py (_record) and revise.py;
  - pyproject.toml;
  - migrations 20261013320000_applications.sql and 20261016090000_application_operations.sql (grants and policies).

## P1: the grants SELECT is refused, so the line can never report
- Migration 20261016090000 lines 143-149 run `revoke all on public.application_operation_grants from ... zeoconnect_broker ...`. SELECT is granted only to zeoconnect_grant_owner and zeoconnect_grant_approver.
- The header comment (line 23) says: "no runtime role holds a table privilege on it. The Broker reads only through a definer boolean function". application_operations.py lines 8-9 say the same: "the Broker holds no privilege on the grant table".
- The program's 4th SELECT (application_operation_grants) therefore fails with permission denied. All four queries share one transaction and stderr goes to /dev/null, and nothing prints before the transaction ends. The operator would see only "STOP: the read program stopped with status 1". No report, and no clue why.
- Fix: drop the grants-table SELECT and the "operation grant row(s)" count. For each (application holding the connection, exposed operation), call what the Broker itself calls: `select private.application_operation_allowed(:application, :connection, :operation)`.
  - Migration line 578 grants EXECUTE on it to zeoconnect_broker. It is a definer function, it reads the tenant GUC that tenant() binds, and it returns a boolean.
  - Print `allowed` or `not-allowed`. That is exactly the Broker's live decision: it also folds in application revocation and expiry, connection-grant ordering, and whether the granting owner is still an owner.
  - It cannot tell revoked from no-row (the Broker cannot either). Say so in the header.
- Suggestion (diagnosis): catch the exception in the program and print `STOP: program error <ExceptionClassName>`, a class name only, no message. It fits the ALLOWED STOP shape, so a future privilege refusal is visible without leaking text.

## P2 (moot once P1 is fixed)
- The `no-row` default goes through word(), whose regex ^[a-z0-9_.]{1,100}$ rejects "-", so every missing grant row would print "?". If a literal state word survives the fix, print it outside word().

## Answers to the four questions
1. YES. connections.document holds the whole ConnectionRecord dump: repository._record() validates `{**document, "connection_revision": ...}` into ConnectionRecord, whose field is `exposed_operations: tuple[str, ...]` (min 1, max 20). revise.py writes "exposed_operations": wanted. So doc["exposed_operations"] is the right source.
   - The same document also holds external_subject, external_display and secret_ref. The program loads them but prints only the operation names, filtered. Acceptable.
2. NOT GUARANTEED SAFE. applications.name is owner-typed free text, and the filter keeps any printable ASCII, including "@", so a name like a person's email or full name prints as is. Either print only the application id (app_ plus a UUID, which is enough to tell holders apart), or restrict the name to [A-Za-z0-9 ._-] and replace "@" with "?". The Architect chooses; id-only is the safer default.
3. YES for applications and application_connections. The migration grants SELECT to zeoconnect_broker, with policies applications_broker_read and application_connections_broker_read using `organization_id = nullif(current_setting('zeoconnect.organization_id', true), '')`, and tenant() binds exactly that GUC with set_config(..., true) inside engine.begin(). Rows of profrodai are visible inside tenant(engine, "profrodai").
   - NO for application_operation_grants: see P1.
   - A zero from a wrong organisation id still looks like zero. Keeping the visible-counts line is right.
4. Consistent with host_revise_at4_v2: the line STOPs if the Broker user cannot read broker.env, and running as root stays the Architect's decision. Not re-litigated here.

## Also checked
- The import under `python -I`: pyproject packages ["app"] into the wheel (hatch), with the console script zeoconnect-connections = app.connections.report_cli:main. So `app` imports from the venv's site-packages even though -I leaves cwd off sys.path. This assumes the release venv installs the project, as the console script implies; not verified on the host.
- The check and run lines follow the cleared host_health_read_v3 K1 pattern: hash-pinned scp copy, a RESULT on every failure path, zero '||' and zero double spaces. Once the script changes, both lines need the new hash.
- Not run: there is no Linux venue, and the host was not probed.
