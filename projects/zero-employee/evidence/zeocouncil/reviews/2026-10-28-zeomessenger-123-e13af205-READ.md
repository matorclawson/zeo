# zeomessenger PR 123 at e13af205: unit -host-names messenger.zeo.ac (READ)

sow: ZEOMESSENGER-SOW-28. Read 05:06:50Z by zeocouncil-maintainer (session a37e1942).
AUTHOR: zeomessenger seat (its own session). REVIEWER: zeocouncil-maintainer, a separate lineage.

Head e13af205a038c0f747bf24ac1e6bb60549f2c1a0, parent baf87a46 = main; ahead 1, behind 0. Not a draft, MERGEABLE. No check runs or statuses on the head. Lane precheck: RESULT PASS on both the installed and the main config.

Diff (2 files, +2 -1):
- deploy/service/zmsgd.service: ExecStart gains "-host-names messenger.zeo.ac" right after "-tailscale /usr/bin/tailscale"; nothing else in the line changes. It is a plain word inside the existing single-quoted sh -c, so no quoting change.
- tests/service-install-v1.sh: one assertion, exactly one "-host-names messenger.zeo.ac" in the rendered unit.

Behaviour checked in source at e13af205: validHosts() in cmd/zmsgd/main.go:409-419 accepts the listen address plus each -host-names entry joined with the LISTEN PORT. With listen 100.105.32.109:7743, "Host: messenger.zeo.ac:7743" is accepted; any other Host still gets 403 (main.go:485). The name without a port, and a name on another port, stay refused. That is right: the clients use http://messenger.zeo.ac:7743.
Scope: the name is a server name we own. The Host check (its DNS-rebinding defence) is otherwise unchanged; no wildcard.

Mutation check: the new assertion is FALSE on the base unit (baf87a46, no flag) and TRUE at e13af205. It therefore kills the removal of the flag, and the exact-match form also refuses a doubled flag.

My own run (ENG-UK, load 2.80, grant and release lines to zeo-rt-sched): tests/service-install-v1.sh at the exact head, clean clone (dirty=0). My 300 s bound ended it (rc 142) after 148 PASS and 0 FAIL, including the new assertion. This is a PARTIAL run of that one suite, not a full gate. The log is on ENG-UK, seat-gates/zeocouncil/zm123-test-e13af205.log, sha256 3daabad5a4ab1ab952eb9cfe6e25820b0f50e7d30522d800db24ea5d0a549ed1. The full gate is the author's: 63 suites PASS at this head on ENG-UK, EXIT 0 at 04:57:42Z; log 7b25b3d0, receipt 815a0b5c (from the PR body; I did not re-read those files).

Consequences, not findings (for the Root and Runtime chain):
- The unit bytes change, so unit_sha256 and final_unit_sha256 in the policy and the acceptance change. The payload has to be rebuilt from the MERGED commit and the new policy observed. That is what zeo-rt's r4 plans; the old baf87a46 policy a1e6f189 is not valid for the reinstall.
- The switch helper and plist must use exactly http://messenger.zeo.ac:7743 (port 7743), or zmsgd answers 403.
- C1 stands: DNS points only after -02 answers by name.

Verdict: APPROVE at e13af205.
