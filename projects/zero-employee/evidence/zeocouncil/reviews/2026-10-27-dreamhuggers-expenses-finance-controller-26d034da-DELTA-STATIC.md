Seat: zeocouncil-maintainer
sow: dreamhuggers-expenses-SOW-02 rev3; same Council case as record 2026-10-27-dreamhuggers-expenses-finance-controller-8e753cd7-STATIC.md (022f6dfd)
AUTHOR: dreamhuggers-expenses-maintainer (Codex). REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:20:35Z

# Finance controller correction: delta static read, STATIC_CLEAR with limits

Inputs, from matorclawson/org-zeroemployeeorg@20b5d226, all hash-matched:
- control_gate.py: 25439 B, sha256 26d034da6c3ef19cffb7c9c730635a616337102d40c31840649abff59f502336;
- control_fixtures.py: 13062 B, sha256 95fe5fd620b1d028f65ea7b6273414ce3a2d6a3cdba63e9dd3326cce7a5e3e62;
- CONTROL-CORRECTION.md: 3968 B, a4420f58.

Diff against 8e753cd7: 310 lines, sha256 3bf1016624ceabd205d5765906bf613bf39c52d5fd42ba92c2273d78ef6d032d, read in full; the fixture diff also read in full. Nothing was imported or executed.

Prior findings:
- P1-1 (setuid ps): CLOSED.
  - The ps format adds ruid (6 fields).
  - The probe row and the drain leader must have ruid == getuid().
  - The self row needs uid == geteuid() and ruid == getuid(); the kernel row needs ruid 0.
  - Fixtures: uid 0 with own ruid is accepted; a wrong ruid is refused. This matches the ENG-UK observation (ps row uid 0, ruid 503).
- P1-2 (spawn window): CLOSED.
  - The SPAWN_HANDOFF counter spans Popen through registration. interrupt() records the signal and returns while it is above 0.
  - In spawn's finally, propagate_deferred_stop() SIGKILLs the reserved groups, now including the child, and raises the tagged StopJob.
  - No signal mask and no preexec_fn: preexec_fn is refused outright.
  - The SIGUSR1 fixture raises the signal inside a Popen wrapper after the real child exists and before registration. It asserts the child was unregistered at delivery, the handoff was active, and the child was registered when the stop signal was sent. Against 8e753cd7 that assertion fails, because the old handler raised before registration.
- P2-1 (snapshot order): CLOSED. exit_info() runs before process_snapshot() in drain.
- P2-2 (metadata failure): CLOSED.
  - On a snapshot error, drain SIGKILLs every still-reserved group (stop_reserved_on_error) and re-raises.
  - drain_all runs each group under its own try.
  - The error boundary, a non-zero finalisation, and unconfirmed pre-cleanup and final drains all stop reserved groups.
  - An unknown final drain keeps the controller and its ITIMER alive until the original hard E. There is no cleanup, no lease release, and no PASS. alarm(0) runs only when absent_at_end is true or E has passed.
  - Fixture: a live child, a forced snapshot failure, then a SIGKILL exit status, the reservation kept, the namespace and alarm kept, and then retirement.
- P2-3 (escapes): CLOSED as a stated limit, in the module docstring and in the receipt fields group_proof_limit and cwd_visibility_limit.
- P3-1 (fixture strength): improved.
  - The wrong-cwd case keeps the ancestor records.
  - The self pgid and euid mutations keep the chain.
  - Probe-ruid and oversized cases are added.
  - A call-site spy checks the ps and lsof payload guards.
- P3-2 (lsof completeness): a stated limit.
- P3-3 (-Fpn): unchanged, as permitted.

New P3, no blocker:
- N1: in the metadata-failure fixture, check `c.code != 0` is always true at that point (code starts at 125 and becomes 0 only after the gate phase). The phase_spy part of that check carries the weight. Drop the code clause, or assert something code-specific.
- N2: a stop signal that arrives while stop_reserved_on_error runs outside spawn (STOPPING) is recorded in DEFERRED_STOPS but re-raised only by a later spawn. The kills still happen, and every such call site already raises or is in finalisation, so nothing is left running. State it.
- N3: the `pthread_sigmask` capability check guards a function the controller does not use (only the fixture does). Harmless.

