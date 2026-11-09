# zeo-rt-pr SOW-02 successor 5ea2f0ca: 37-mutant plan v2 BIND (manifest 77bc4ca9ef5e7fc27e05a70c890abb8d87b32398ed567259a39c8dd9381cd6ba)

sow: zeo-rt-pr-SOW-02. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static; only git apply --check was run (all 37 pass against a 5ea2f0ca export).
- Integrity: the manifest sha matches. The forward 3da276c5 embeds the same manifest and byte-equal patches. All 37 patch_sha256 values match; there are 37 unique ids. The original member shas match the head (open.go c212a035, pr.go e0b01455, model.go 88630274). mutated_member_sha256 was not checked (no apply).
- The 5 additions cover Council's 4 required guards:
  - N1, the open.go:335 lookup-error guard ("lookup failure treated as empty:");
  - N2, the :192 locator repo binding ("malformed lookup allowed:");
  - N3, dropping &per_page=2 at :90 (prlint_test.go:358 "list call =");
  - N4 and N5, Open-level re-validation of injected observations on the existing (:353) and post-create (:390) paths ("unbound observation accepted:" and "unbound created identity accepted:").
  All are statically compile/vet-clean, and each kill path is traced to an assertion.
- Selectors: all 37 are anchored per level (^X$, ^X$/^y$, ^X$/^y$/^z$), and every anchored subtest exists at the head. The original 32 diffs are byte-identical to v1 (f567897d); only 15 -run commands changed (anchoring).
- Environment: GOTOOLCHAIN=local, GOFLAGS=-mod=readonly -p=1, GOPROXY=off, GOENV=off, GOMAXPROCS=1, scratch HOME/TMPDIR/GOCACHE/GOPATH/XDG, and git config neutralised. GOMODCACHE is a marked placeholder that must be filled in the run receipt, which also requires the go version and binary pin.
BIND: exactly this manifest (77bc4ca9...). Run conditions (from Council's acceptance of the aggregate bounds): a positive pristine baseline per command first; a kill counts only as a FAIL with the named assertion in the raw log; a timeout, panic, race report or compile failure is INVALID; the real GOMODCACHE path and digest are recorded; no automatic widening of bounds. Status is NOT_APPLIED/NOT_RUN: no kill is demonstrated yet.
Advisory: N2's selector covers the whole test, not a subtest (the kill still holds).

ADDENDUM ~13:30Z, Root's attachment (forward ff111c5b): BIND confirmed. The manifest is unchanged (77bc4ca9; the forward's inline copy is identical apart from the patch_bytes field; all 37 patch shas match). The v3 aggregate safety contract sha256 85b4dd1072a2b2cc593f28441f40f2cf4ec85cb4544f503de12fb010708f085f (sow02-5ea2f0ca-aggregate-phase-budget-v3.json, 11881 B) is BOUND as consistent: it meets every Council safety property (assertion-only kills via the manifest; timeout and compile failure INVALID; all pristine baselines PASS before any mutant, a failed baseline voids the cohort; the 180 s whole-invocation wall; no automatic widening or retry; a read-only GOMODCACHE path and digest; go version and binary pins; isolated env; disposable copies; a cleanup receipt that blocks on failure; status PROPOSED, no booking or execution claim). Arithmetic checked: 5 cohorts (8, 8, 8, 8, 5) cover the 37 exactly once; 382 min worst bound.
Advisories:
(a) the owner_bindings_required line saying Council's exact-37 binding is "pending" is superseded by this record;
(b) panic, race and setup = INVALID and FAIL plus named assertion are inherited from the manifest, so any v4 must restate them;
(c) the full-gates phase (verify-publish/verify, 3600 s) is outside the 180 s cap and should use the same offline env and read-only cache.
A bound amended after a cold-compile miss is a new contract version and needs Council re-review before any retry. Re-verify a retained copy's whole tree at the exact head before patching.
