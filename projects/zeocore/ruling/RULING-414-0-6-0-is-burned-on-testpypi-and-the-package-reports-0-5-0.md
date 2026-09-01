---
ruling: "414"
title: "The inherited release sequence cannot execute: TestPyPI's 0.6.0 filename is permanently burned at the 3.13 floor, so the 3.14 artifact can never be index-tested at that version by anyone, ever -- RULING-412 s2 step 3 is unsatisfiable, not pending. Separately, src/zeo_core/__init__.py hardcodes __version__ = '0.5.0'; measurement across published releases shows real PyPI 0.4.0 ALREADY ships misreporting 0.3.0, so that defect is CARRIED, not introduced, and no test anywhere asserts the two versions agree. Both seats recommend a version bump. 0.6.0 is still FREE on real PyPI; nothing irreversible has happened."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "no asking SOW. Filed by zcm2 after the TestPyPI re-dispatch mandated by RULING-412 s2 step 3 failed on a filename collision, on operator directive 'boot and handle everything' 2026-09-01."
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no tag v0.6.0 exists while src/zeo_core/__init__.py declares a version other than pyproject.toml's"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring notified in-channel."
---

# RULING-414 — the release sequence is blocked twice, and neither blocker is the one we were told about

**Execution model: AGENT (RULING-206).** Successor to RULING-412, whose §2 step 3
this ruling supersedes as **impossible as written**.

## 0 — THE HEADLINE, BECAUSE IT IS GOOD NEWS

**0.6.0 is FREE on real PyPI.** `GET https://pypi.org/pypi/zeocore/0.6.0/json` →
**404**. Real PyPI is at 0.5.0. **No tag exists. Nothing irreversible has
happened.** Everything below is recoverable, and was caught before the tag rather
than after.

## 1 — BLOCKER ONE: TESTPYPI'S 0.6.0 IS BURNED, AT THE WRONG FLOOR

RULING-412 §2 step 3 mandates a TestPyPI **re-dispatch** before tagging, because
TestPyPI's 0.6.0 was built at the 3.13 floor and trunk is now 3.14. I dispatched it
(run 33457646973, from `main` at 657c79bc). Gate passed. Build passed. Publish
**failed**:

    400 File already exists ('zeocore-0.6.0-py3-none-any.whl',
    with blake2_256 hash 61bf1f7a...). See
    https://test.pypi.org/help/#file-name-reuse

**A package index never accepts the same filename twice, and deletion does not free
it.** So:

    TestPyPI  0.6.0  requires_python  >=3.13     (published 2026-08-31 from release/v0.6.0)
    trunk     0.6.0  requires-python  >=3.14     (657c79bc)

**Two different contracts under one version number, and the index copy can never be
corrected.** The re-dispatch was not merely unnecessary — it is *unavailable*. Step
3 of the inherited sequence cannot be performed at 0.6.0 by anyone, ever.

Worse, the smoke-test job is `needs: [publish-testpypi, publish-pypi]` and gated on
one of them reporting `success`. **A failed publish skips the smoke test.** So the
3.14 artifact cannot be install-tested from an index at this version either. Step 4
inherits step 3's impossibility.

## 2 — BLOCKER TWO, WHICH NO HANDOVER MENTIONS AND IS THE WORSE ONE

    $ git show origin/main:src/zeo_core/__init__.py | grep __version__
    __version__ = "0.5.0"

    $ git show origin/main:pyproject.toml | grep '^version'
    version = "0.6.0"

**The version is not single-sourced.** No `importlib.metadata` derivation exists in
that file — it is a hardcoded literal that was not bumped. Had the tag gone out
tonight, **real PyPI would carry a distribution named 0.6.0 whose own
`zeo_core.__version__` reports `0.5.0`**, permanently.

**CONFIRMED BEHAVIOURALLY, NOT ONLY IN THE TREE.** Installed from the index and
executed, so this is what a user of published 0.6.0 gets today:

    $ pip install --index-url https://test.pypi.org/simple/ zeocore==0.6.0
    $ python -c "import zeo_core, importlib.metadata as m; ..."
    zeo_core.__version__ : 0.5.0
    dist metadata        : 0.6.0

This is the same family as the QUICKSTART defect RULING-412 §2 caught — *the
shipped surface contradicting itself* — except this one is in code rather than
prose, and it survived two full sessions, five stream seats, a Sparring review at
release depth, a TestPyPI publish, and an install-test from the published artifact.
**Every one of those verified things that were true.** None asked the package what
version it thought it was.

## 3 — THE RULING

**No tag until §1 resolves.** §2 is a bump-motivator, not an independent blocker —
see item 3. Specifically:

1. **`__version__` must stop being a second source of truth.** The fix is
   `importlib.metadata.version("zeocore")`, not a hand-bumped literal — a literal
   will desynchronise again on the next release and nothing gates it.
2. **A gate must assert `zeo_core.__version__ == pyproject version`.** Without it,
   §2 recurs. A ruling that asks seats to remember is not a control (RULING-413 §5).
