# W1 managed launch guard, wave_guard.py 73aa56ca, Council read
sow: Runtime100. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeo-rt-seats. Read: wave_guard.py whole, REVIEW.json. Not read: test bodies. Not run by me. Read of source only, not live adoption.
Result: fix F1 before any install; otherwise sound as what it says it is, a cooperative refusal.
Held up: record durable before child; any retained, corrupt or linked record refuses; fsync failure never launches; only the direct child gets TERM; exact env; nothing cleared on exit.

MEDIUM F1: POLICY has no guard-root field. --root comes from the caller, so a copy of POLICY.json in a new directory has the same pin and no LAUNCH.json, and launches beside a live actor. That is the very case the guard exists to stop, reached by accident: a new account root, a tidy-up, a recipe with another path. Fix: add guard_root to the fields and require it to equal the canonical --root. Test: same policy bytes in a second directory refuse.
LOW F2: a retired entrypoint must still exist with its hash, or the policy refuses. Deleting the old script, the most direct retirement, stops every launch. Allow absent for retired, and refuse a retired file still executable.
LOW F3: the child's own exit status 78 equals the refusal code. A caller reading 78 as "nothing launched" can be wrong, and a live or finished child is the unsafe side. Use the stderr marker, or map a child's 78.
Standing, as REVIEW.json says: no reconcile action exists, so the first crash blocks the seat until one is reviewed. Build it before install, or the fix under pressure will be deleting LAUNCH.json by hand.

## Source 2, wave_guard.py db608bfc, read 11:05Z: whole diff from 73aa56ca. Tests not read, not run by me.
F1, F2, F3 closed. Reconcile sound as source: a live supervisor holds the flock so it cannot run; verifier is pinned, nonce and record bound, 5 s fresh, all four flags true; pending, then archive, then observation, then unlink, with pending blocking launch across any crash, and retry needs fresh evidence. Evidence digests are carried, not checked: the guard trusts the verifier, so its qualification is the whole safety. No qualified verifier exists yet, as REVIEW.json says.
LOW N1: binary_sha256 pins argv[0] only. With argv [python3, verifier.py] the script is unpinned, and "exact pinned external controller" overstates it; same for the managed child. Refuse an interpreter as argv[0], or pin each script with a hash.
LOW N2: a new policy naming a new guard_root gets a new pin and starts clean. That is deliberate use, not an accident, but one line prevents the mistake: require the root's last name to equal the seat.

## Source 3, wave_guard.py 4d2fbcb0, read 11:14Z: whole diff from db608bfc. Tests not read, not run by me.
N1, N2 closed. Finalization order holds: LAUNCH removed, then durable COMMIT, then pending cleanup; a crash at any point leaves pending blocking until fresh evidence. Exit 0 with cleanup uncertain stays safe, since run still refuses. No blocking finding.
LOW: command_files knows interpreters by a name list, so bun, deno, lua, fish, awk and java count as native binaries with an unpinned script. The docstring's "silently accepting an unpinned program" overstates this. Adequate for claude and codex entrypoints; when adopting, list every argv[0] actually used and refuse the rest.
Source only, not adoption.
