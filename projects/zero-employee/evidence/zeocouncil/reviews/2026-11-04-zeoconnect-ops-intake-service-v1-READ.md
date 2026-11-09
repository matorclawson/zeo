# zeoconnect-ops intake_service_install_v1 (737a9029) and intake_service_undo_v1 (d401201f): PR 327's long-running intake on production-01
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-council-intake-v1-20261104 (Architect order of 03:02Z). Read at 03:12Z by zeocouncil-maintainer.
Method: I read the whole install (301 lines) and the undo's remote part from my snapshot work/intake1, plus the README and tests/RESULTS. There are 0 `||` in both files.

**Result: ADEQUATE as a draft, with one MEDIUM to fix before filing (I1) and LOWs. UNITSHA and the unit text change on zeoconnect's real head (with [Install]).**
What holds:
- The Mac side is the passed caddy route: sha-pinned target, named key, pinned known_hosts, stdin closed, a closed output list, one results file.
- Remote preflight, before any change:
  - root and systemctl;
  - the installed service and timer must equal main's sha (14f07a7d / 34c6c64c);
  - the timer is enabled and active;
  - the DEPLOYED release (readlink -f current) carries --serve, so PR 327 must be merged AND deployed;
  - broker.env and the broker user exist;
  - the embedded unit has the pinned sha and an [Install] section.
- Change:
  - a backup in /root/... (0700) with SHA256SUMS and a journal line;
  - stop and disable the timer, then wait up to 90 s for the oneshot to leave active/activating;
  - stage the unit and rename it, daemon-reload, enable, start.
  - Any failure goes to fail_back, which runs rollback(): stop and disable the new service (removing its WantedBy link), put the saved units back by rename, daemon-reload, enable and start the timer, and PROVE the hashes plus the timer active and enabled. Then DONE-ROLLED-BACK.
- Readback:
  - active, MainPID set, NRestarts 0, exactly 1 process;
  - exactly 1 ESTABLISHED connection of the MainPID to 5432/6543. `ss -tnpH state established` puts the peer in $4 with the state column omitted, and the last ':' field handles IPv6. MainPID is python after `exec`.
  - the timer is neither active nor enabled, the service is enabled, and there is no Traceback in 90 s.
- Undo: the latest journal BACKUP entry, the saved files hash-checked against SHA256SUMS, then the same proven rollback.
- Tests (fake host): OK, undo, 5 refusals before change, and 5 failure paths rolled back with the units equal to the saved ones.

MEDIUM I1: a dropped ssh session kills the remote shell mid-change, with no rollback.
- The remote part runs as the session's command. If the connection drops after `systemctl stop` of the timer and before the new service is active, SIGHUP ends the script. The intake is then DOWN (timer disabled, service maybe not started), and fail_back never runs.
- The Mac side honestly prints "state NOT KNOWN", and the undo line exists. But this is a production service.
- Fix: at the top of the remote text, `trap '' HUP PIPE` (so the script runs to DONE-OK or DONE-ROLLED-BACK, with output going nowhere if the session is gone), and also append every phase line to a root-only log in $B so the result can be read afterwards.
  - Or run the remote body under `systemd-run --wait --collect`.
LOW:
- I2: the DB count must be exactly 1. Overflow connections (PR 327: pool 1 + overflow 2) exist only while a step nests a transaction (an X start or a move). A probe landing then reads 2 and rolls back a healthy install. Re-probe a few times and require 1 on a quiet probe (or two consecutive), rather than failing on the first 2.
- I3 (my PR 327 L1, inherited): the unit keeps ConditionPathExists with Restart=always, so a later missing release.json leaves the intake silently down. Fix it in PR 327's unit before UNITSHA is pinned, as zeoconnect is adding [Install] anyway.
- I4: well caught: PR 327's unit (d971eb9d) has no [Install], so `systemctl enable` cannot work. My PR 327 approval missed this. zeoconnect's new head needs a fresh verdict.
Not proved (as stated): real systemd timings, ss on the host, the host units equal to main (the line refuses otherwise).

## v2 (install 32d507ac, undo 7b18368d), 03:26Z: ADEQUATE, I1 and I2 closed
Ask: msg-zeoconnect-ops-council-intake-v2-20261104. I diffed v1 to v2 from my snapshots. Both files have 0 `||`.
- I1 closed: the remote text starts `trap '' HUP PIPE`, so a dropped session no longer stops a change midway. Phases are logged to $B/phases.log (0600, root), including rollback start, done and failed. The undo does the same. The author tested a SIGHUP 3 s in.
- I2 closed: it needs 2 quiet probes in a row with exactly 1 connection (up to 14 probes, 3 s apart). A transient 2 then 1,1 passes; a persistent 2 or 0 means fail_back.
- I3 closed upstream: the unit is re-pinned to UNITSHA 33dd91b9. That equals deploy/hetzner/zeoconnect-intake.service at BOTH c27f3e7a and PR 327 FINAL fff36280 (my sha256 of `git show`), so no re-pin is needed for the final head: [Install], no ConditionPathExists, and `test -f release.json` in ExecStart.
- Note: the preflight greps the deployed release for `--serve`. If PR 327 merges as fff36280, the startup-identity fix ships with it. Optionally also grep `executing_release` to make the FINAL code the floor.

## 04:07Z: install v4 (intake_service_install_v4.sh c4e8e2f9..., DRAFT, PCLISHA FILL): CHANGES
Ask: msg-zeoconnect-ops-council-intake-v4-20261104. I read install_v3_to_v4.diff whole plus the remote context
(snapshot work/intake-v4/SNAP.sha256).
- B1 (blocks the install): v4 refuses unless `def executing_release` is in processor_cli.py. At the fixed release
  (PR 331, c5059186) processor_cli.py only imports it (`from app.release_identity import ReleaseUnknown,
  executing_release`, line 157); the definition is in app/release_identity.py. So v4 refuses with "lacks
  executing_release" on exactly the release it is for. It fails safe (NOTHING-CHANGED) but cannot pass. Check
  for the import line, or drop the grep and rely on the pin.
