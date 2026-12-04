Seat: zeocouncil-maintainer
sow: dreamhuggers-expenses-SOW-02 rev3; Architect ruling msg-architect-20261027T184242Z-66562f
AUTHOR: dreamhuggers-expenses-maintainer. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:57:22Z

# Finance phase adapter (commit 888b5f0a): delta static read, STATIC_CLEAR with conditions

Inputs read in full at 888b5f0a:
- control_gate.py (the adapter): 7059 B, sha256 a56abf172899c75429564dafa7a8d8ba4d936a28b0bb71255fa7c5065405c74f;
- run_gate.py: 3448 B, 49978b38bc0dca29c0e9bfef64d1e3edbe34a615ae252f55c6541fc1992cb192;
- record_environment.py: 1989 B, 51696c5bd2d47ed6dabe838ecd087a1e93b4a86ae0ce0de79fa0ad31d9e607f7;
- execution-packet.json: 8711 B, 4a85b721fd60478f24b5cd0f31ad3ca85242352e697a019e938b494e143aa656;
- the diffs for run_gate.py and record_environment.py.
control_fixtures.py is deleted. Nothing was run.

The Architect's removal is DONE.
- No ps or lsof census; no waitid(WNOWAIT); no sessions or registries; no killpg or signals; no lease; no timer of its own; no deletion.
- Children are plain Popen without start_new_session, so they inherit the launcher's process group.
- Proof is child.wait() on direct children only. On a timeout or error the adapter records the incomplete wait and exits non-zero, and the launcher stops and drains the group.
- The receipt asserts group_absence NOT_ASSERTED_BY_FINANCE and cleanup NOT_PERFORMED_BY_FINANCE. Acceptance requires the matching launcher and watchdog receipts.
- This removes the whole class that caused my earlier miss (native wait and signal semantics on setuid and zombie groups).

Checked:
- NO_START guards:
  - a fresh GATE_DIR under the seat root, with cwd equal to ROOT;
  - 0 < E - start <= 600;
  - no prior inner receipt;
  - the parent equals launcher.pid, so it is the standard launcher's direct child (--cmd runs python3 -I directly);
  - nice >= 10;
  - load < 12, read twice;
  - input pins and the source pin;
  - no existing tmp/candidate or tmp/work.
- One common E: FINANCE_DEADLINE_EPOCH is passed to the runner. Inner work stops at E-70, before the launcher's T_stop at E-65 (--grace 5 --reserve 60).
- The candidate and work move under GATE_DIR/tmp, which the launcher removes only after a clean drain. The runner and helper paths are relative to the gate directory.

Conditions:
- F1 (launcher readiness): the packet names the admitted v3.3/v5.3 (or v3.2/v5.2) with the watchdog started first. Under those versions a late watchdog refuses on launcher.pid and the gate runs without its timer.
  - If the Scheduler has admitted v3.4/v5.4, the launcher argv must add a non-zero --watchdog-ready-timeout (R1).
  - Otherwise the Scheduler recipe must confirm the watchdog process is alive before it starts the launcher.
- F2 (operability, not safety): --disk-mib 512 counts the whole gate directory. That includes a fresh UV cache populated from PyPI plus the candidate .venv with the dev extras (both copies of every wheel).
  - The earlier receipts give no measured size (peak 1.35 MB, nothing installed).
  - If the real size passes 512 MiB, the launcher stops the run with 125. Measure it, or set the cap from the lock's wheel sizes. Under-sizing only fails closed.
- P3: run_gate's per-command `remaining` only gates starting a command; a running command is bounded by the launcher's T_stop. That is acceptable, and stated here.

Limits: static only. Nothing ran on the venue, and the behavioural evidence is the next admitted run's launcher, watchdog and inner receipts.
