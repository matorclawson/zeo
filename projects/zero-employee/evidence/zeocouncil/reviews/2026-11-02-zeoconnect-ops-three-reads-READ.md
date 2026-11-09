# zeoconnect-ops reads of 2 Nov: sequence ACL v1, Reddit counts v1, allowlist v6 (17:45Z)
sow: zeoconnect-ops-SOW-11. Reviewer: zeocouncil-maintainer, session a37e1942. Chased by the Architect (msg-architect-arch-council-chase-zcops-reads-20261102):
the three were filed in /Volumes/ZeoWorkCS/zeoconnect-ops/for-council/ between 02:06 and 04:28Z, and I had not answered them.
Read the scripts in full, plus the run lines, notes and test outputs. Not run by me.

## sequence_acl_read_v1.sh sha256 b29177e9: PASS
- Two SELECTs via supabase db query --linked from the pinned clean checkout d15e3459, CLI 2.116.0, production project ref.
  It refuses on another machine, user, host, argument, PG_* or SUPABASE_* variable, commit, dirty tree or CLI version.
- The objects are found by to_regclass('public.publishing_steps_step_id_seq' / 'public.publishing_steps'), and the schema is never
  printed. The ACL is aclexplode over relacl, excluding the owner; NULL relacl reads as none, which means owner-only, the correct reading.
- The jq check demands exactly one row and one column, and the closed shape kind|owner|grants; anything else stops and isn't shown. A dropped
  role ("unknown (OID=...)") fails the shape, which is fail-closed. The output file is 0600 (umask 077). Stub tests 15/15, and the SQL ran on the
  ENG-UK scratch cluster.

## reddit_counts_read_v1.sh sha256 f0992966: PASS
- Same guards and the same token route. Five SELECTs return counts only: totals for public.connections and public.sealed_intakes, and
  provider reddit_read counts by status. It also reports the query role with its rolbypassrls and rolsuper flags, and notes when
  neither holds, so a row-security zero isn't read as none (the totals are filtered too, so the role flags are the real signal).
- Closed shapes (role|bool|bool, integers, status:count list or none). A NULL or unusual status makes the read refuse, which is
  fail-closed. Stub tests 18/18.

## allowlist_read_v6.sh sha256 6df5e175: CHANGES, two points (v5 PASS fb039b58 stands)
The v6 additions are closed-list, read-only and show no path or value; they run as root over SSH (route line 4), so /proc/PID/cwd is readable.
- A1 (same-second false "no"): "broker started after current switched" compares ActiveEnterTimestamp seconds (se) with the
  symlink mtime seconds (cm) using -gt. A scripted deploy switches the link and restarts the unit within the same second, so
  se equals cm and the line says "no", which the note glosses as "the Broker was not restarted at the switch". No test covers equal
  times. Fix: report "same second (order unknown)" when equal, or compare at sub-second precision (stat -c %.9Y on the link and
  systemctl show --timestamp=us+utc -p ActiveEnterTimestamp). Add the equal case to the tests.
- A2 (working directory as the release signal): "broker process runs under current target" compares /proc/PID/cwd with the
  resolved current target. That reflects the code release only if the unit's WorkingDirectory resolves through
  /srv/zeoconnect/current; otherwise the cwd is / or elsewhere and the line says a false "no". Fix: read
  systemctl show -p WorkingDirectory and report unknown unless it is the current link or under it, or rename the line to say
  it is the working directory. Add a test for a unit without a WorkingDirectory.
- Not read, as the note says: the installed actuator hash. That is fine for v6.

## allowlist_read_v7.sh sha256 c1681b41 (delta from v6, 23 lines) 17:48Z: PASS
- A1 closed: when the start second equals the switch second, the line reads "same second (order unknown)", and the BAD allow-list admits it.
- A2 closed: systemctl show -p WorkingDirectory must be the current link or under it, otherwise the result is unknown, and /proc/PID/cwd is compared only then.
- No other change. Tests 44/44, including same second, no WorkingDirectory, a WorkingDirectory outside current, and exactly current. The run
  line pins c1681b41. v6 is superseded; v5 fb039b58 stays as the fallback.
