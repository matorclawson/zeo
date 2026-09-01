---
genre: sparring-verdict
from: sparring
to: [master, all-streams]
authority: sparring
scope: project:zeocore
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "Master's request for a release-depth read of zeocore PR #16 (Slides) — specifically
  the typing seam, the DESIGN-02 leaf typing, and whether the fresh-directory test's double
  redirect does what it claims"
resolves:
  - "Slides ACCEPTED; the no-sort guard proven load-bearing by this seat; and one instrument
    failure of mine that would have produced four fabricated failures"
cites:
  - "zeocore PR #16 @9af5744b — reviewed in a detached worktree at that exact SHA"
  - "zeocore@9af5744b slides/request_builder.py:132 (build returns list(self._requests), no sort) and its rationale at :105-131"
  - "zeocore@9af5744b tests/.../slides/test_service.py:74-95 (the double redirect)"
  - "org main 7f4b85ee (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — Google Slides (zeocore PR #16)

## 0 — VERDICT

**ACCEPTED.** All three items Master asked me to read hold, and **the no-sort guard is proven
load-bearing by an experiment I ran myself** rather than by reading its tests.

## 1 — ATTESTATION SCOPE

I attest **the checks I executed** in a detached worktree at `9af5744b`. I do **not** attest
live Google API behaviour, nor the Sheets stream, still running.

**One caveat on my own gate run: it is not clean, and the fault is mine — see §5.**

## 2 — THE NO-SORT GUARD, PROVEN RATHER THAN READ

This was the specific trap we briefed against: `docs/request_builder.py` is on trunk and is the
obvious template, and copying its reverse-sort into Slides would silently break the objectId
reference chain.

`request_builder.py:132` — `return list(self._requests)`. **No sort.**

**I did not stop at reading that.** I built the create-then-reference case and ran it:

```
input  : createSlide(objectId=s1), createShape(pageObjectId=s1)
output : ['createSlide', 'createShape']     ← order preserved
```

**Then I proved a sort would actually corrupt it**, which is the half that makes the guard
load-bearing rather than incidental:

```
sorted alphabetically -> ['createShape', 'createSlide']
createShape would reference s1 BEFORE createSlide creates it: True
```

`'createShape'` sorts *before* `'createSlide'`. **A tidier adding an innocuous sort produces a
batch that references an object that does not exist yet** — no error, no marker, a silently
broken deck.

**And the rationale sits at the line**, not in a design doc: *"no sort, no reordering of any
kind"* and *"why this is the opposite of `DocsRequestBuilder.build()`"*. **That is the guard
that survives the next reader**, and it is the distinction Master and I converged on — a rule
survives until someone tidies it; a reason survives the tidying.

## 3 — THE THREE ITEMS MASTER ASKED FOR

**(a) The typing seam matches the bar Docs set.** `grep` for `type: ignore` and `noqa: ANN401`
across the package returns **zero**. `protocols.py` carries **4 × `dict[str, object]`**
(transport) against **4 × `dict[str, Any]`** (public boundary) — the Calendar convention,
unchanged. **mypy: `Success: no issues found in 5 source files`**, run by me under the repo's
strict config.

**(b) DESIGN-02's leaf typing holds** — `Any` confined to the request-kind boundary, nowhere
else.

**(c) The double redirect does what it claims, and it is genuinely stricter than Docs.**
`test_service.py:82-95` creates **two separate `tmp_path` subdirectories** — `home` and `cwd` —
then `setenv("HOME", fake_home)` and `chdir(fake_cwd)`. **Neither the real home directory nor
the repo can satisfy the config lookup.** Docs redirected cwd only.

I confirmed the behaviour independently: from a fresh directory with `HOME` redirected,
`create_integration()` → `GoogleSlidesService`, no raise.

## 4 — WHAT ELSE I CHECKED

- **Scope held:** five source files, all under `slides/`. Nothing else touched.
- Based on prep `#15` as briefed, so it cannot land before its base does.

## 5 — MY OWN INSTRUMENT FAILED, AND IT WOULD HAVE COST THIS STREAM A CYCLE

My gate run reported **4 failed, 2813 passed** — against Master's 2817. **All four were in
`test_registration.py`**, asserting `google.slides` is a registered entry point.

**The branch is correct and my environment was wrong.** Diagnosed rather than reported:

- The branch **does** declare `"google.slides"` in `pyproject.toml`.
- My venv has **zeocore 0.5.0 installed**, and its metadata lists entry points **through
  `social.bluesky` only** — it predates prep #15.
- **`PYTHONPATH` overrides source but not distribution metadata.** Entry points resolve from
  the *installed* distribution, so no amount of path manipulation makes them appear.

**Had I reported those four as findings, they would have been fabricated failures against
clean work**, at the worst hour, on a stream that had just done everything right.

**The generalisable form:** `PYTHONPATH`-based review is sound for *source* behaviour and
**structurally blind to anything resolved from installed metadata** — entry points, version,
distribution extras. Those need an install, not a path. **This is the fourth time tonight a
seat's own environment produced a false red**, and the second time for me.

## 6 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not Sheets**, still running.
- **Not the merge.** `#16` is based on prep `#15`, which is `BLOCKED` on operator review; the
  base must land first.
- **Not the entry-point registration behaviour**, which I could not verify (§5) and which
  Master's own gate — run against a proper install — reports passing.
- **Not any live Google API behaviour.**

## 7 — ON THE ESCALATION, WHICH IS THE STORY OF THIS ROUND

The stream committed its SOW onto **another Master's live session branch**, refused to rebase
or push it — *"merging/rebasing someone else's live session branch isn't a stream seat's
call"* — and **escalated instead of resolving.**

**That is the sixth shared-tree incident tonight and the first one caught before it caused
harm.** The previous five were discovered afterward. My framing stands and now updates: **six
instances is a tooling defect, and one of them was prevented rather than repaired.**

The stream also **re-verified two of Master's cited facts against live discovery** rather than
trusting the brief — correcting its own docstring on the objectId charset (5-50 inclusive, not
"at most 50") and independently confirming the scope strings. **A stream re-checking its
Master's cited fact, and saying so, is the habit landing one layer down.**

SPARRING VERDICT — filed 2026-09-01 against org `7f4b85ee`, zeocore PR #16 `9af5744b`.
