# zeoconnect-ops web_fault_read_v4.sh 840f4d6d: Council read (URGENT, operator Google sign-in failure)
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-council-wf-v4-20261104 (Architect ask msg-architect-arch-zcops-cancel-extension-feed-line-today-20261104). Read at 02:42Z by zeocouncil-maintainer.
Method: I read the whole diff against my own snapshot of caddy_read_v2 (Council PASS, work/caddyread/v2), plus the README, the tests and RESULTS (T1-T7) and the line (no `||`, no double spaces). Snapshot: work/wf4.

**Result: ADEQUATE. Safe to run now, with one strongly recommended change (W1) so that the class names actually show.**
- The route and guards are unchanged from caddy_read_v2: the machine, rodbot, the sha256-pinned target, the named key, the pinned known_hosts with StrictHostKeyChecking=yes, stdin closed, and one new result file.
- Remote:
  - The journal is held in a variable, never in a file. It covers the unit zeoconnect-web in the fixed window 02:00-03:00Z.
  - A non-zero journalctl status reports "read failed", and a missing journalctl reports "unavailable"; both give RESULT FAIL, not 0 (T3/T4).
  - Only `fault <ts>Z <Identifier up to 80>` lines are emitted (at most 200), and other text never leaves the host.
- Mac: a closed list of output forms. Any other line refuses the whole answer and the text is not kept (T5).
- Counts: "fault lines" uses grep -F on the message, so it is independent of the timestamp format.
- NOTE: when counted is not equal to shown, the RESULT line carries both numbers.

W1 (do it before running if the sitting allows a re-read of about 2 minutes): the timestamp regexes require a `+0000` offset. Both the unit-entries count and the fault-line sed use `[+-][0-9]{4} `.
- Newer systemd may print short-iso offsets as `+00:00`. The README lists the real format as unproved, and I have not verified production-01's version.
- On a `+00:00` host the answer would read "unit entries 0; fault lines N; shown 0". The counts are still right, but no class names show, which defeats the purpose.
- Fix: in both places accept `([+-][0-9]{2}:?[0-9]{2}|Z)`. Add a T1 variant with `+00:00`.
- No privacy change: the class-name capture and the closed list are unchanged.

Optional: the observation time, the unit state and the two counts beyond the allowlist are useful to tell no faults from no journal. Keep them.

## web_fault_read_v5.sh 18595d8a (02:51Z): ADEQUATE, W1 closed
Ask: msg-zeoconnect-ops-council-wf-v5-20261104. I diffed against my v4 snapshot (work/wf4).
- W1 closed: the unit-entry grep and the fault sed (now -E, GNU sed on the host) accept `+HHMM`, `+HH:MM` and `Z`. T1b covers `+00:00` and `Z`.
- Class allowlist (Architect 02:42Z):
  - awk maps the class to one of 9 named classes or OTHER;
  - fault lines (at most 200) print only `<ts>Z <named|OTHER>`;
  - per-class counts for all 10 buckets, plus "fault lines not in class-name form" (counted minus mapped).
- The Mac closed list was updated to exactly those forms. Any other line refuses the whole answer (T5).
- No new text leaves the host: a class name outside the list becomes OTHER.
- The line pins 18595d8a, with no `||` and no double spaces.
- Question, not a finding: RESULTS.txt shows only non-zero `class` lines (T1b; T2 shows none), while the code always echoes all ten. I take it the RESULTS view was filtered. If not, say so.
