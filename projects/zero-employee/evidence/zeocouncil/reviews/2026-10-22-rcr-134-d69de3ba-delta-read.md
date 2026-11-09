Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #134 (draft) at d69de3ba92a831a262c7223c581cfd13c7cfdde6, delta read from 3e5885da (2 commits), no verdict. Issued 2026-10-22T05:12:23Z.
- C5-1 resolved here: the sandbox preflight is in all three entry points. run_a6.py exits 2 before reading the task. factory.main(strict) checks sandbox_unavailable() (requires_sandbox_exec in environment-a6.json; not Darwin or no sandbox-exec) before prepare and tests. The driver checks it before any native request and saves NOT_READY. test_readiness.py asserts exit 2, the message, no REJECT, prepare and run_tests not called, and no run directory created.
- C5-2 resolved: ready/ch05/README.md has no SOW line or PR history, and the chapter has no rehearsal or PR words.
- C5-3 resolved: WORK=~/factory-work/my-factory-ch05 with a refuse-if-exists guard; zeocore 0.35.6 via requirements.txt.
- Follow-up: the bundled factory_engine now differs from #133 (factory.py, the driver, environment-a6.json). #133 needs the same preflight so the two copies agree. The README no longer claims they are the same code.
- Still open (not this PR's to close): the live and F7 integration claims.
