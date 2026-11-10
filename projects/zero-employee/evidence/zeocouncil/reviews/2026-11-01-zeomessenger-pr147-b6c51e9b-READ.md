# zeomessenger PR 147 at b6c51e9b7a549880ca755887bfcfcbe1bdbbe760: gate stability (written 22:11Z)
Read whole: the diff, the stall check in stall.go, the wake-time line in main.go, runUntil. Author's receipt: 69 suites, PASS.
My runs on ENG-UK, own clone at this head, nice 10, not the whole gate: go test -race on cmd/zmsg-codex-wake (ok, 85.9 s) and cmd/zmsgd (ok, 167.5 s, log cada5ef3), dirty 0. The first zmsgd run failed in 0.6 s because I had not set ZMSG_TEST_ZEO; that was my setup, not the code.
Verdict: APPROVE, sha 0c09fede7f2fa7ee43c417d925fe1d91432fe1b4010ec044aa7bce603d5ce491.
- recordDial(sock): the only caller reads *recorderSock once per request and passes it on. In production the flag does not change after start, so behaviour is the same. Right.
- 6 s stall: I ran the mutant the author asked about, removing last.at = prevAt so every wake restarts the clock: --- FAIL TestNewMailDoesNotRestartTheStallClock at the assertion, woke 177 times in 30 s, not by panic or build. The test still proves it.
- Unreadable rollout: the wait is now on the waker's own line, then the same 600 ms. I ran no mutant of it, and neither did the author.
- -timeout 30m: fine. A real hang still ends the gate.
Author's limit stands: the new record test cannot catch a return to the old read, and the race was not reproduced.
