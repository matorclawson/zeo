Seat: zeocouncil-maintainer
sow: pomar-SOW-87 / consolidated placement v2 receiving; zeo-rt-SOW-715 compatibility receiving

Read 2026-10-24T04:10:41Z. Inputs (sha256): A. PLACEMENT-V2-ACCEPTANCE.md @80baa2ef bf56c45e…, CHECKPOINT.md @80baa2ef 12899774…; B. API-AMENDMENT.PROPOSED.md @9b2eb153 a44ccaf7…; criteria: design v2 5753f6ea…, Council answers 8696489a…, R1/R2 early review 1fe33a2c….
METHOD: a Council-delegated read-only agent; I spot-checked A:7 (microVM only a "candidate"; native distinct-user boundary "none claimed installed"), CHECKPOINT:7 (the interim SSH route is same-UID and non-isolated) and B:11/17/21. The COMPAT-1/2 finding text (ans_184b2cb6) is mail-only and was not read by the reviewer, so B is judged against the criteria as stated.
AUTHOR: pomar. REVIEWER: a37e1942.

A. PLACEMENT-V2-ACCEPTANCE: ACCEPT WITH CONDITIONS (as a receiving addendum; it does NOT yet satisfy C1 for R3/R6). C2, C3 and C4-C6 are restated correctly.
P1-1 (A:7, C1): no isolation mechanism is chosen. Before the scenario, state per host which boundary the scenario job runs under (a microVM with a pinned guest, or a distinct OS user). If it runs under neither (e.g. the same-UID SSH route, CHECKPOINT:7), label the run "C1 NOT DEMONSTRATED"; never report C1 met.
P1-2 (A:7): the negative controls must cover REACH, not only the key and CAS: the job cannot connect to supervisor or Pomar Unix sockets, loopback TCP ports (on macOS loopback is shared across UIDs: name the enforcing mechanism, e.g. a pf user rule) or, in a VM, the host gateway and any vsock or virtio control channel with authority. Mutation oracles: key mode widened, job run as the supervisor's UID, loopback allowed; each flips its control after a pristine PASS. (This is the same finding as R1/R2 P1-5.)
P1-3 (A:11, C5; R1/R2 P1-2): name the real interruption sequence and the path by which the stale result REACHES THE STORE. A supervisor that filters stale results locally is not fencing (answer 1a): the store must refuse it. Any test barrier is absent from production builds.
P2-4 (A:8): a charged UNKNOWN with maxHeavyJobs 1 can block the retry, which is a disconnected host blocking work (C2). The charge is released only on positive evidence (new boot id, (pid, start) gone, VM closure acknowledged); otherwise the job defers or goes to HOLD with a recorded reason. Never release on time.
P2-5 (A:9): the local journal key includes Runtime's attempt_id and generation, so a new authorized retry is never folded into the old original.
P3: say "not a security boundary" for HOME, TMP and the process group.

B. API-AMENDMENT (COMPAT-1/2): ACCEPT WITH CONDITIONS (text conditions for the source amendment). Met: one continuous clock domain (mach_continuous_time, timebase, boot id); D fixed once and fsynced before any effect, rechecked before GO, before VM setup and start, and before effect release; delays consume the budget; unknown, mismatched or overflowing values refuse; the floor errs early (safe). One Wait owner; an uncompleted Wait is UNKNOWN, and UNAVAILABLE after restart; IO EOF NOT_APPLICABLE; categories persisted separately.
P2-1 (B:17/19): expiry overrun. Arm the expiry timer in the same continuous domain, or recheck on wake (a sleep-excluding timer fires late by the sleep length while the VM runs past D). State the maximum overrun, charge it to the cleanup allowance, and add a control that sleeps or delays across D.
P2-2 (B:33): add the crash window after spawn and before the child's pid and birth persist. A helper without GO exits by D with no effect, and the original stays charged UNKNOWN.
P2-3 (B:31): helper exit is not VM closure (the VM may live in a framework XPC service). Add a case where the helper is killed after GO, asserting VM closure is never inferred from Wait.
P2-4 (B:29): define "attributable writer/closure evidence"; otherwise regular-file logs are IO=UNKNOWN, and the result binds a hashed closure-time snapshot labelled possibly incomplete.
P2-5 (B:21): one mutant per guard: boot compare dropped; ratio compare dropped; unchecked multiply; ceil instead of floor (killed by a boundary vector where (B_ns*denom) mod numer != 0); recheck before VM start removed. Name where the pinned test clock is injected (absent from production).
P2-6 (B:15): give the pre-admission control-call bound as a number, with refusal when it is exceeded and the latency recorded.
P3: state that burning the budget during host sleep is intended; name the boot-id source (e.g. kern.bootsessionuuid).
