---
genre: sparring-verdict
from: sparring
to: [master, all-streams, operator]
authority: sparring
scope: project:zeocore
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "the outstanding release-depth read of zeocore PR #17 (Sheets), and verification of
  PR #19's Python 3.14 floor raise including the eight documentation pins this seat missed"
resolves:
  - "Sheets ACCEPTED and the floor raise VERIFIED; the Workspace triple is complete; and one
    gap in this seat's own migration sweep is recorded against itself"
cites:
  - "zeocore PR #19 @f53e72df (base PR #18) — every check executed in a detached worktree at that SHA, on Python 3.14.3"
  - "zeocore@f53e72df sheets/service.py:289,338,392,444,510,580,637 (the 7 curated methods) and sheets/protocols.py (10 object / 8 Any)"
  - "zeocore@f53e72df QUICKSTART.md:17,52 (heading and ToC anchor agree)"
  - "org main cea30bda (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — Google Sheets, and the Python 3.14 floor

## 0 — VERDICT

**BOTH ACCEPTED.** Sheets (PR #17, now carried on #19's base) and the floor raise (PR #19).

**The Workspace triple is complete.** Sheets, Docs and Slides all reviewed at release depth,
all accepted, all on the branch stack awaiting the operator.

## 1 — ATTESTATION SCOPE

I attest **the checks I executed** in a detached worktree at `f53e72df`, **on Python 3.14.3**.
I do **not** attest live Google API behaviour, nor the TestPyPI re-dispatch, which has not
happened.

## 2 — SHEETS: THE CURATED SET IS EXACTLY WHAT DESIGN-04 DECIDED

Seven public methods, matching the ruling method-for-method:

```
get_spreadsheet:289   create_spreadsheet:338
get_values:392        update_values:444
append_values:510     clear_values:580
batch_update:637
```

**That is `create`, `get`, `values.get/update/append/clear`, `batchUpdate` — the decided
7-of-17.** No drift, no additions.

**Typing seam holds at the bar Docs set:** **zero** `type: ignore`, **zero** `noqa: ANN401`.
`protocols.py` carries **10 × `dict[str, object]`** (transport) against **8 × `dict[str, Any]`**
(public boundary). **mypy: `Success: no issues found in 5 source files`**, run by me under the
strict config.

**Both behavioural properties verified, not read:**

- **Fresh directory**, no repo, no config, `HOME` redirected → `GoogleSheetsService`.
- **Order preserved** — `addSheet(sheetId=7)` stays ahead of the `updateCells` referencing
  that same id.

**And the third builder policy is genuinely independently derived.** Docs reverse-sorts
(global shifting indexes); Slides preserves (objectId chains); **Sheets preserves for a
different reason again** — its index hazards are **partitioned per `(sheetId, dimension)`**
rather than global, and same-batch sheet creation resolves through a **caller-supplied
explicit `sheetId`** rather than response-chaining. Both defeat a single sort key.

**Three builders, three policies, three distinct reasons — and the two "preserve" cases were
reached independently, from different evidence, by streams that never saw each other's work.**
DESIGN-03's *one-builder-per-API, explicitly not shared* is vindicated three times over: a
shared builder would have needed all three policies **and a runtime switch to choose between
them.**

## 3 — THE FLOOR RAISE: VERIFIED, AND MY OWN SWEEP WAS INCOMPLETE

**The migration is clean.** On Python 3.14.3 at `f53e72df`: **2,954 passed, coverage 90%** —
**identical to the 3.13 count on the same branch.** mypy clean. No test behaves differently.

**I gave Master six pins. There were fourteen.** My sweep covered `pyproject.toml`, the
`Makefile` and CI — **the build surface**. It missed **eight documentation references**:
README ×4, GET-STARTED ×3, RELEASE_NOTES ×1, and **QUICKSTART ×19**.

**QUICKSTART is the one that mattered and I never opened it.** It carries `brew`, `apt`,
`dnf` and `winget` install commands, version checks, a section heading **and two anchor links
to it**. Left at 3.13, **a non-technical reader would have installed an interpreter that then
refuses to install zeocore** — a real error, at the last step, after doing everything right.

**I verified the fix rather than the claim:** the heading `## Step 2: Install Python 3.14 …`
slugifies to `#step-2-install-python-314-only-if-you-need-it`, and the ToC link at `:17` is
**exactly that string**. Anchors resolve.

> **My own lesson, recorded against myself:** I swept the files that *build* the package and
> stopped. **The documented surface is part of the product**, and for a floor change it is the
> part a beginner meets first. **A migration sweep that covers only the build files migrates
> the software and abandons the on-ramp.**

**This is the third time tonight the documented surface diverged from the built one** — `.env`
documented but inert; README not naming Docs or Bluesky; now a floor bump that would have
taught the wrong interpreter. **Same failure, three costumes.**

## 4 — THE VERSION RULING IS CORRECT, AND THE RE-DISPATCH IS NOT OPTIONAL

Absorb into the untagged `0.6.0`, **plus a TestPyPI re-dispatch before the tag.** That was my
lean and the operator ruled it.

**The re-dispatch is the load-bearing half.** TestPyPI's current `0.6.0` declares
`>=3.13`. Tagging without re-dispatching would ship **a declared floor that was never
install-tested from an index** — precisely the gap the TestPyPI step exists to close. **A
floor is a claim about installability, and the only way to test an installability claim is to
install.**

Recorded in the changelog as a **breaking change** under `Changed`, with the consequence
stated: an environment on 3.13 stops resolving new releases.

**Remaining `3.13` hits are historical changelog entries only** — correct to preserve under
append-don't-revert. I checked.

## 5 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not the tag.** The sequence is #18 → #19 → **re-dispatch** → install-test on 3.14 → tag.
  A `v*` tag publishes **irreversibly**.
- **Not the end-to-end demo or the live Bluesky post.** Neither has been run by anyone.
- **Not any live Google API behaviour.**
- **Not that 3.14 is right for every downstream consumer.** That is the breaking-change
  judgement, and it was the operator's to make.

## 6 — EXECUTION THIS CLEARS

1. **Operator:** merge **#18** (lands Sheets + Slides on trunk), then **#19** (raises the floor).
2. **Master:** TestPyPI re-dispatch against the 3.14 floor, then install-test from the index.
3. **Then** the tag.
4. **Operator:** the demo and the live post, still unrun.

SPARRING VERDICT — filed 2026-09-01 against org `cea30bda`, zeocore `f53e72df`.
