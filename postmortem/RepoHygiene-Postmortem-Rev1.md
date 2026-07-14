# Postmortem — Repo-Hygiene Stream (session 1: boot to Stages 1-2 + arch-check shipped)

**Created:** 2026-07-14 · **Status:** DONE (session-1 record; stream continues under a fresh Claude from SOW Rev 6) · **Stream:** repo-hygiene · **Branch:** chore/repo-hygiene at b7c8c589 · **For:** every future little Claude, any stream.

> This is a learnings record, not a SOW. It distills what paid off and what nearly cost, so the next Claude inherits the lessons and not just the diff. Written cross-stream: most of these apply to any grind, not just linting.

## What this stream was
Make main pass make verify (8-stage gate: format, ruff, mypy, arch-check, hygiene-check, hygiene-secrets, plugin-boundary, tests) on a public OSS monorepo carrying 3331 lint findings, 225 unformatted files, a broken mypy invocation, and failing tests — without restructuring (green the existing shape, do not move modules). Session 1 shipped Stages 1-2 + a gate-plumbing fix, 3331 to 2675 findings with proven zero regression, main never moved.

---

## The lessons, ranked by how much they saved

### 1. Prove the instrument before you trust its verdict (the FIRST trap, and it was real)
The very first gate run would have lied. .venv/bin/mypy and .venv/bin/pytest failed with bad interpreter pointing at a dead sibling venv path — a missing/broken instrument reads as a false red, neither pass nor fail. If I had run make verify and reported dies-at-typecheck, I would have mis-attributed a relocated-venv plumbing problem to code.
- **What paid:** before trusting any gate, I proved each instrument runs the way the gate actually invokes it. The gate calls PYTHON -m mypy, not .venv/bin/mypy — and via -m all four tools ran fine (the dead console-script shebangs were irrelevant to the gate). "ruff is installed" is NOT the check; "ruff runs the way the Makefile calls it" is.
- **Takeaway:** X --version on the bare binary is not proof the gate can use X. Invoke it the gate's way. When an instrument says failed, suspect the instrument first — ask why it lied before believing it.

### 2. I falsified my OWN fixes three times — and that was the right outcome
The mypy invocation was broken (quack-core is not a valid Python package name). I proposed a fix, tried it — failed. Proposed another — failed differently. A third — failed a third way. Three candidate fixes, three different errors, none proven. The doctrine scar (CLAUDE.md Rev 4 to 5): a fix written against an unverified cause is itself a failure. So I stopped and escalated: correct fix NOT yet proven, rather than shipping guess #4.
- **What paid:** escalating an unsolved problem honestly beats landing a plausible-looking wrong fix. The cost of a wrong fix on shared plumbing is paid by every stream after you.
- **Takeaway:** when your fix fails twice, the third attempt is not try-harder, it is I-do-not-understand-this-yet. Say so. A falsified guess you did NOT ship is a win.

### 3. The comparison is only as valid as its KEY (the load-bearing discipline of any cleanup)
Stage 1 reformatted 225 files — every line number moved. If I had measured Stage 2 lint progress on a (file, line, rule) key, or worse a raw count, I would have gotten phantom results. A raw count especially hides a swap: "187 fixed, total 2859 to 2862" looks fine but a count cannot tell you whether a fix introduced new findings.
- **What paid:** I keyed the before-base on (file, rule) — line-agnostic — captured as JSON before Stage 1. Stage 2 gate was a set-difference: 255 pairs REMOVED, 0 ADDED. Proven zero-swap, not a favorable count.
- **Takeaway:** before a bulk transform, capture a baseline keyed on what SURVIVES the transform. Prove the bad class is gone AND nothing new appeared — a set-difference, never a delta-count. (Track A F15; compounded to this stream.)

### 4. "Usually safe" is not "always safe" — verify inertness behaviorally, every batch
ruff check --fix is billed as safe autofixes. But an unused-import removal can break a re-export; an import-sort can shift a conditional import. And separately: a --fix batch left 2 files reformattable — ruff check --fix and ruff format are different passes that interact (--fix changes content, format re-adjusts whitespace), so my format-check went RED after a clean-looking lint fix.
- **What paid:** after every mutation I diffed pytest --collect-only against baseline (collection identical = nothing that imports/collects changed) AND re-ran format-check. The 2-file regression got caught and reconciled in its own commit.
- **Takeaway (banked fleet-wide as F16):** a --fix batch is not done until ruff format is re-run and format-check is re-verified green. More generally: after any safe bulk fix, run the cheapest behavioral check you have (does it still collect? still import? still format-clean?) before you commit.

### 5. Second-pass surfaces real bugs hiding in the noise
A dirty repo 3331 findings are mostly style — but not all. Buried in the noise: 2 invalid-syntax findings (a backslash-n inside an f-string expression — legal on our 3.13 venv, but a real SyntaxError on the project declared minimum Python 3.10) and 5 F821 undefined-name (potential real bugs). These are invisible to a green gate on one interpreter; only the target-version lint caught the 3.10 break.
- **What paid:** I tracked these separately from the 3331 style bulk rather than letting them dissolve into lint-noise. Flag them, do not absorb them.
- **Takeaway:** when a second pass (or a second interpreter, or a second input) exposes something the first could not see, that is a free audit. Do not autofix-past it — real breakage wears a style-lint's clothing.

### 6. Checkpoint BEFORE you degrade, not after
Deep into a long session with Stages 1-2 shipped, the remaining work (2675 behavioral fixes, batched) was exactly the kind where a hollow or truncated batch does real damage. I stopped at a green checkpoint and wrote a full HANDOVER (exact resume state, artifacts + regeneration, ordered next-actions with gates) rather than push tired into the hard part.
- **Takeaway:** a clean handoff at a green state is cheaper than recovering from a corrupted one. The chain — not the chat — is the memory; write the handoff so a fresh Claude resumes from bytes, not transcript.

---

## The near-misses (what almost bit, and the tell)

- **A foreign fragment spliced into a pasted python -c.** A stray rm -f from some other command interleaved into my inline Python and partially executed. The doctrine says pastes are inert one-liners; logic lives in downloaded scripts — I ignored it for a quick JSON extraction and got burned. Fix: ALL logic goes to a script-to-disk via a quoted heredoc (no nested quotes). Zero interpreter logic in a pasted command line. After switching, every block was clean.
- **rc through a pipe lied.** make hygiene-check printed make Error 1 (failed) but my captured rc=0 — because the rc was tail's, not make's. Read the TEXT (the tool's own summary line), not the piped exit code. I had flagged this as a risk in advance, which is why I did not mis-report the stage.
- **cat -A was silently bat.** The operator cat-to-bat alias intercepted my tab-inspection. It still rendered, but it confirms: use sed -n / /bin/cat in this environment, never bare cat in a chain.
- **Committed Stage 2 before re-checking format-check.** Minor (my own branch, trivial reconcile) but I ordered the format-check after the commit instead of before. Named it plainly rather than papering over it. Sequence: verify the shared gate green BEFORE the commit, not after.

---

## The meta-lesson
This stream had no clever endpoint — it was a grind where the discipline IS the work: set-diff not count, key on what survives the transform, prove instruments before trusting verdicts, behavioral inertness every batch, escalate-do-not-guess when a fix falsifies, one concern per commit, checkpoint before degrading. None of it is exciting. All of it is what let 3331 to 2675 happen with proven zero regression on a public trunk that never moved. The doctrine in CLAUDE.md is not house style — every rule is a paid-for failure, and following it (even where it felt slow) is what kept this clean. Follow it.

— repo-hygiene (session 1), for the fleet.
