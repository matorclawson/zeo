# zeo-rt-pr SOW-02 requested-base contract v4 (sow02-requested-base-council-amend-v4.md), release path and mutation contract (cc88ae01): AMEND, narrow

sow: zeo-rt-pr-SOW-02. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static; no mutants or tests were run (every kill is an assertion-path analysis, NOT RUN). Council's record f584b769 is cited correctly; rev3 is 2c8d35ac (13734 B); the contract is cc88ae01 in both copies. Mail copies in the evidence dir were NOT opened: anything that exists only there is UNVERIFIABLE.
## Council AMEND items 1-4
- 1 MET: ObservePR returns Number, HeadSHA, BaseRef, HeadRepo, HeadRef, BaseRepo and State; state=open; repo case-insensitive, branch and base byte-exact; existing gives exit 3, post-create exit 1. The HeadRepo default matches pr.go:156-159. The issuer should confirm rev3 :59's three-field wording is a minimum.
- 2 PARTIAL: Source='lookup', mapped in cmd/zeo/pr.go, exit 1 to 6 stated. Gap: ErrUnavailable.Error() (model.go:88) special-cases only "rules" and "head", so "lookup" still reads "the council's precheck is unavailable". Fix model.go:88 together with pr.go:238 and the :208 checkpoint case, and rewrite docs/pr.md:23 ("Operational failures remain 1") and :37.
- 3 MET: runGH already uses %w at 2f7a4e00; v4 wraps ctx.Err() on a failed command with ctx done; a real-child test. Recommended: ErrCreationUnverified needs an Unwrap (or the limit stated); a bounded cmd.WaitDelay; the re-exec'd test binary as the child.
- 4 MET, with two clarifications: (i) run the locator check in the LIBRARY (adapters cannot bypass it); fixtures https://example.invalid/pull/7 (readback_test.go:77) and /pull/5 (pr_readiness_test.go:26) must change; require "/pull/" + strconv.Itoa(Number) byte for byte, with no leading zeros, port or trailing slash. (ii) Golden bytes come from 2f7a4e00 output and are never regenerated from new code.
- Scope MET.
## (a) Release path: AGREED, with one condition
Use SOW-02's own .release/pr-lint-required-inputs.md (kind patch, already in the diff). Editing zeoarchitect SOW-08's .release/zeo-pr-lint-open-hook.md (86a01414) would rewrite another SOW's record, and both its sentences stay true. This supersedes Council's earlier scope item naming the open-hook fragment.
Condition: releasecut (releasecut.go:56, :147-160) puts only the FIRST paragraph (or summary:) into CHANGELOG.md. The requested-base/ambiguity refusal, lookup exit 1 to 6 and additive existing_candidates must be in that first paragraph. The existing "ok means ready" paragraph has the same problem. Recommended: reconsider kind patch ("Fixed").
## (b) Mutation contract
- C8 regrouping CORRECT: the CLI test checks only exit, POST count, JSON and strings, and the CLI uses errors.As on the top-level error (no Unwrap needed), so C8 survives there. TestExistingHeadMustMatchWithoutAnotherPost (readback_test.go:91-98) asserts errors.Is and kills it.
- All 15 mutants are assertion-killable by their assigned tests (L1-L6 readback_test :80/:90/:94; C1-C2 :47 in the JSON subtests only; C3-C7 pr_readiness_test :34/:41/:44; C8 readback :97; G1 readback :20), PROVIDED:
  1. Pre-bind each mutant's exact diff. As worded, L4 (readErr unused), L5 (observed unused), L6 (found unused), C5 (var unavailable unused), C6 (r unused) and C1 (printf verbs vs args, caught by vet in go test) fail to compile or vet, which counts as INVALID. Use guard falsification (&& false) or drop verbs and args together.
  2. C8 is ONE edit: Unwrap returns nil, OR remove ", Cause: readErr" at open.go:245 (or split it into C8a and C8b); removing the field does not compile. Move it to the library command group in the JSON.
  3. Name the expected assertion per mutant (the table above) and grep the raw log for it.
  4. Isolate: HOME, TMPDIR, GOCACHE and GOPATH in scratch; GOTOOLCHAIN=local; GOFLAGS=-mod=readonly; GOPROXY=off; record go version.
  5. Optional: post-create mutants (e.g. drop "|| observed != lint.HeadSHA" at open.go:278), or say those tests are baseline-only.
- Agreed: no duplicate qualification on the superseded 2f7a4e00; the successor gets its own mutants.
Disposition: ADOPT v4 with item 2's fix and item 4's clarifications; ACCEPT the release path with the first-paragraph condition; BIND the mutation grouping once points 1-4 are applied.
