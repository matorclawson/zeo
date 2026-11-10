# zeoconnect PR 329 — Step A idle ping on checkout — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Head ea44e2d56a20213919cefced7791d3abd041304f, tree dbfabbeb, base fc71ec23, behind 0, precheck PASS.
Written 03:49Z 2026-11-04.

## Verdict: APPROVE

## Gate receipt
cover-sea44e2d-full-r1: all 5 sha256 match the request (return.tar.gz c600e762, launcher.out 9c458285,
launcher-receipt 87aaffbe, driver-receipt 16fe06bd, original 8c7e9a1c); launcher.out EXIT=0, names the head 4 times.

## Reads
- app/database.py ping_when_idle: checkin stamps record.info["idle_since"]; checkout pings when there is no stamp or
  the stamp is older than 30 s; a ping error or a false ping raises DisconnectionError.
- SQLAlchemy 2.0.52 pool/base.py (the installed version), _ConnectionFairy._checkout: a DisconnectionError raised by
  the checkout event invalidates that one record, reconnects, and re-dispatches checkout (attempts = 2). A failed
  reconnect raises the connect error. So a dead idle connection is replaced before the caller runs its first statement.
- record.info is the per-DBAPI-connection dict, cleared on invalidate (lines 836, 864): a replacement connection has no
  stamp, so it is pinged at its next checkout.
- WEB engine: production sets pool_pre_ping False and wraps the engine; the test/dev pool_pre_ping=True path is
  unchanged. Broker engine (the pool of 1 intake) is wrapped too.

## Notes (none blocking)
- N1 (stated by the author): a connection that dies within 30 s of its last checkin is not pinged; its first statement
  fails with no retry. This is the design's chosen trade.
- N2: every exception from do_ping is mapped to a disconnection (the built-in pre-ping re-raises non-disconnect
  errors). On SELECT 1 that only adds one reconnect attempt; no caller sees a different error class than a failed
  connect would give.
- N3: the built-in pre-ping invalidates the whole pool on a failed ping; this invalidates one connection, so after a
  database restart each idle connection is pinged and replaced at its own checkout. Correct, one ping per connection.
