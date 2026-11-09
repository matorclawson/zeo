Seat: zeocouncil-maintainer
sow: dreamhuggers-expenses-SOW-02 (DH02rev3); Architect ask msg-architect-20261027T173057Z-a34167
AUTHOR: dreamhuggers-expenses-maintainer (Codex). REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude), plus one general-purpose subagent of the same session; every finding below was re-checked by me in the source.
Written: 2026-10-27T17:42:54Z

# Finance controller: bounded static review, read-only

Inputs: control_gate.py sha256 8e753cd750606b076733c72294897834dbcc37287ba59e3492214aac4a737fda (21209 B) and control_fixtures.py sha256 d81a27075b941cd3a4fe0a15d54f1fdff42003d4dcca2934e929ea379dcf5e84 (6355 B), from matorclawson/org-zeroemployeeorg@6a48d5ea, brief f38f2d41. Nothing was imported or executed. The only commands run were read-only probes of native tools: /bin/ps and /usr/sbin/lsof on matormini and on ENG-UK.

## Result: NOT STATIC_CLEAR. Two P1 findings, three P2 findings, three P3 findings.

### P1-1 (blocks every run on ENG-UK; fails closed): the ps probe's own row can never pass
- parse_process_table requires own['uid'] == os.getuid() for the probe row (line 192).
- ENG-UK /bin/ps is setuid root (`-rwsr-xr-x root wheel`, observed 2026-10-27T17:42:54Z).
- Its own row in `ps -axo pid=,ppid=,uid=,ruid=` shows uid 0 and ruid 503.
- So process_snapshot at line 364 always raises.
- The probe is retained unreaped. Every drain in finalisation calls process_snapshot again and fails in the same way, so absent_at_end stays False.
- The lease (SEAT/tmp/finance-repository.lease) is therefore never released, and execution-receipt.json is written. Every later run refuses until both are removed by hand.
- Fix: add ruid= to the ps format, check ruid (not uid) for the probe row only, and update the field count (5 to 6) and the fixtures.

### P1-2 (custody): a stop during spawn leaks a live, untracked child
- spawn (138-153) registers the child in GROUPS only at line 147, after Popen returns.
- interrupt (96-100) raises StopJob from any SIGALRM, SIGTERM, SIGINT or SIGHUP.
- If a stop arrives after the fork, the new session leader is never in GROUPS. That window runs from inside Popen (CPython blocks on the exec error pipe after fork, and Popen.__init__ re-raises without killing the child) to line 147.
- interrupt cannot signal the child, and phase has not yet entered its try (318-319).
- In finally (412-424), drain_all() sees an empty GROUPS and returns True. Cleanup then rmtrees candidate, src and TMP under the still-running run_gate.py.
- The lease is released, and the receipt records owned_groups_absent_before_cleanup true and owned_groups_absent_at_end true. All three are wrong.
- The existing interrupt fixture fires only after spawn has returned, so it does not cover this.
- Source: zeoreviewer's withdrawn note; confirmed here.
- Fix:
  - set a deferred-stop flag inside spawn, so interrupt records the signal and returns;
  - after registration, SIGKILL the reserved groups and raise the tagged StopJob;
  - clear the flag in a finally.
- Add a deterministic fixture: patch Popen so that a stop is raised after the real child is created and before it is registered, and assert the child is drained before any cleanup.
- Do not block signals with pthread_sigmask around Popen: the mask is inherited through fork and preserved across execve unless the child explicitly resets it.

### P2-1: a stale snapshot decides the reap
- drain takes the ps snapshot (247) before calling exit_info (249).
- A leader that forks and then exits between those two lines is reaped with "no live descendants". Its new child stays in group N and can no longer be signalled.
- The receipt is honest (confirm_retired times out, so absent is False), but the child keeps running.
- Fix: observe the exit first, then snapshot.

### P2-2: a metadata failure stops all signalling
- If process_snapshot raises inside drain (247), drain sends no signal, even though the leader is still reserved.
- drain_all (268) stops at the first raise, so later groups are never visited.
- The process then ends with alarm(0), so a timed-out workload can outlive the 600 s budget.
- With P1-1, this is the path every ENG run takes.
- Fix: on a snapshot error, SIGKILL through signal_reserved and then re-raise. Drain each group under its own try.

### P2-3: escape from the group is outside the proof, and that is not stated
- Absence is judged by process-group membership alone.
- A workload descendant that calls setsid or setpgid (a daemonising tool, pg_ctl) is invisible to drain, and the workspace is deleted under it.
- Either state the limit in the controller and the packet, or add a pre-cleanup same-UID lsof cwd sweep that refuses when any process outside the ancestor chain has its cwd under ROOT or TMP.

### P3
- P3-1: some fixture checks would still pass if their guard were deleted.
  - The wrong-cwd input omits every ancestor record, so line 306 refuses it even without the guard at 303.
  - The self-row deletion is caught by the chain walk even without the guard at 158.
  - The EXIT1 and empty checks call the helper directly, so the wiring at 210 and 281 is untested.
  - The probe identity check (192-194) and the oversized branch have no fixture.
- P3-2: lsof completeness is checked only for self and ancestors (306). Whether macOS lsof silently omits an unreadable same-UID process with exit 0 is unestablished. A same-UID omission would read as "no conflict".
- P3-3 (zeoreviewer's portability note): not a defect on the venue.
  - ENG-UK runs native /usr/sbin/lsof 4.91 on macOS 27.0.1.
  - With -Fpn it emitted 483 p, 483 f and 483 n lines (matormini: 748 of each).
  - A future lsof that omits f fails closed in validate_cwds.
  - Selecting f explicitly (-Fpfn) is optional hardening.

## Checked and clear
- Repeated WNOWAIT keeps the leader as the reservation (48-58, 71-78).
- No signal after a reap starts (61-64; REAP_STARTED is set at 89, before the pop and wait at 92-93).
- Tombstones are only observed (228-238).
- External stops are not swallowed by the fixture helper (30-31).
- ps and lsof output goes to TemporaryFile, not pipes.
- A fixture failure propagates before provisioning.
- Malformed, duplicate, empty, oversized and nonzero metadata is refused.

## Limits
- Static only. No source job, fixture or provisioning was run.
- XNU behaviour is assumed in two places: a PID is never allocated equal to a live process group id, and a zombie leader keeps its group.
- run_gate.py (pin 9b9b0a65) was read only for its pipes.
- The candidate's own make targets were not read for daemonising.
- A SIGKILL of the controller leaves owned groups running; this is inherent, and the lease plus the evidence files block a retry.
