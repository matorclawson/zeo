# zeoconnect PR 332 — idle ping keeps non-disconnect diagnostics — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Ask: msg-zeoconnect-pr332-review-council-20261104. Read at 04:21Z.
Head b1a84ccd3f0449c61724be51f2486f30f44617a1, tree 5732823d, base 3aea765e; open, not draft, behind 0, precheck PASS.
3 files (+38 -2); I read the whole diff. This closes my N2 on PR 329 and zeoreviewer's matching LOW.

## Verdict: APPROVE
- ping_when_idle now catches only engine.dialect.loaded_dbapi.Error. It raises DisconnectionError (replace the
  connection and retry the checkout) only when dialect.is_disconnect(error, dbapi_connection, None) is true; any
  other driver error re-raises unchanged. That is SQLAlchemy 2.0.52's own DefaultDialect._do_ping_w_event (read in
  the installed source, engine/default.py:727), minus its handle_error event hook. No handle_error listener is
  registered in this repository, so nothing reclassifies errors there.
- psycopg's do_ping (_psycopg_common.py:176) also flips autocommit inside the same try, so an error from a closed
  connection there is classified the same way.
- A non-disconnect error inside the checkout event: SQLAlchemy's _checkout fails the record (_checkin_failed) and
  re-raises, and engine.connect wraps the DBAPI error. The new test shows OperationalError "disk is full" with one
  connect and no silent retry.
- Gate cover-sb1a84cc-full-r1: all 5 sha256 match; EXIT=0; 7438 passed, 929 skipped; the head is named 4 times.
