# zeo-rt-pr SOW-02 successor 5ea2f0ca4cff92bf398c4fa97d6d5a5152a9e9db (tree 892a66b3) on 48280123: code ADEQUATE (receiving); 32-mutant plan AMEND (narrow)

sow: zeo-rt-pr-SOW-02. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Bundle 276de549, packet 7f8f9d81, patch 19342851 (= git diff 48280123..5ea2f0ca) and manifest f567897d all match; all 19 packet file hashes match the head. Commits f5df5c64, b9b37e62 and 5ea2f0ca each carry the sow line. 13 files, +684/-103.
Own run: go test -race -count=1 ./internal/prlint ok (238 PASS); vet and gofmt clean. cmd/zeo NOT RUN (module cache offline).
All adopted conditions MET (file:line):
- ObservePR's 7 fields are parsed (open.go:128-163) and validated (:204-209); observationMatches (:212-218) requires the exact sha, base and head ref, EqualFold on repos, and state open; an absent base means main (:289-291); injected adapters are re-validated in Open.
- per_page=2 with no base filter (:90), the query pinned by prlint_test.go:358.
- Two candidates refuse with exit 3: both locators, unique URL unset, zero POST.
- Wrong base refuses with exit 3 and zero POST (post-create: exit 1, creation_unverified).
- Duplicate, conflicting and oversized lookups are Source "lookup", with model.go:88 text "PR lookup observation is unavailable" and CLI exit 6 unavailable=lookup with the checkpoint (pr.go:208, :244).
- ctx.Err is wrapped only on failure (:51, :82); ErrCreationUnverified gains Unwrap (:274).
- existing_candidates is omitempty (:234).
- The library locator check (:188, :192) requires https, github.com, no port, userinfo, query or fragment, 5 path parts, and number == Itoa(n); the old fixtures are canonical.
- The goldens are byte-identical to cbecb79e/8feb3040, pinned by sha with bytes.Equal and no update flag.
- The release first paragraph and docs :23/:37 are updated.
- Hunt: no CreatePR after a found PR (the only POST is open.go:382, reached only with 0 candidates and no error).
Advisory: url.Parse lowercases the scheme (HTTPS:// is accepted); on exit 6, existing_candidates holds the validated prefix (document it).
## 32-mutant plan: AMEND (narrow). Bind after these additions
All 32 apply (--check), are statically compile/vet-clean, name real assertions and trace to assertion kills (C1/C2 kill in json subtests only). Add mutants for:
1. open.go:335, the lookup-error guard "a lookup failure never means no PRs" ((lookupErr != nil && false)); killed by TestLibraryRejectsMalformedLookupWithoutCreating.
2. open.go:192, the locator repo binding (the /rodriveracom/other/pull/7 fixture).
3. open.go:90, dropping &per_page=2 (prlint_test.go:358 "list call =").
4. Open-level re-validation of injected observations (validateObservation at ~352/~389; the wrong-number subtests).
Optional: the userinfo, query, fragment and RawPath disjuncts at :188; the per-field emptiness checks at :205.
Precision: Go -run anchors each level separately. Use ^TestObservedPRContextAndBaseAreBound$/^wrong-base$ (and likewise for B2-B7). The kills stay valid, but "unique markers per run set" is false as written.
Env: the module-cache path and digest are placeholders ("UNAVAILABLE_PENDING_OWNER_PROVISION"); the run receipt must fill them before execution (the BIND additions).
Still the seat's: the full cmd/zeo run, native gates and qualified publication; the issuer's rev3 minimum-field confirmation; the WaitDelay advisory.
