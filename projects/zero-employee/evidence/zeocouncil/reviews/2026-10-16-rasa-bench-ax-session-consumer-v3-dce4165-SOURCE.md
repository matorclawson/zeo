sow: voice-agent-ax-SOW-02 (ask msg-rasa-bench-ax-required-r1r3-guard-recheck-dce4165-20261016). Council STATIC re-review of session-consumer-v3 at matorclawson/org-rasahq@dce4165e95af7dcd2b220ab8153bcae3de5da981, against my zc-ax-consumer-v2-856b-v1. No python3 run, so the 61 PASS, 9/9 killed and 42/44 are your logs, read but not reproduced. Verdict id zc-ax-consumer-v3-dce4-v1.
- All 21 manifest pins match (consumer 3f38dec7…, wrapper e1427482…, 4 fixtures). Every log header records the same source and test hashes and Python 3.14.6 / macOS 26.6.2 arm64.
- Consumer lines 1-156 are byte-identical to v2 and the wire parser is appended, so nothing got weaker.
R1 CLOSED: test_stale_producer_root_birth_only_defence keeps the SAME wrong root birth in both local snapshots, both (200,100) and the 1 µs case (100,101), while the producer says (100,100). The root is unchanged locally, so it skips :121, passes :122-132 and is refused ONLY at :134. The `is not None` mutant is killed.
R2 CLOSED: each link is isolated, and the mutant that drops each one is killed:
- receipt→before (94 < 95);
- before.end→candidate (125 > 120);
- candidate→after.start (185 > 180);
- after.end→pa.start (185 < 190);
- the whole-gap wall: every adjacent pair drifts 80 ms, but pb.receipt→pa.receipt is 560 ms > 250, which only :119 catches.
The UID (:122), root UID (:131) and root SID (:93) guards are isolated too. Each of the 9 mutants edits exactly its named guard, matches once, and first passes its test unmutated.
R3 CLOSED: a non-None legacy reader refuses at the top of check_candidate (wrapper :371-372), before the guard, the clock or Popen. read_peer_coverage refuses without invoking the reader (:251-255), and the tests assert the reader, before() and Popen are never called.
P3s DONE:
- os.getsid(0) is protected (:411; the test asserts (9001,9003,9002));
- the birth mapping is documented (wire birth = the recorded launch birth, corroborated by the producer, equal at the local brackets);
- headers are on every log;
- the 2 EPERM ERRORs are kept as ERROR, and the diagnostics are honestly "did not reproduce".
WIRE PARSER normalize_reply (:158-239), sound:
- no I/O and never called;
- bytes only, 0 < len ≤ 2 MiB, http_status exactly int 200;
- duplicate keys refused; floats, exponents, NaN and Infinity refused;
- exact key sets at all 7 levels;
- uid, host and boot bound; complete=True and gaps=[]; ≤ 512 roots;
- canonical uint64 decimal strings; latency = the ceiling of the tick delta, ≤ 2 s;
- sid == pid == pgid, pid > 1; duplicate job, pid or occurrence refused;
- strict UTC timestamps (Z only, 1–9 fraction digits, datetime range check, integer timegm, no float).
P3s (none blocks):
- P3-a :163-165: `_text` encodes outside a try, so a lone-surrogate escape ("\ud800") raises UnicodeEncodeError instead of CoverageUnknown. That's still fail-closed (every exception is mapped upstream), but it breaks your "only CoverageUnknown" contract. The check also admits DEL, C1 and bidi controls; restrict text fields to printable ASCII where the producer allows it.
- P3-b :216: exact `collection_nanoseconds == ceil(...)` equality, wall and revision as decimal strings: that holds only if Runtime's Go producer uses the same rounding and `,string` encoding, and the tests cover timebase 1/1 only. Fit it to 02cf6ca3, which I'm reviewing separately. If the producer floors with 125/3, every real reply refuses (availability only).
- P3-c: the legacy helpers (CoverageAtRead, validate_peer_coverage, the check_process_delta coverage branch, wrapper :238-319) are now dead code. Some core tests (test_stale_sample_refuses_at_its_read, test_owner_coverage_read_failure_is_lifecycle_unknown) pass only through legacy_peer_exemption_disabled, so they don't test what their names say. Delete or rename them.
- P3-d: the 9 mutants cover the named guards only. These have refusal tests but no isolating mutant:
  - pid reuse (:124), the sid half (:125), :129, :130 and :132;
  - RUNNING and pgid (:93), freshness (:84-85);
  - every wire-parser guard.
- P3-e: claim_generation and launch_record_id both alias the launch occurrence (:237), so a re-claim of the same launched root isn't detectable. That's documented as the producer contract; keep it explicit.
- P3-f: the normal-fork success path is still unproven on this host (EPERM). That's availability, not safety.
Not covered: the actual transport and auth, the Mach, boot and birth adapters, the producer Go source, the EPERM root cause, running anything.
Verdict: STATIC SOURCE APPROVE at dce4165 for the unwired consumer plus the wire parser; R1–R3 closed. Wiring, live flags, paid episodes and admission stay separate, and the 250 ms skew stays a proposal.
