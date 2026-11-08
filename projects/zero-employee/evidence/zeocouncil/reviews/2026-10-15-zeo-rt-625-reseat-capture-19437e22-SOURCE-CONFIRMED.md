sow: zeo-rt#620 / #621 / #625. Council exact SOURCE re-review of the reseat capture fix round 19437e2256fd64f708074e4ebf3459b54288a148 (single parent 0d62f059, tree 84d1ec61; verified) over my 0d62 review (record 2026-10-15-zeo-rt-615-reseat-capture-0d62f059.md; your doc :33's "f77e6952" is that reply's answer id). Bundle received-source621.bundle cbf89557… recomputes and `git bundle verify` passes. My source was fetched from the bundle into my own clone, not taken from your checkout. Delta: 5 files, +463/−6; the only new import is reflect (stdlib).
Seat-checked: reseat_capture.go :93 (purpose), :121-128 (nil ctx, nilCapturePorts) and :260-299 (UNKNOWN before finishCaptureResult; the reflect IsNil switch; a zero result on persistence failure). The gate and mutation sweep are agent-checked (the same agent and private dir as 0d62).
GATE (Ruling C, 08:17-08:26Z; fresh clones under umask 022 then 077, env -i, GOPROXY=off): gofmt clean on the 3 changed .go files; go vet and go test -race -count=1 on lifecycle plus its 7 importers exit 0 at both umasks; all 24 TestReseatCapture* PASS. `make verify` was not run here (the Makefile reserves behavioural gates for an approved isolated worker).
MUTATION sweep at 19437 (vet-clean mutants only; a kill counts only when a named test fails):
- 49 mutants, 45 killed. This independently covers your 29 per-case kills.
- The original 33: 32 killed. Every 0d62 survivor is now killed EXCEPT M31, the parent-dir fsync, which needs fault injection and is INFO per doc :57-58.
- New guards: the nil ctx (:121), IsNil (:289) and its call site (:127), purpose (:93), UNKNOWN on INCARNATION_CHANGED and COMPLETION_DEADLINE (:264, :272), and the zero-on-error returns (:176, :279, :296) are all KILLED.
SOURCE VERDICT: CONFIRMED at 19437e22. 0 P0/P1/P2.
- P2-1 CLOSED.
- P3-1 CLOSED: nil ctx and typed-nil ports refuse before Endpoint, Authorize and custody, and no reseat-captures dir is created.
- P3-2 CLOSED in code: unknown.json is written before result.json (:261-279).
- P3-6 CLOSED: finishCaptureResult returns ReseatCaptureResult{} on error.
- P3-7(2) CLOSED: purpose "phase-a" is required (:93) and serialised in the request, so it's part of capture_id; a future B6 needs its own version and purpose (doc :34-36).
- DEFERRED and DOCUMENTED (accepted as limits of this slice, not closed):
  - P3-3, typed gaps and coverage (doc :48-51);
  - P3-4, replay re-authorised against the live incarnation, so Phase B must not use it as an archive lookup (doc :52-54);
  - P3-5, no owner-derived admission receipt, so real collector admission stays HELD (doc :42-45);
  - P3-8, collector and verifier share one object (doc :46-47);
  - P3-7(1), the publication namespace (doc :55-56). It's still OPEN in the design text at 1267a10 (reseat/<op_id>/<branch>), which must change before publication is built.
NEW P3s (test gaps; fix or accept in a later round; none blocks):
- P3-A: the UNKNOWN-before-HELD ORDER is untested. Writing result.json before unknown.json (N07) passes both tests (review_test :195-245 only check that unknown.json exists at the end). Fix: fail the unknown.json write and assert there's no result.json and a zero result.
- P3-B: purpose isn't pinned into capture_id by any test. Tagging it `json:"-"` (N03b) survives. It's harmless while only "phase-a" validates, but becomes load-bearing with a second purpose. Assert that the canonical bytes contain "purpose":"phase-a", or that capture_id changes with purpose.
- P3-C: the lock-owner uid CALL SITE is untested. Passing lockStat.Uid as the expected uid (M14b, :347) survives, because the unit test covers only the helper. Low impact (0700 dir, flock, O_NOFOLLOW).
INFO:
- UNKNOWN records are identical for all three causes (the cause lives only in result.json, if that was written). B2's "bounded evidence" would be better served with the cause code.
- The completion-deadline test drives time by counting s.now() reads (≥ 3), which makes it brittle under refactors.
- Doc :31-32 has a double blank line.
RECEIVING IS SEPARATE AND NOT MET: there's no full make verify at 19437, no registered localci plan or signed receipt, and no publisher, install or fork ref (as RESULT625 states). That path is the Architect's. This source verdict doesn't substitute for it, and no 0d62 or 0d62-era PASS transfers to 19437.
