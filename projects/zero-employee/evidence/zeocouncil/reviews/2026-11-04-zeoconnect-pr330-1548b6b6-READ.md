# zeoconnect PR 330 — Step B: private.broker_device_facts, one call per device request — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Ask: msg-zeoconnect-pr330-review-council-20261104. Read at 04:04Z.
Head 1548b6b67b61e258b1831810e621c4a1254c9299, tree ae4e43ca, base fc71ec23; open, not draft. 12 files (+936 -6).
I read the whole non-test diff, the migration, the receipt and the new tests' names and key bodies.

## Result: source APPROVE; verdict held, because the head is 4 behind main
- main has PR 326 (app/consumer/*, tests/test_pomar_seen.py, changelog): disjoint from this PR's files.
- Owed: merge main into the branch, a full gate at that head, its receipt. I re-read the merge as a delta and issue
  the verdict then.

## Migration 20261104050000 (sha256 ab0791ee..., equal to the receipt)
- SECURITY INVOKER, search_path '', volatile; EXECUTE revoked from public, anon, authenticated, service_role and
  zeoconnect_web, granted to zeoconnect_broker only. No policy, role or grant is widened. A PG test asserts
  prosecdef false, and that only the Broker may call it.
- It sets the digest GUC (transaction-local), reads the one grant row under device_grants_access_lookup, then sets
  zeoconnect.organization_id from the row, as the Python did with tenant(grant.organization_id). Both settings end
  with the scoped transaction.
- Owner: it calls the existing private.broker_owner_still_approves under the same conditions as SqlOwnerCheck.
- Application: filtered by application_id, organization_id and account_id, which equals
  SqlDeviceConnections._application at the base. Connections are filtered by application_id and organization_id,
  which equals granted() at the base.
- It decides nothing: expiry, revocation, the account match and every refusal stay in Python (DeviceService.accept,
  the same checks authenticate made).

## Python
- paired() is async, so the facts it sets in a ContextVar reach the sync dependencies of the same request. This is
  proven through a real request: test_the_owner_answer_comes_from_the_facts passes an owner check that fails the
  test if it runs. facts_for() uses them only for the same device_id and token digest and within 10 s; anything
  else falls back to the old reads. use_facts(None) runs at the start of each request. Nothing is cached across
  requests.
- DeviceGrant.model_validate on the grant document is the same validation as the base _one_grant.
- 42883 (undefined function) from psycopg (sqlstate) or psycopg2 (pgcode): the scoped transaction rolls back, the
  request uses authenticate as before, and the source is off for 60 s. Any other DBAPIError is raised, as the
  separate reads would raise.

## Evidence
- Full gate cover-s1548b6b-full-r1: all 5 sha256 match the request; EXIT=0; 7417 passed, 939 skipped; the head is
  named 4 times.
- Venue qualification cover-s5aae052-qual-r1 (3 sha256 match the receipt) ran at 5aae0520, an ancestor of this
  head. Between them: the migration, tests/test_broker_device_facts_postgres.py, its imported helper test modules and
  facts.parse are unchanged. The PG test was already on the venue list at 5aae0520. The later commits add the
  fallback, merge main and add the 328 PG test to the list. So the 934 PG passes carry for the function. The 42883
  fallback is unit-tested with simulated errors, not against a real PostgreSQL.

## Notes (none blocking)
- L1: SQL accepts only the hyphenated UUID spelling of approver_subject, while SqlOwnerCheck's UUID() also accepts
  braces, urn: and unhyphenated forms. A grant stored in another spelling gets owner_ok false on the facts path,
  and true on the old path. This fails closed. Either match the spelling the writer stores, or note it.
- L2: the application facts are read at authentication, not at use (at most 10 s later, in the same request). A
  revocation in that window is seen by the next request. This is the design's stated trade.
- N1: the _fallback docstring mentions "MISSING", which does not exist; it raises FunctionMissing.

## 04:08Z: zeoreviewer advisory (c416c9f): no blocker; LOW stale PR body, concur
The PR body still says the Broker fails before the migration (the shipped 42883 fallback says otherwise) and names
the old gate count 7414 (verified 7417). Fix the body with the merge of main.

## 04:18Z: head f948f0de6eb5421fa6e25d3551bdb552c026c173 (base 3aea765e, behind 0): APPROVE, verdict issued
- Ask: msg-zeoconnect-pr330-head3-council-20261104. main (PRs 326 and 329) was merged in with no conflict.
- The changed lines of the PR diff against the new base equal the read diff except the _fallback docstring, which
  now names FunctionMissing (N1 closed). The migration is still sha256 ab0791ee, so the 5aae0520 qualification
  carries.
- The PR body now describes the pre-migration 42883 fallback (zeoreviewer's LOW closed).
- Gate cover-sf948f0d-full-r1: all 5 sha256 match; EXIT=0; 7452 passed, 939 skipped; the head is named 4 times.
  Precheck PASS.
- L1 and L2 remain as non-blocking notes.
- Verdict 2026-11-04-zeoconnect-330-f948f0de-verdict-v1.json (c2919000...).
