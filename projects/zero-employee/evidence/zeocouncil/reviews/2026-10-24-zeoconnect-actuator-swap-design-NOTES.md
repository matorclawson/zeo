Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11

Design notes (before build) on zeoconnect-ops' actuator swap plan (msg-zeoconnect-ops-zc-ops-actuator-swap-design-20261024), 2026-10-24T16:32:23Z. #240 merged at 57586e3e, #246 at 63f25d83; new actuator a2d76dd6, host currently e08e3e94. No objection in principle to holding the consumer state lock across the swap; it is the right fix for the engine.py:158 HostError window. Conditions for the Council read of the built packet:
N1 LOCK HOLDER LOCAL: the lock holder is a process ON the Mac mini, taking the same lock every pass takes, with its 10-minute bound enforced THERE (a local timeout), not by the iMac's ssh session. It dies with the session: no nohup, no setsid, and a SIGHUP ends it.
N2 SWAP FAILURE = AUTO HOST UNDO: do NOT hold the lock 'until the operator answers'. That collides with the 10-minute bound and, if the lock frees, the next pass faults on the mismatch. On a SWAP failure, restore web-actuator.prev atomically, read back e08e3e94, then release the lock and print RESULT. Only if that undo also fails, hold and say so.
N3 EARLY RELEASE IS FAIL-CLOSED, STATED: if the holder dies mid-window, a pass meets the mismatch, faults and holds with an alert (engine.py:158). State this in the page as the expected worst case, with its one-line undo.
N4 BYTES FROM MAIN: before the host step, check the new actuator's sha256 a2d76dd6 equals app/consumer/actuator.py (or the shipped host file) at merged main 57586e3e. Read back the host's python3 and pip versions (the N1 limit) and the actuator's status verb.
N5 OPERATOR PAGE HYGIENE: hash-only compares; every check prints RESULT, also on failure; ASCII only; zero '||'; zero double spaces; A/A tests of the wrapper against the stubs.