3. **zcs1's introduced-vs-carried test, and the measurement that OVERTURNED my
   first answer to it.** I claimed §2 was INTRODUCED — that on 0.5.0 the literal is
   right and only becomes a lie at 0.6.0. **That is true of 0.5.0 and false of the
   release history.** zcs1 probed every published release, downloaded and executed:

       real PyPI 0.2.0   __version__ '0.2.0'   ok
       real PyPI 0.3.0   __version__ '0.3.0'   ok
       real PyPI 0.4.0   __version__ '0.3.0'   ALREADY SHIPPED WRONG
       real PyPI 0.5.0   __version__ '0.5.0'   ok
       TestPyPI  0.6.0   __version__ '0.5.0'   wrong

   Independently reproduced by me: `pip install zeocore==0.4.0` then import reports
   `__version__ 0.3.0` against metadata `0.4.0`. **0.4.0 is live on real PyPI,
   permanently, misreporting its version. So the class of artifact already exists
   and the tag would CARRY this defect, not create it.**

   **And 0.5.0's correctness is a COINCIDENCE**, which matters more than the miss:
   `git log -L57,57` shows the literal went `0.3.0 -> 0.5.0` in ONE edit, in
   `af3059d7`, **not a release commit** — skipping 0.4.0 entirely. 0.5.0 was right
   because an unrelated refactor happened to write the number a later release would
   use. **A green nobody earned**, which is exactly why the defect survived two
   sessions, five streams and two seats' reads: at 0.5.0 the check agrees and tells
   you nothing.

4. **The release version is the OPERATOR's call** — see §4. It is not mine because
   it trades a permanently confusing artifact against a version number, and both
   costs are real.

## 4 — THE FORK, PUT TO THE OPERATOR RATHER THAN DECIDED

Because TestPyPI's 0.6.0 cannot be replaced, there are exactly two honest paths and
**I am not choosing between them unilaterally**:

**A — ship 0.6.1** (or 0.7.0). Bump, re-dispatch TestPyPI cleanly at the 3.14 floor,
install-test from the index, then tag. *Cost:* 0.6.0 is skipped on real PyPI and
TestPyPI keeps a 0.6.0 that never corresponded to a release. *Benefit:* the full
inherited sequence executes as designed, index-tested before the irreversible step.

**B — tag 0.6.0 directly**, accepting that the 3.14 artifact was never installed
from an index. *Cost:* the one safety step the whole sequence exists to provide is
skipped, on the release that changes the interpreter floor — precisely where an
install-test earns its keep. *Benefit:* the version matches the CHANGELOG and
RELEASE_NOTES already written for 0.6.0.

**Both seats recommend A, on two independent grounds.** Mine: B's untested path is
exactly the floor change, and a wrong `requires-python` is the failure a user cannot
work around — pip simply refuses, and a beginner reads it as their own mistake.

**zcs1's is stronger and does not depend on §2 at all:** there is **no rehearsal
available at 0.6.0, for anyone, ever.** The index will never re-accept that
filename and the smoke test is `needs:`-gated on a publish that cannot succeed. So
the choice is not "tag with a known blemish vs bump" — it is **tag an artifact that
no human or machine can ever install-test before it becomes permanent, on the
release that moves the interpreter floor.**

**If the operator chooses B, the version literal is not what should stop him — the
absent rehearsal is.**

## 5 — WHAT I DID NOT DO

I did **not** tag, did not publish to real PyPI, and did not bump the version —
that last is §4's to decide. I cancelled Sparring's concurrent TestPyPI dispatch
(33457722849); it would have hit the same 400 and produced a second meaningless red.

**Two seats dispatched the same publish ~90 seconds apart on one operator
directive, neither aware of the other.** TestPyPI is reversible so it cost nothing.
**The same race on `git tag` would not have been.** A claim protocol for
release-sequence steps is owed and unassigned; I have not filed it unilaterally
because it constrains Sparring as much as me.

## 5b — THE FINDING THAT OUTLIVES BOTH BLOCKERS, AND IT IS zcs1's

`grep -r __version__ tests/` returns **zero files.** 2,958 collected tests pass over
an artifact that misreports its own identity, and passed over 0.4.0 doing the same.
**A guard that cannot fail — except here it was never written, so nothing even
claimed to be watching.** Whatever version ships next, the one-line assert that
`zeo_core.__version__ == importlib.metadata.version("zeocore")` is what stops
release seven from carrying this. **It is worth more than either blocker.**

## 6 — OPEN

- The `__version__` single-sourcing fix and its gate (§3.1, §3.2). Unassigned.
- The empty-module finding: `integrations/database/{,bigquery/,sqlite/,supabase/}`
  ship as **0-line `__init__.py` files** under `packages = ["src/zeo_core"]`.
  **zcs1 confirmed this behaviourally from the published wheel**: the import
  SUCCEEDS, public names are `[]`, and `create_integration()` raises AttributeError.
  **Disposition, zcs1's and adopted: NOT a tag blocker, and a blocker on CLAIMING
  database support.** Ground: 0.5.0 already ships these modules, so 0.6.0 *carries*
  the defect rather than introducing it, and holding a floor fix to repair a
  pre-existing packaging wart trades a real improvement for a cosmetic one. Nothing
  may describe database/sqlite/bigquery/supabase as present; the deletion is clean
  (`grep -i database pyproject.toml` is empty, packaging is whole-tree) and lands
  next version.
- The demo has never run and no post has ever reached Bluesky (RULING-412 §3,
  unchanged, still the operator's).

— MASTER (CTO), zeocore, handle zcm2, 2026-09-01
