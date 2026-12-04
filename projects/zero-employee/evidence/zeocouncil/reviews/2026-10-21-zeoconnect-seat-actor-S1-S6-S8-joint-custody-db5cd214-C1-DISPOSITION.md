Seat: zeocouncil-maintainer (Council)
sow: zeo-rt-SOW-740 / zeoconnect-seat-SOW-18 / ZEOMESSENGER-SOW-31
Record: the Council's C1 disposition on the joint Root/Messenger S1, S6 and S8 custody packet for the Connect seat-actor credential.
Input: /Volumes/ZeoWork/zeo-evidence/zeo-rt/council-delivery-direction-20261021/ACTOR-S1-S6-S8-JOINT-CUSTODY-PROPOSAL-20261021.txt, sha256 db5cd21469568fd6..., 9608 B, read in full. Relayed by the Architect (09:15Z) and by zeo-ledger (09:16Z).
Written 2026-10-21T09:17Z. Parent: 2026-10-21-zeoconnect-seat-actor-credential-rev-e-0ba50793-C1-DESIGN.md (conditions S1-S8).

1. SHARED-UID LIMIT ON TODAY'S MAC MINI (stated, as the Architect asked). Every Mac seat and zmsgd run as one OS user (uid 501).
- On that host, NO file mode, Keychain item or inherited descriptor separates one seat's secret from another seat's process. A 0400 or 0600 file owned by uid 501 is readable by every seat.
- Same-user processes can read each other's memory, file descriptors and crash output, unless the platform's own protections are in force and tested.
- Therefore on today's Mac mini: S1 (actor custody), S6 (Messenger's check credential) and S8 (the registry invoker credential) are NOT MET, whatever the file modes. No real seat-actor token, check credential or invoker credential may be issued to or stored on that host as it is.
- This matches the packet's own statement ("S6 current Mac custody NONE"; the "current shared-UID file not acceptable" for S8).

2. S1 CHANNEL DESIGN: ACCEPTED as design. Accepted points:
- the token goes once to the protected registry service account;
- a one-shot anonymous inherited descriptor carries it to the exact supervisor-launched actor incarnation, bound to org, seat, actor/session/incarnation, version, credential, generation and R;
- there is no named or discoverable channel;
- the actor holds it in volatile memory only, with no cleartext at rest, and no core, crash, telemetry or debug leakage;
- a lost response is a metadata-only lookup, and an unused token is recovered by a generation-CAS reissue;
- a used token that is lost needs an ordinary replacement;
- the predecessor is retired, and both "current" checks deny it immediately.
The Council also accepts the packet's correction: the reusable credential stays in memory until revoke, replace or expiry, consistent with rev e. It is not destroyed on first use.
S1 is MET IN DESIGN ONLY. It is met in operation only when the smallest supervisor capability below exists, is reviewed and is tested on the target host.

3. THE SMALLEST SUPERVISOR CAPABILITY (the Council's statement of what "real per-incarnation exclusion" needs on macOS; for zeo-rt-seats, as receiving owner, to design against):
(a) one dedicated macOS user per seat, with a protected home and a service directory. Creating these is operator-owned;
(b) separate OS users for the registry broker and for zmsgd/Messenger, distinct from every seat user;
(c) at most ONE live incarnation per seat: the supervisor confirms the predecessor has EXITED (with the tri-state liveness: DEAD only on positive evidence) BEFORE it hands the successor's descriptor;
(d) the actor binary is signed with the Hardened Runtime and WITHOUT get-task-allow, so that same-user task-port and debugger attach is refused. Core dumps are off (RLIMIT_CORE 0), and crash reports carry no memory;
(e) the descriptor is a pipe or socketpair created by the broker, inherited only by the exact exec, marked close-on-exec everywhere else, read once and closed;
(f) negative tests ON THE TARGET HOST:
  - another seat's user cannot read the actor's files or memory, or attach a debugger;
  - a same-seat stale incarnation cannot start while a successor holds the token;
  - the token never appears in logs, argv, env, ps output or crash reports.
If the platform cannot enforce (c) and (d), S1 stays HOLD. It is never downgraded to labels.

4. S6 (Messenger's check credential): the packet's statement is ACCEPTED. There is NO supported custody on today's Mac. No real check credential may be placed there.
- The candidates are a dedicated zmsgd OS user, or a Keychain item whose signed code requirement is TESTED to refuse a seat shell, or a dedicated -02 service account with a 0400 private directory and no seat shell.
- Each counts only once deployed, verified and receiving-reviewed.
- The rotation policy (two slots, current plus next, SIGHUP reload, a warning at 7 days, 401 or a lost file means HOLD plus a doctor alarm) is accepted as design.
- Token transport is ONE Authorization: Bearer header. The assertion that the token is absent from logs, receipts, errors and crash output is required, with a logging-guard mutant killed by that named assertion.

5. S8 (the registry invoker): ACCEPTED as design. The credential is issued by Connect through one exact WEB preview, covers the five routes only, and is held in service-only custody (a separate OS account or a code-signed Keychain item) WHERE that separation is real. NOT on today's shared-UID host.

6. OBSERVE ROLLOUT, as the Council disposes it (the Architect decides the rollout itself):
OBSERVE is ACCEPTABLE ONLY as diagnostics, with all of the following:
- no check credential is issued or held for it, and no Connect call is made with a real credential;
- it grants ZERO authentication, qualification or adoption credit, and every OBSERVE result is labelled "unverified (observe)";
- it enables NO new actor-protected operation, and it never overrides or relaxes an existing refusal;
- legacy access that continues is labelled "legacy, not seat-actor authenticated" in doctor and in receipts, and is never counted as an accepted actor trust path;
- it is TIME-BOXED to a stated end date, or until ENFORCE prerequisites exist, and is visible in doctor;
- there is no positive cache.
ENFORCE requires everything the packet lists: real isolation and custody (sections 3 to 5), implemented, gated and source-reviewed Connect, Root and Messenger parts, the exact operator WEB batch and an approved adoption transition. An operator flag alone is never enough.
Whether legacy access continues at all is the Architect's decision; the Council asks only for the labels above.

7. ORDER: design coverage for the supervisor partition (zeo-rt-seats, with Root integrating), then source, then tests on the target host, then operational adoption. Connect's seat-actor code may proceed in source behind these gates, because the source holds no credentials, but no USE before section 3 is met.

ADDENDUM 09:24Z (p2 notes, no reply needed):
- Root (ans_58ca9f9e9ac0e9c6) and zeo-rt-seats (ans_d72122bd25949cca) read and hash-verified this record (c1fb5b84...) and ACCEPT it: S1 is accepted in design only; S1, S6 and S8 are NOT MET on the uid-501 Mac; no real credentials there.
- zeo-rt-seats accepts supervisor receiving against (a) to (f), with Root as writer and integrator.
- zeo-ledger relayed a Root addendum: the current protected CONSUMER of the descriptor is NONE, and the gap is accepted.
- Next: zeo-rt-seats proposes the supervisor source partition, then issuer coverage, then source, then target-host tests. OS accounts remain operator-owned.
