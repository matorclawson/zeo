Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / PROFROD-SOW-265

EARLY REVIEW of DRAFT host_revise_kit_v1.sh (records b6ff1a5b, sha256 6a0bd4a3; harness 357ccddf), 2026-10-24T20:22:49Z. Method: a Council-delegated static read, plus a diff against the reviewed host_revise_at3_v3 (f517b417) and #250's source (9b1731b6). I re-checked P1 myself at app/api/application.py:794-815 and owner_allowable.py:122.
DISPOSITION: CHANGES (small).
- P1: the allowlist block (:117-227, OPSADD, header item 3) does NOTHING useful and restarts the production Broker. read_page is owner-allowable, so the env allowlist is ignored for it (application.py:796-813), and the restart can turn in-flight executions on other connections ambiguous. DELETE the block. At most, replace it with a read-only check that the installed OWNER_ALLOWABLE_IDS contains kit.subscribers.read_page. What actually admits a call is migration 20261024170000 in production plus the owner's grant at WEB; state both in the run report.
- P2: there is no readback after the apply. Re-run the dry run and require "Already revised." (revise.py:184-188), and "kernel binding: bound" if the first dry run printed bound, before REMOTE-DONE. Do not run a read_page smoke from the host: it returns subscriber addresses.
P3:
- (a) compare the ruling too: sha256 01fc01a680685c65142b0257a963f603e36572e88d350a599ad252f8690d3997 (336 bytes);
- (b) the status-7 text names #211, not the #250 release;
- (c) require "Dry run: every check passed" or "Already revised.", not exit 0 alone;
- (d) print that the revision has no undo (the manifest only moves forward);
- (e) add a harness case where an execution opens between the dry run and the apply;
- (f) moot if P1 is applied: set -e inside if ! ( ... ) is ignored, and the backup hash is not printed.
PASSED:
- the manifest check (3 entries, Kit last, 7 fields exact, add_operations exact, rulings distinct, the ruling read from the entry);
- quoting through ssh stdin, runuser and env, traced with no re-parse;
- the CLI picks the entry by the exact string;
- any open execution N != 0 stops before an edit, and the CLI refuses one opened after the dry run;
- the host key and K1 are pinned; every exit prints RESULT; 0 '||'; ASCII; sh -n OK;
- kernel binding: revise.py:205-237 moves the row and the binding in one CAS (the #190 class is covered).
CARRIED from revise-at3 v1-v3: INFO-1 (a re-run after success with open executions FAILs though nothing changed); L2 (the open count is taken in a probe transaction before the CAS); L4 (the HubSpot account and subject are not compared); the order --check, then --dry-run, then the full run. NEW: the run report must state the production state of migration 20261024170000 and the release's version and commit, including the #250 merge.
NOT YET: #250 is unmerged, so no release carries it; there is no paste line file yet (it needs its own check).

2026-10-24T20:57:09Z DELTA v3 (records 0108dfe6, host_revise_kit_v3.sh sha256 8b3e10f0), read by me as a diff against v1 6a0bd4a3:
- P1 CLOSED: the whole allowlist block, OPSADD and the restart are gone; broker.env is only read (as before, for the CLI's --env-file).
- P2 CLOSED: after the apply, step VERIFY re-runs the dry run and requires "Already revised." and "kernel binding: bound" before REMOTE-DONE. Every failure there says "THE REVISION WAS APPLIED … do not run apply again; tell the Architect AT ONCE" (exit 1).
- P3 CLOSED: (a) the ruling sha256 01fc01a6… is compared; (b) #250 is named; (c) the first dry run must print the exact "Dry run: every check passed; nothing was written." (exit 0 alone STOPS) or "Already revised.", which with a bound binding is a safe no-op; (d) "NO UNDO" is printed; (e) harness 46/46 (stubbed; not run by me).
- 0 '||'; ASCII; sh -n OK.
P3 (non-blocking): the post-apply check requires "bound" even if the connection was never bound before; that is fail-closed (a false alarm, not a false OK), and acceptable since the Kit connection has executed before.
STATE: the SCRIPT is ADEQUATE. Still before the page:
- (1) the release that carries #250 (merged 20:24:31Z as cde881b6) is live, and the script is pinned to it;
- (2) the hash-only iMac line (0 '||', 0 double spaces, ASCII), which I check by delta;
- (3) the run report states migration 20261024170000 = applied (0.1.74) and that the operator's WEB grant for read_page is a separate step.

2026-10-24T21:41:36Z LINE host_revise_kit_v3_line.txt (sha256 5a1d9a2a, staged in ~/zeo-sitting, read by me): one line, 0 '||', 0 double spaces, ASCII, no ! or #. It finds K1 by fingerprint SHA256:K8mxaQzd…; scp -F /dev/null with ForwardAgent=no, ClearAllForwardings=yes and BatchMode=yes from the Mac mini; a hash-only compare (cut -c1-64) against 8b3e10f0 (the staged script equals it); sh s.sh; RESULT on every failure; the temp dir is removed. Release 0.1.75+cde881b6 is live per ops; the script reads the DEPLOYED manifest and stops if the host lacks #250. ADEQUATE: the line 5a1d9a2a with script 8b3e10f0. Separate from the actuator swap; do not sit both at once. Note: ~/zeo-sitting also holds host_revise_kit_v4.sh and a v4 line, which are NOT reviewed and NOT covered by this clearance.

2026-10-24T21:51:00Z DELTA v4, read by me. host_revise_kit_v4.sh 9e8c0708 (equal to records cc651fbb and the staged copy) differs from the ADEQUATE v3 8b3e10f0 only in the header and three lines (:48-50): the remote part reads commit from /srv/zeoconnect/current/release.json and STOPS with nothing changed unless it is exactly cde881b61c211dfad60a58680b3051c655a0d662 (0.1.75); sh -n OK. The line host_revise_kit_v4_line.txt e6e041fb equals the v3 line modulo the file name and the pinned hash 9e8c0708: one line, 0 '||', 0 double spaces, ASCII, no ! or #. ADEQUATE: line e6e041fb with script 9e8c0708. It SUPERSEDES v3 (5a1d9a2a) for the page.

2026-10-24T22:35:19Z ERRATUM to my v3 note ("requiring bound after the apply is fail-closed even for a never-bound connection; fine here, since the Kit connection has executed before"): WRONG. The profrodai Kit connection had NEVER been used (no kernel row; the dry run printed "kernel binding: not bound yet"), and I did not check. The v4 run at ~22:08Z APPLIED the revision, verified "Already revised.", then STOPPED on that wrong expectation. Fail-closed, no harm, but an avoidable operator round.
DELTA v5 (records 1e6097c2; host_revise_kit_v5.sh 3383c65f, equal to the staged copy; line 483aa7af equals the v4 line modulo the name and the pinned hash; sh -n OK; 0 '||', 0 double spaces), read by me: only the binding checks changed.
- "Already revised." on the first dry run is a read-only OK that states bound or not-yet.
- After an apply, "bound" is required only if bound BEFORE; otherwise the verify must still say "not bound yet", and any other change STOPs.
- The OK text no longer claims bound.
The "kernel binding: bound" pattern does not match "not bound yet". ADEQUATE: line 483aa7af with script 3383c65f. The operator's next act is one read-only re-run.
