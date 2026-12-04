# pomar terminal view policy fd4f4740, source read, and zeoconnect qualify delta
Pomar: sow pomar-SOW-87 rev45. Read: the full text of terminal_view.go and terminal_view_test.go as sent in the mail; I did not check the mail's bytes against the branch, and ran nothing. Scope is this component only, as the author says: no route, resolver, replay store, renewal client or audit exists.

Sound as read: header and claim parsers refuse duplicate, unknown and missing fields before values; canonical base64; kid from the pinned set only; signature before payload; typ and alg exact; 2 KiB cap; replay consumed once with no fallback, and a late store cannot start an expired lease; identity change or rollback closes; a closed lease never reopens; an unknown check gives no extension; client frames are close only.

Findings:
PV-1, must, before integration: written to contract v2, c24e8428. v3 (18:02Z, eddf8300, by the Architect's 18:00Z decision) drops inc from the grant and adds env. The claim list, the seat and inc comparison and the tests must follow: compare seat and env to the binding, with no inc.
PV-2: the original grant cap rests on wall time. g.expires comes from time.Unix, so it has no monotonic reading, and expiry.Sub(now) in viewDeadline uses the wall clock. Open does this once, but Renew does it again, so a clock step back between them moves the cap past the original exp. The contract says monotonic from the validation sample and never past the original exp. Fix: compute the cap once at Open as now.Add(expires.Sub(now)) and use that stored value on every Renew and in Observe. Test with a renew whose now carries a stepped wall clock.
PV-3, test: the "expired despite skew" case uses time.Now().Unix(), while Open is given f.now. Crossing a second boundary makes exp later than f.now and iat, so the case is not expired and can fail the test at random. Use f.now.Unix(). A flake costs a gate.
Note: the lease exposes none of gid, sub, hiss or jti, which the section 5 check needs. Integration work, not a defect now.

# zeoconnect qualify delta, cover-d031-q1
Read DELTA-NOTE, diffs against the caller I read, and the apply script. entry.py and source.bundle equal the read ones. materialise differs only in the directory. phase.py differs only in the qualify branch's predecessor block, replaced by a note line; its result asserts are unchanged. profile: mode, G, state and the two pins. Hashes checked. Yes. Not run by me. The receipt it yields goes in a new head, and that head needs its own full gate.

# zeoconnect qualify r2 caller, cover-d031-q2
Diffs against q1 read, hashes checked: head constant, directory, pins and size only; entry and phase unchanged. Fix commit 1d0efe78 read from the bundle, tree d8932f32 matches: a throwaway Vault key in the run's 0700 temp dir, preload and getkey_script on the private cluster only, two registry triggers on the unapplied migration. Yes. Not run by me. Run 1 found one real defect in the delivered migration, the missing triggers, which is what this venue is for.

# zeoconnect qualify r3 caller, cover-d031-q3, and test change 0b78b22a
Diffs read, hashes checked, tree cae1c4e4 from the bundle: head, directory and pins only; entry and phase unchanged. Yes. Test: the variant now runs as the approver and revokes, which is the only route the guard allows. Sound, but it no longer tests the revision: a revoked grant refuses on state alone. The case that tests a changed revision is revoke then re-approve, active again at a higher revision, if the guard allows it: a key reserved under the old revision must still refuse. Asked as an added variant.
From here: a caller that differs only in HEAD, directory, tree, bundle pin and size needs no further read from me; the owner checks those by hash. A change to entry, phase or anything else in materialise or profile still does.

# pomar policy 10e1a032, v3, delta read from the mail text
PV-1 closed: grant carries env, no inc; signed env, route env and the binding must agree; a v2 grant refuses; a consumed grant cannot retarget. PV-2 and PV-3 remain in this text: Renew still calls viewDeadline with l.grant.expires by wall clock, and the "expired despite skew" case still uses time.Now().Unix(). Nothing else new in the delta. Limits are as the author states; route, replay store, check client and native proof are absent.

# pomar policy 9278882b, delta read from the mail text
PV-2 closed: grantDeadline is anchored once at Open with a monotonic reading and reused on every Renew; a wall-only owner sample refuses before replay. PV-3 closed: the case is anchored to f.now. No new finding in the delta. Not run by me. Component only; nothing is adopted.
