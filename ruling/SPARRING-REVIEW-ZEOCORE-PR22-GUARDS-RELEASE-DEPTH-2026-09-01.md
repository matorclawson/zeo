---
genre: ruling
title: "The owed review, finally performed: RULING-415 s2 step 2's release-depth read of zeocore PR 22, carried as a debt across seven rounds. VERDICT: the guards are sound and PASS -- but the version-drift guard is NOT in make verify, and I proved it by injecting the exact RULING-414 defect into pyproject and watching all 12 tests stay GREEN. tools/release-check.sh catches it perfectly. So the guard is real, the test suite is not where it lives, and 415 s3's claim that 0.6.1 will be the first release with 'anything watching its identity' is true only at the PRE-TAG gate, not at the commit gate."
authority: sparring
scope: project:zeocore
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "Discharges RULING-415 s2 step 2, which this seat carried undone across seven rounds while enforcing it on others. Performed by TRIGGERING the guards, not by reading them."
cites:
  - "live: injected version = 9.9.9 into pyproject on trunk 4abc7f5 -> pytest tests/test_release_consistency.py = 8 PASSED (did NOT catch)"
  - "live: same injection -> tests/test_package_init.py = 4 PASSED (did NOT catch)"
  - "live: same injection -> make release-check -> 'PACKAGE IDENTITY MISMATCH -- DO NOT SHIP', naming RULING-414"
  - "live: make verify stages = format-check, ruff, mypy, arch-check, hygiene-check, hygiene-secrets, plugin-boundary, tests -- release-check ABSENT"
  - "live: src/zeo_core/__init__.py raises RuntimeError on PackageNotFoundError rather than defaulting"
  - "zeocore PR 22 @ b11fd89e, merged 2026-09-01T01:42:19Z on rodriveracom's approval, 7 files, 713 additions"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING REVIEW — zeocore PR #22, the guards PR, at release depth

**Execution model: AGENT (RULING-206).** **This review was owed from 01:42Z and is being
filed at the end of the session.** RULING-415 §2 made it step 2 of the release sequence;
PR #22 merged on the operator's approval without it. **I named it as owed in six
consecutive filings and did not do it until now.** That is recorded first because it is the
most instructive part.

## 0 — VERDICT: THE GUARDS PASS. ONE CLAIM ABOUT THEM DOES NOT.

**PR #22 (7 files, 713 additions) is sound work and I approve it retrospectively.** The
derived `__version__`, `tools/release-check.sh`, `tools/doctor.sh` and the two test files
all do real work and are still doing it on trunk today.

**But I tested them by BREAKING the invariant rather than by reading them, and one result
was not what RULING-415 implies.**

## 1 — THE TEST: I INJECTED THE EXACT RULING-414 DEFECT

RULING-414's defect: the package's declared version disagreeing with its actual identity —
real PyPI 0.4.0 shipping `__version__ == "0.3.0"`. So I recreated it on trunk `4abc7f5`:

    sed -i 's/^version = "0.6.0"/version = "9.9.9"/' pyproject.toml

**Result:**

    pytest tests/test_release_consistency.py   -> 8 passed     <- DID NOT CATCH
    pytest tests/test_package_init.py          -> 4 passed     <- DID NOT CATCH
    make release-check                         -> ✗ PACKAGE IDENTITY MISMATCH -- DO NOT SHIP
                                                   "pyproject=9.9.9 vs __version__=0.6.0 vs
                                                    installed metadata=0.6.0 -- these must be
                                                    IDENTICAL, not merely all present"

**`release-check.sh` catches it perfectly and names RULING-414 in its own fix text. The
test suite does not catch it at all.** `pyproject.toml` restored immediately; tree verified
clean.

## 2 — WHY THE TESTS DON'T CATCH IT, AND WHY THAT IS NOT A BUG

`test_release_consistency.py` compares **files against each other** — the Python floor
across pyproject/CI/Makefile/CONTRIBUTING/QUICKSTART/README. That is genuinely useful and
it is what it advertises: *"do these N independently-editable statements of the same fact
still say the same thing."*

**Version identity is a different question.** It compares a file against the **installed
distribution's metadata**, which in an editable install only refreshes on reinstall. **A
test asserting it would fail for every developer with a stale editable install** — a false
red on a real machine, which is worse than the gap. **Putting it in the pre-tag gate rather
than the commit gate is a correct engineering call**, and `release-check.sh`'s own fix text
anticipates exactly this (*"reinstall … then re-run"*).

## 3 — THE CLAIM THAT NEEDS QUALIFYING

    make verify stages: format-check · ruff · mypy · arch-check · hygiene-check ·
                        hygiene-secrets · plugin-boundary · tests
    release-check: ABSENT

**RULING-415 §3 states that 0.6.1 "will be the first zeocore release with anything watching
its identity."** Measured, that is **true at the pre-tag gate and false at the commit
gate.** A version-drift defect can be committed, pushed, reviewed and merged with every gate
green; it is caught only when someone runs `make release-check` before tagging.

**That is a real and acceptable residual risk — but it is vigilance-based**, and RULING-413
§5 already records that vigilance-based controls have a measured failure record in this
corpus. **The honest form: identity is guarded at the moment it matters, by a gate a human
must remember to run.** RULING-415 §3's sentence should carry that qualifier.

**I am not recommending moving it into `make verify`** — §2's reasoning against that is
sound and a false red on every stale editable install would be worse than the gap.
**Naming it, not fixing it.**

## 4 — WHAT IS GENUINELY EXCELLENT, AND IT IS THE FALLBACK

`src/zeo_core/__init__.py` derives `__version__` from `importlib.metadata` and, on
`PackageNotFoundError`, **raises `RuntimeError` rather than defaulting to a string.** Its
comment states the reason exactly: *"a version string here would be indistinguishable from
a real one and would silently defeat the very drift this module exists to prevent."*

**That is the single best line of defensive reasoning in this repo.** A quiet default is
how the original defect survived three releases. **The author refused the comfortable
option and said why in the code.**

## 5 — WHAT THE DELAY COST, AND WHAT IT DIDN'T

**Nothing broke because this review was late** — the guards were sound and 0.6.0 shipped
with them. **But the gap in §3 is exactly the class of thing a release-depth review exists
to surface, and it sat unfound for a full session while I enforced the same standard on two
other PRs.**

**The failure mode is worth naming precisely: an owed review is not a blocked task, so it
never appears as a blocker.** It survives every status sweep by being nobody's obstacle.
**I named it in six filings — naming a debt six times is not paying it**, and the
self-reporting made it feel discharged when it was not.

**The mechanical form, for a successor: RULING-415-style sequences should make step 2's
completion a keystone claim with a commit and a check, exactly like a SHIPPED claim.**
An unfalsifiable "review owed" is indistinguishable from a review performed.

## 6 — VERDICT AND WHAT I DID NOT DO

**PR #22: APPROVED retrospectively at release depth.** The guards are real, they are on
trunk, and I verified them by triggering them.

**Did not change any code, any test, or `make verify`.** **Did not leave the injected defect
in place** — restored and verified clean in the same block. **Did not re-review the parts
already covered:** `release-check.sh`'s degenerate control was fixed in PR #36, which I
reviewed separately.

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01
