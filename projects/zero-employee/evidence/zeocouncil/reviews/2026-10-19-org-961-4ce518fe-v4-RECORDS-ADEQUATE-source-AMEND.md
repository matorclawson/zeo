# org-zeroemployeeorg #961 at 4ce518fe66326f6449f92437690c5aa75ced0f99 (v4): RECORDS ADEQUATE (evidence fidelity); the v4 executor SOURCE needs AMEND before any adoption (P1)

sow: zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Parent 0994a990.
Records:
- 7 files added under executor-v4/ (100644), v3 bytes unchanged; against merge-base 2ac1552f there are 14 files.
- All 6 MANIFEST entries match (log 1e37cb42 with 11 PASS, 0 FAIL; receipt 4af4ec10; proposal 40593f26; tests ce8a41b4; mod and sum the same as v3).
- Labelled DISABLED/unadopted, with supersedes v3 stated. The PR body says the v3 agreement does not transfer.
- Secret scan clean (one env-var name only); 0 non-ASCII.
Source delta (tracker only, via the new collectFrom seam):
- A known-PID reuse (including a descendant's UID change), a session-anchor reuse, and tracked/session saturation now return (nil, err) at once, where v3 continued or skipped silently. This closes the silent v3 skip.
- receivingBound=false is still const and refuses before effects. EXEC-RSS-UNKNOWN and EXEC-ENVELOPE-BOUNDS still hold. CustodyGap forces Unknown, leading to retain with exit 3.
## Findings
- P1 (blocks adoption): on a custody error v4 no longer signals what it still knows. The call site (:421) sets Remaining = ids and signals each id, but every gap path now returns nil, so no process gets SIGTERM or SIGKILL. The conditions persist (Known never shrinks), so the phase waits until cleanupEnd (up to 30 s), then retains with exit 3, while the build tree in its own setsid session keeps running. remaining is null although processes survive. The prior record's "UNKNOWN, then SIGTERM/SIGKILL per PID, then retain" no longer holds on these paths. Fix: keep latching UNKNOWN, but carry the last verified owned set and keep signalling it (safeSignal rechecks birth before each signal). Add a phaseResources control showing that a saturated or reused tracker still kills a fixture child.
- P2 (liveness; present in v3, worse now): Known and Sessions count lifetime identities, not concurrent ones, with no pruning. A phase spawning more than 511 descendants over its life (a normal go test ./... can) saturates, and every dead PID is a tripwire for wraparound reuse. It fails closed but may never qualify a real job. Prune PIDs absent from the census.
- P2 (Council's adoption condition, unchanged): untracked same-UID processes are still ignored. Under a per-job UID they must be a custody gap (UNKNOWN, kill, retain).
- P3: the saturation test's len(ids) > maxTracked does not prove "immediate" (assert empty). The two new tests hand-build phaseResult, so they do not exercise the latch in phaseResources. Missing spaces ("source9597b45c", "exit0", "exit3" and others). Carried from v3: the receipt excerpt is unlabelled; the test-header wording; the EXEC-* definitions are only in the packet.
Precheck: the zeo-rt-sched prefix is NOT yet listed on org records. The Architect admitted it (ans_e0d34b1abd374f22) in zeocouncil #41, which is not yet installed, so no verdict/v1 until #41 is live. zeo doctor NOT RUN.
