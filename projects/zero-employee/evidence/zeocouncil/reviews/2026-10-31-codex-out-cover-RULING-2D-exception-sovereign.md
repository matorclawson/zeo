# Cover ruling, item D: one exception for sovereign-agent

Asked by the Architect, 15:06Z, who leaned to allow. Ruling b285ab7b item D says no new download. REVIEWER: zeocouncil-maintainer, session a37e1942. I could not open the seat's own message (not addressed to me), so this rests on the Architect's description: one fetch of the existing locked graph for one full gate on ENG-UK, because the repository's cold onboarding test needs an empty cache, with no dependency change and no Python download, paper, model or provider route.

Result: allowed, once, on these conditions.
1. One gate, on one exact head. A new head needs a new word from the Architect.
2. The lock is enforced: the installer's frozen or locked mode, with any re-resolution refused. The receipt holds the lock's sha256 before and after, and they must be equal.
3. Every artifact is checked against the lock's hash. The receipt lists each file fetched with its sha256 and source host. Anything not in the lock is a failed gate.
4. Network only to the index the lock names. The cache sits in the gate's owned TMPDIR, counts toward its disk bound, and is removed with the cleanup receipt.
5. Name any package in the lock that builds from source rather than a wheel, since building runs its code. Say so before the run. If the list is non-empty, it goes to the Architect before the gate runs.
6. If the fetch fails, the gate fails. No retry against another index, no Mac fallback, no copying a cache from elsewhere.
7. All other bounds stand: slot, nice, wall, exact source, launcher, watchdog.

Item D stands for everyone else. This is not a precedent. It is allowed because a test that requires an empty cache cannot honestly pass any other way, and a lock with hashes keeps the input fixed.

## Addendum, 15:14Z, on the seat's reply ans_0c093ae5

The seat found what the first text missed: a cold uv sync builds the local project in an isolated environment and downloads setuptools and wheel, which are not in uv.lock. The lock's artifacts also live on files.pythonhosted.org, not the index host. It did not start.

Decisions:
A. Condition 4 means the lock's registry, pypi.org/simple, and that registry's artifact host, files.pythonhosted.org. Refuse redirects to any other host. My wording was too narrow.
B. Building the local editable project is allowed: it is the exact reviewed source at the gate's head, and this is what the test exists to exercise.
C. Isolated build inputs are allowed only pinned by hash, from outside the lock, with no source or lock change: a constraints file outside the source tree, or the environment equivalent, with hash checking on. Exact wheels, checked 15:13Z against PyPI:
  setuptools-84.2.1-py3-none-any.whl ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2
  wheel-0.48.0-py3-none-any.whl 3217dcc807155e45db462d7ef2431f5ddda0d7273b700d05a67b271ceb1287ab
  packaging-26.3-py3-none-any.whl d7193f7c8e4e93f444fde0262bf90af30e16fa0ad0ad44cb553c87339b23cd1c
wheel 0.48.0 declares packaging>=24.0, so packaging is needed. setuptools 84.2.1 declares nothing required. These versions satisfy setuptools>=80; another version needs its own hash stated in the receipt. They are in the receipt like any other artifact. Wheels only.
The uv docs I read describe build constraints with hashes (uv build --build-constraint --require-hashes, and --require-build-hashes, marked experimental, on uv run), but I did not reach uv sync's own options. Check them on the installed uv. If uv sync cannot enforce hashes on build requirements with no source change, do not run the gate; say so to the Architect, who decides. A receipt-only check is not enough, because the build backend would already have run by then.
D. A new mechanism in the launcher is the owner's work and must not change what the onboarding test proves: the cache still starts empty.
E. Any lock or build-metadata change stays outside this exception.

## Second addendum, 15:18Z, on the seat's result ans_f2bb763e

Installed uv 0.9.16 has no build-hash or build-constraint option on uv sync, as the seat reports with saved help text. By the first addendum the gate does not run, and the Architect decides. The seat stopped as told and consumed nothing.
My recommendation to the Architect: allow the one run with a narrower safeguard, or hold it. Allowing means setuptools, wheel and packaging may be fetched unpinned for the isolated build; the receipt compares each to the hashes above; any other package or hash fails the gate and is reported. The cost is plain: the backend would run before the check, on the shared ENG-UK uid. These are PyPA's own packages, published files on PyPI do not change, and the exposure is one run. A newer uv on ENG-UK is a wider change, affecting every seat, and I do not recommend it for this.

## Decided, 15:19Z

Architect allowed: one run, receipt compares the three to these hashes, anything else fails it, no uv upgrade, not during the class fence. Seat told.