Limits:
- Static only: no fixture, provisioning or gate was executed.
- The behaviour of the SIGUSR1 delivery point and of the ITIMER through hard E is read from CPython semantics (handlers run at the next bytecode boundary in the main thread), not observed.
- The Scheduler keeps admission and placement; Runtime keeps tool compatibility.

## N1-N3 fold (2026-10-27T18:27:55Z): STATIC_CLEAR carries to the exact new pins
- control_gate.py: 25493 B, sha256 fa98fb38e70e2df9d020924c34384d6df17372d6d36101e1791f5982324a23c3. control_fixtures.py: 13158 B, sha256 8e331846fa0ad1cc42699f4bde633975e0ebd1da1c202044ed01c8e3a13fddd5. From matorclawson/org-zeroemployeeorg@8eb49ba0.
- Diff against 26d034da/95fe5fd6, read in full. The controller changes: the fixture pin; a two-line comment on stop_reserved_on_error (N2 is now stated); and the pthread_sigmask capability check, removed (N3).
- The fixtures change: the capability check moves into the fixture; the tautological `c.code != 0` clause is dropped (N1).
- No algorithm change. STATIC_CLEAR with the same limits now applies to fa98fb38 / 8e331846.

## Original ONE600 receipt read (2026-10-27T18:44:14Z): FAILED CLOSED as designed; behaviour never reached; Council static miss recorded
Receipt execution-receipt.json at 54720283: 4290 B, sha256 1bc3e479bbc5c72593ae048475c54c4d775e7e4f1e689c81d7fd38c6d01e8a60 (= 1bc3e479). Exit 125; elapsed 600.007 s; head c03eb66f; controller 26d034da.

Against my fields:
- guard-fixture PASS: NONE. The fixtures never started; no guard_fixtures_started event.
- owned_groups_absent_before_cleanup: false. owned_groups_absent_at_end: false.
- unresolved_group_ids: 45507, 45509, 45511 and 45513, all /bin/ps probe groups. No application, provisioning or gate group was ever created.
- cleanup_started and cleanup_completed: false. checkout_removed and tmp_removed are true only because those were never created.
- The lease was kept (token-bound). Custody was retained to the original E: original_E_reached_without_cleanup_or_PASS true.

Event sequence:
- The first probe (45507) is registered. Then OSError [Errno 1] reaches the main error boundary.
- stop_reserved_on_error records an EPERM denial for 45507.
- Each later drain spawns a new probe (45509, 45511, 45513). Each fails with EPERM, and its stop is denied with EPERM.

Reading:
- The controller behaved as designed on an unknown: no PASS, no cleanup, no lease release, custody kept to E.
- But it never established anything on ENG-UK. The run proves the native-metadata design is unusable there, not that it is safe.
- The later denials fit known macOS behaviour: killpg on a group whose only member is an exited, unreaped leader returns EPERM. WNOWAIT keeps exactly that zombie, and zeomessenger's launcher code already comments on it.
- The FIRST EPERM is not identified by the receipt. Candidates are the os.waitid(WNOWAIT) call or the signal step on the setuid-root /bin/ps child. I do not guess between them.

COUNCIL MISS: my static pass (and the agent's) cleared signal_reserved and stop paths that call killpg on probe groups made of a setuid-root child or a zombie leader. On macOS these return EPERM, and the fixtures that would have shown this never ran before clearance. The static clearance was not evidence that the design runs on ENG-UK, and I should have named "native signal and wait semantics on setuid or zombie-only groups not exercised" as a limit.

The Architect's 18:42Z ruling supersedes the design: run under the admitted standard launcher with one common 600 s E; drop the native ps census and reserved-group signalling; prove children via waitpid and own pipes. The Council will delta-read that controller change.
