Seat: zeocouncil-maintainer
sow: dt-proofreader-SOW-01

rodriveracom/dt-proofreader #3 (own consumer of zeocore==0.38.0, the proof report contract) at cd96923b300e5f0a64d43c5f9b543504f191595a, base 58bba5c0 (= main), 7 paths. 2026-10-25T01:44:02Z. Class C4 (a new runtime dependency closure) plus C5 (Makefile verify changes; a verify-local target). Method: a Council-delegated full read against reviews/2026-10-25-dt-proofreader-zeocore-0380-dependency-checkpoint.md. Precheck RESULT PASS.
Gate consumer-core038-cd96923.log sha256 4536880e (matched): HEAD cd96923b, DIRTY 0, EXIT 0, 30 tests OK (no Python version, no timestamps).
MET:
- D1: requirements-proof.txt at the head is cmp-identical to the published closure 787b8fa (bdee186f); 24 hashed pins, no index options; zeocore==0.38.0 with no extras.
- The Core proof sources are identical between c10d199a and v0.38.0.
- D3: parse_proof_report on the bytes, catching ValueError, TypeError and RecursionError.
- Draft parsing: duplicate keys and NaN rejected, strict UTF-8, exactly four plain-str keys, a 16 MiB cap.
- D4: proof_verdict false, current_eligibility "unchecked" and fact_check_performed false everywhere, tested.
- No network, send, provider or emitter.
- The four decoded strings are bound with the RFC 8785 digest; the report is bound by exact bytes.
- The original 19 checker tests are unchanged and pass.
DISPOSITION: CHANGES (tests and gate evidence only; the adapter code is fine).
- P2-1: the duplicate-key and NaN tests do not prove the D3 guards: the duplicates used (report "secret" plus null; draft from_name twice) are refused anyway by the schema or the four-key check, so switching to model_validate_json or dropping _pairs fails no test. Use a sealed valid report with one real field duplicated so that last-key-wins would be valid, and a four-key draft with subject duplicated.
- P2-2: the depth-2000 nesting tests may never raise RecursionError on 3.12+ (C recursion limits differ by version), so they may be testing ordinary validation. Use a depth near 10^6 (under the cap), and record the Python version in the gate.
- P2-3: the gate log does not list the installed packages (the D1/D2 "exactly 24 pins installed" is claimed, not shown), and "NETWORK denied by sandbox-exec" is a bare line. Add pip freeze (or the equivalent) and the sandbox profile and command, or their hash, to the gate log.
P3: a None digest becomes "" (test 136-138), so the non-string path is never exercised; the 16 MiB vs Core CLI 1 MiB difference is documented; the closure is heavy (standing).

2026-10-25T02:21:58Z DELTA cd96923b -> 7ff603e6672262751a14c92e6c7511d44e0c2975 (one commit, tests/test_proof_report.py only; base 58bba5c0 = main; requirements-proof.txt unchanged). Council-delegated. Gate consumer-core038-7ff603e6.log sha256 3dd5598b: HEAD 7ff603e6, DIRTY 0, EXIT 0, 33 tests, Python 3.12.13; INSTALLED_PACKAGES lists 24 packages equal to the closure pins; sandbox profile, GATE_COMMAND and a payload sha256 cd203ea7 (recomputed, matches); a localhost bind probe was refused (errno 1). Precheck PASS (re-run by me).
- P2-1 MET: a duplicated real "producer" field before the sealed bytes, which last-key-wins model_validate_json accepts, is refused; a duplicate subject in a complete four-key draft is refused; an in-test _pairs=dict mutant asserts that the weakened path would pass.
- P2-2 MET: a 2,000,001 B input (under the cap); the test first asserts that RecursionError is raised.
- P2-3 MET.
- P3 MET.
DISPOSITION: APPROVE. verdict/v1: reviews/2026-10-25-dt-proofreader-3-7ff603e6-verdict-v1.json. The dependency-checkpoint D1-D4 remain met (operator OK was given via the Architect, ans_61c5f1589845d7d1).
