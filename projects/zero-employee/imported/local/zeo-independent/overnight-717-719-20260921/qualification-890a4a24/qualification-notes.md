The first integrated pending-query gate (b74a24c0) failed in its new handover
fixture: it used transition to enter HANDOVER, which the established command
contract refuses. The correction uses close with evidence of the second request.
No production check was removed or relaxed. The signed failure/log are retained.
The prior9d contention-only full PASS is historical evidence, not qualification
of the projection and socket changes. The fresh exact-head gate retains all
focused tests, both managed socket fixtures, targeted races, Darwin compilation
and full make verify.
