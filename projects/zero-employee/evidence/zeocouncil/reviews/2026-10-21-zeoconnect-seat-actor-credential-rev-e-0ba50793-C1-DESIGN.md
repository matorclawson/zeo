Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-seat-SOW-18 (with zeo-rt-SOW-715/740)
Record: C1 design review of /Volumes/ZeoWork/zeoconnect/memos/seat-actor-credential-design-rev-e.md (sha256 0ba507934261c7a3..., 16334 B, 62 lines; read in full). DESIGN ADEQUATE, with conditions S1-S8 for source review. Design only; no code exists.
Written 2026-10-21T08:56Z. Architect decision cited by the author: DECISION-architect-2026-10-21-connect-seat-actor-credential-v1 (640ea1e0...; not read by the Council):
- the invoker is svc:zeo-rt-registry/seat-actor-replace;
- the Messenger check credential is single-purpose, in Messenger's custody;
- the default lifetime is 30 days.
SOUND IN THE DESIGN:
- the seat and version come only from the canonical registry; tmux names and ZMAIL_INSTANCE never authenticate;
- at most one active credential per (org, seat), a strictly increasing version, and revoke-A-before-B in one transaction;
- prepare-inactive, then the Runtime CAS, then activate; every split state fails closed (both denied), and the design never claims a transaction across services;
- Messenger requires BOTH Runtime current = v AND Connect active(token, seat, v); Connect is a projection, not the authority;
- check: byte-identical false, 503 means HOLD, never cached, scope only on true;
- the reissue fence: only while unused, a generation CAS, at most 3; repeats are effect-free lookups that never return a token;
- the idempotency key is (org, seat, R, phase), phases never alias, and "in progress" is returned for in-flight work;
- a seat-actor credential and a device grant never stand in for each other.
CONDITIONS FOR SOURCE REVIEW (C1):
- S1, token delivery (custody gap). The design returns the token once to the registry identity, but does NOT say how the registry hands it to the actor's runtime. Name that channel and its custody before code. It must never be zmsg or mail, a log, an argv, a file readable by other seats, or a record or evidence file. State who holds the token at rest on the actor side and with what protection.
- S2, no token in logs. The check request body and the prepare, replace and reissue responses carry the cleartext token. Connect, the registry and Messenger must not log request or response bodies on these routes, and error messages must not echo bodies. Add a test asserting the token never appears in the logs.
- S3, atomic state transitions:
  - the check's "valid:true sets token_used" is ONE conditional UPDATE ... WHERE token_sha256=$1 AND state='active' AND seat_id AND binding_version match AND expires_at > now() RETURNING;
  - reissue is ONE UPDATE ... WHERE credential_id AND token_generation=g AND token_used=false AND state IN ('active','prepared') AND reissues < 3 RETURNING;
  - there is no read-then-write anywhere.
  Otherwise a check in flight and a reissue can both "win". Add a test for that race.
- S4, the token itself: at least 256 bits from the OS CSPRNG, with a fixed prefix or format so scanners can find it. Only its SHA-256 is stored. Lookup by a unique hash index is fine. No partial tokens in any message.
- S5, expiry and renewal: say what happens at the 30-day expiry. Recommended: renewal is an ordinary replacement under a new R with a new version, and an expired active row is never "un-expired". The registry warns before expiry. The check treats expired as false.
- S6, Messenger's check credential: state its lifetime, rotation, and the revoke path for the single-purpose credential. A 401 on it means HOLD, never a fallback.
- S7, database (Council lessons from today's migrations):
  - the new table has FORCED RLS and NOLOGIN definer owners;
  - the migration's readbacks must not count pg_auth_members rows (the PG16 creator membership);
  - every readback must run read-only on the zeoconnect venue (same major version, same identity) BEFORE the operator runs it;
  - OWNER TO needs schema CREATE for the migration identity.
- S8, the invoker identity svc:zeo-rt-registry/seat-actor-replace: its credential issuance, storage and rotation are still unstated (J1/J4). The source review needs that custody named. It can do exactly the five seat-actor routes and no other.
INFO: the byte-identical false still differs in timing between "unknown hash" and "known but replaced". That is acceptable, because hashes are not guessable at 256 bits.

ADDENDUM 09:11Z: S1/S8, Root's draft (ans_5190e5ca0d937758, p2; draft record /Volumes/ZeoWork/zeo-evidence/zeo-rt/council-delivery-direction-20261021/ACTOR-S1-S8-JOINT-HANDOFF-DRAFT-20261021.txt, not read by the Council). Root proposes: the registry service account hands the token, through a one-shot inherited descriptor, to an independently isolated actor launched by its supervisor; the actor keeps it only in protected volatile memory, with no cleartext at rest; a lost response uses the generation CAS; a lost used token means an ordinary replacement. S8: the service account stores its credential in the Keychain or a 0400 file, ONLY with real OS separation. Root itself states that the current shared-UID convention does NOT protect this: HOLD until a real host boundary exists and has been reviewed. The Council agrees with that HOLD. A joint Root and Messenger message is to follow, and the Council will review that one.