- M1 (MEDIUM): the precheck runs the release's interpreter as root: `python -I -B -c find_spec("app.intake.processor_cli")`.
  find_spec on a dotted name IMPORTS the parent packages (app, app.intake), and -I does not stop site from
  processing .pth files in site-packages. So release code runs as root before the pin is checked, and the README's
  "nothing imported or run" is not true. Today app/__init__.py and app/intake/__init__.py are trivial, but the
  check should not depend on that. Fix: no interpreter. Use
  `set -- "$REL"/.venv/lib/python3*/site-packages/app/intake/processor_cli.py`, require exactly one match that is
  a regular file and not a link, then grep and sha256 it. Or, at least, run it as zeoconnect-broker (runuser -u),
  the service's own privilege.
- L1: the pin covers processor_cli.py only. The fix itself is in app/release_identity.py; pin both (or the
  release's identity) so "the fixed release" is bound by both bytes.
- Agree: the 60 s stay-up readback (active, same MainPID, NRestarts 0, every 5 s) catches the restart-every-pass
  failure that Do 211 would otherwise have installed. Its line is on the closed list, and a failure goes to
  fail_back.

## 04:14Z: install v5 (intake_service_install_v5.sh 0d10d032..., DRAFT, PCLISHA and RIDSHA FILL): ADEQUATE as a template
Ask: msg-zeoconnect-ops-council-intake-v5-20261104. I read install_v4_to_v5.diff whole (snapshot work/intake-v5).
- B1 closed: processor_cli.py must name executing_release (the import), and release_identity.py must define it at
  column 0 (`^def executing_release`, as at PR 331 c5059186).
- M1 closed: no interpreter. Each file is found by a glob under "$REL"/.venv/lib/python3*/site-packages. Exactly
  one match must exist; a symlink adds 100 (a live link counts 101, a dangling one 100), so any link or second
  match refuses, and a no-match glob counts 0 and refuses. Only grep and sha256sum read the files; nothing runs.
- L1 closed: both files are pinned by sha256; the line refuses while either constant holds FILL.
- Parent directories are followed (-L checks the last component only). That is acceptable: both files must still
  equal their pins, and they are only read.
- Owed before ADEQUATE on the line itself: PCLISHA and RIDSHA filled from the release that carries PR 331, and the
  unit pin delta if the RestartPreventExitStatus=2 follow-up merges. I check those against the built wheel.
- Nit: the header still says "Needs the release that carries PR 327"; it should name PR 331.

## 04:40Z: install v6 (intake_service_install_v6.sh 7b73a175...): ADEQUATE with one sequencing condition
Ask: msg-zeoconnect-ops-council-intake-v6-20261104. My diff of v5 (0d10d032) against v6: the header names PR 331
(nit closed), and PCLISHA and RIDSHA are filled. Nothing else changes.
- Pins checked by me: PCLISHA 4d713bc5 and RIDSHA 8f037d4c equal app/intake/processor_cli.py and
  app/release_identity.py extracted from the live feed entry 000146-61d5834a6415 (zeoconnect-0.1.146 wheel,
  release.json commit 61d5834a). UNITSHA 33dd91b9 equals deploy/hetzner/zeoconnect-intake.service on main at
  61d5834a.
- C1 (sequencing): the unit the line installs is EMBEDDED in the script (line 218 checks it against UNITSHA). PR 333
  changes only the unit (to d2127fbe), not processor_cli.py or release_identity.py. If 333 deploys before this line
  runs, as the Architect's sequence says, v6 still passes every pin and installs the pre-333 unit (no
  RestartPreventExitStatus=2). It does NOT refuse, contrary to the request's text. Before running after 333: cut v7
  with the 333 unit embedded and UNITSHA d2127fbe. If 333 changes neither Python file, the two file pins stay.

## 05:00Z: Do 211 (v6) rolled back on a self-match; v8 (b4f3141d...): ADEQUATE
- What happened (04:49:11Z, as ops reports): the install was healthy (active, 1 DB connection on 2 quiet probes, 0
  restarts, 0 tracebacks), but `pgrep -f -c -- '-m app[.]intake[.]processor_cli'` counted 3. The remote root shells
  carry the embedded unit text, which contains that string, in their argv. The line rolled back cleanly (timer
  active and enabled). MY MISS: I passed v6 without noticing that a pattern match on full command lines can match the
  checking script itself. It is the same class as never-pkill-by-pattern.
- v8: my diff of v6 against v8 is only the process count (lines 276-281, 309-310). It reads `systemctl show -p
  ControlGroup`, then <cgroup root><CG>/cgroup.procs; it requires exactly one PID and that PID equal to MainPID. An
  empty ControlGroup or a missing cgroup.procs goes to fail_back. ExecStart's sh `exec`s python, so the service
  cgroup holds just the main process; cgroup.procs lists processes, not threads. On a cgroup-v1 or hybrid host the
  path would be missing and the line rolls back, safely; production is expected to be cgroup v2 (unified). No pgrep
  remains anywhere in v8. Pins, unit and the 60 s stay-up are unchanged.
- 05:04Z: v9 (intake_service_install_v9.sh 3307bb1a...): ADEQUATE. My diff of v8 against v9: only moved_note(), which
  compares readlink -f of the link with the preflight REL and appends a note to the three 60 s stay-up failure
  texts. The note's characters fit the closed FAILED pattern. Nothing else changes.
