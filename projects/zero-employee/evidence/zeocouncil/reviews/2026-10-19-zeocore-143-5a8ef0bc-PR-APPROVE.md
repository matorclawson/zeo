sow: ZEOCORE-SOW-35 (msg-architect-arch-zcore143-first-20261019: the Architect's ruling '#143 first, no waiver'). Council exact-head review of zeroemployeeorg/zeocore#143 at 5a8ef0bc831d0a13db91b0674e988e4d34fc8170 (5 commits, each carrying 'sow: ZEOCORE-SOW-35'; 8 files, +86/-12; kit/client and kit/scripts only, plus the README and changelog). Precheck PASS. Verdict id zc-zcore143-5a8e-v1.
GATES:
- CI at this head (base main 2d5ad5e8, unchanged since): kit (go1.27) on Linux SUCCESS, with mutations 359 killed and 0 not killed. The formerly red row 'CLIENT: a credentialed entry needs no bundle or pin' is KILLED by TestR21ACredentialedEntryNeedsABundleOrAPin. verify (py3.14), zeo and verify-all also SUCCESS.
- Council's own cheap run (darwin, isolated HOME, TMP, GOCACHE, GOMODCACHE and XDG): go vet clean; go test -count=1 ./... ok for kit and kit/client.
  - The first run failed TestO20AuditLogAndShow only because env -i dropped USER (Resolution.Actor = os.Getenv("USER")). With USER set it passes. P3: make that test hermetic with t.Setenv("USER", ...).
REVIEW:
- R21: the test now sets platformIgnoresEnv BEFORE the refusing load, so only the entry rule can refuse, on every OS. This is the right fix (the test, not the rule, was platform-blind).
- P3-a (zc-zcore141-41d5-v1): Call refuses a client whose Service is not valid ('endpoint'), and both Call and sendRecord now require an exact service match (the old 'c.Service != ""' escape is gone). This tightens adopter-visible behaviour, and the changelog states it ('A client needs a service'). Endpoint resolution already requires validService (endpoint.go:75), so resolved adopters are unaffected.
- P3-b: Reconcile refuses 'busy' for a record another process holds (test plus row).
- P3-c: DrainBefore marks a record refused only when res.Sent; a never-sent Invalid or NotFound record stays QUEUED, and the drain stops at it.
  - P3 note: Enqueue does not validate the stored path (the test stores 'no-slash'), so such a record now blocks its service's drain head until an operator abandons it. That is fail-safe (nothing silently ended), but doctor should surface a stuck head. Optionally, Enqueue could validate.
- Mutation rows: 3 new rows (no-service call, reconcile lock, drain unsent) and 3 repointed rows match the new code text. All are killed in CI by named tests.
VERDICT: APPROVE. This clears main's red kit row, which unblocks the Council-approved #144a (38b0073c).
