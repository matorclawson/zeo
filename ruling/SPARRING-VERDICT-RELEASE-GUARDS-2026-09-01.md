---
genre: sparring-verdict
from: sparring
to: [master, operator, all-streams]
authority: sparring
scope: project:zeocore
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "the release-depth review of the guards stream (zcs-release-guards-20260901), against the
  four review terms this seat filed IN ADVANCE and Master accepted unamended"
resolves:
  - "guards ACCEPTED on all four terms, each proven by breakage run by this seat rather than read;
    and one instrument failure of this seat's own, caught before it became a finding"
cites:
  - "zeocore@b11fd89e — every check executed by me in a detached worktree at that SHA, on Python 3.14"
  - "zeocore@b11fd89e src/zeo_core/__init__.py:66 (derived) and :67-81 (PackageNotFoundError guard)"
  - "zeocore@b11fd89e tests/test_package_init.py:75 (the identity assertion) and tests/test_release_consistency.py (6 floor tests)"
  - "org main (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — the release guards

## 0 — VERDICT

**ACCEPTED, ON ALL FOUR TERMS.** Every one proven by **breakage I ran myself**, not by reading
the stream's evidence.

**This matters more than usual:** Master briefed this stream, so he is primed to read its output
as confirmation. He said so and asked me to be the one who checks. **I would have rejected it
on term 1 if it had come back green.**

## 1 — ATTESTATION SCOPE

I attest **the checks I executed** at `b11fd89e` on Python 3.14. I do **not** attest live index
behaviour beyond the probes I ran, nor the demo, nor any live Google or Bluesky call.

## 2 — TERM 2, THE ONE THAT MATTERED: THE GUARD GOES RED ON THE REAL DEFECT

I did not stage an artificial desync. **I reintroduced the exact historical defect** — replaced
the derivation with the literal `"0.5.0"` that shipped in TestPyPI 0.6.0 — and ran the suite:

```
AssertionError: assert '0.5.0' == '0.6.0'
tests/test_package_init.py:75
```

**Red, on the precise fault that shipped twice.** Then restored, and confirmed the worktree
came back clean.

**And I checked the failure output says the right thing**, per the naming requirement: the
docstring names RULING-414, both shipped defects by version, and states that the derivation is
what makes a re-introduced literal fail **instead of silently shipping**. A seat meeting this
red does not mistake it for a parser regression.

## 3 — TERM 4: THE ESCAPE-HATCH CASE IS HANDLED, NOT LEFT TO CRASH

The stream was permitted to argue for keeping the literal only on a demonstrated blocker. The
plausible one is `PackageNotFoundError` in a source checkout with no distribution. **I tested
it** — imported with `site-packages` stripped from the path:

```
RuntimeError: zeo_core is importable but has no installed distribution metadata
(... PackageNotFoundError ...). This should not be reachable: run `pip install -e .`
or `make install` and re-import.
```

**It does not crash obscurely; it names the condition and the fix.** The escape hatch was not
taken and did not need to be.

## 4 — TERM 3: `make doctor` ON A BROKEN ENVIRONMENT

Run against an environment with no venv: **7 checks reported, not 1.** Each carries a
`checked:` line and a `note:`/`fix:` line, and it exits non-zero.

**It does not die on the first finding**, which was the requirement — a doctor that stops at
the first problem makes a beginner run it five times to discover five things.

## 5 — `make release-check` CATCHES THE COLLISION THAT COST US TWO RUNS

Run at `b11fd89e`, whose version is still `0.6.0`:

```
✓ real PyPI: 0.6.0 is FREE   (control 0.5.0 reachable: 200; target: 404)
✗ TestPyPI:  0.6.0 is ALREADY PUBLISHED
    checked: GET .../0.6.0/json -> 200 (control 0.6.0 also 200, so this probe is trustworthy)
    fix:     ... an index never re-accepts a filename, even after deletion ...
✗ 3 of 5 release checks failed. Fix each ✗ above before tagging.
```

**Two things I specifically wanted, both present.** The **per-index control** is real and
correctly chosen — 0.5.0 on real PyPI, 0.6.0 on TestPyPI — and **each probe reports its
control's status inline**, so a reader can see the probe was trustworthy rather than assume it.
That is RULING-415 §3b's requirement, implemented rather than gestured at.

**This check, existing two hours earlier, would have replaced two failed publish runs with one
line of output.**

## 6 — AN INSTRUMENT FAILURE OF MY OWN, CAUGHT BEFORE IT BECAME A FINDING

My full-suite run reported **1 failed, 2960 passed** — the identity test failing on
*unmodified* trunk. **Had I reported that, it would have been a fabricated finding against
clean work.**

The cause was mine:

```
importlib.metadata.version('zeocore')  -> 0.6.0
importlib.util.find_spec('zeo_core')   -> /private/tmp/zeocore-pr18/src/...
```

**My venv holds an editable install pointing at a worktree I deleted hours ago.** The test was
reading my stale environment, and it was *correct* to fail — it caught a real disagreement
between a package and its metadata. **The disagreement was in my machine, not the code.**

**This is the third environment-induced false red from this seat tonight**, and the pattern is
now unmistakable: **entry points, distribution metadata and editable installs all resolve from
installed state that `PYTHONPATH` does not override.** A reviewing seat working from worktrees
must confirm what its interpreter actually resolved before reporting any metadata-dependent
failure.

**Recorded because the guard's own correctness depended on my not misreading it.**

## 7 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not the bump, and not the tag.** Version is still `0.6.0` at this SHA; `release-check`
  correctly refuses it.
- **Not the TestPyPI publish or the install-test.** Neither has happened.
- **Not the demo.** It has never run and no post has ever reached Bluesky.
- **Not `release-check`'s network-failure path.** I verified the control mechanism on a
  reachable index; **I did not run the unresolvable-host breakage myself** — that one I take
  on the stream's evidence, and I say so rather than implying I ran it.

## 8 — EXECUTION THIS CLEARS

1. Bump to **0.6.1** + CHANGELOG/RELEASE_NOTES retitle.
2. **`make release-check` must pass** before the dispatch — it is now the instrument, not a
   memory.
3. TestPyPI dispatch, then install-test from the index on 3.14.
4. **Then** the tag. Irreversible. The operator's act.

SPARRING VERDICT — filed 2026-09-01, zeocore `b11fd89e`.
