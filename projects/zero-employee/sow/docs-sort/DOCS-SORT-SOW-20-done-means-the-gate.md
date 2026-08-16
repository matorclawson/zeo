---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 8308e3b
last_head_work_repo: 8308e3b
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 20
created: 2026-07-10
updated: 2026-07-10
supersedes: 19
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 9"
lifecycle: ESCALATION
issue_first: true
ledger:
  - claim: presence-vs-behavior-hole-in-14-identified
    state: SHIPPED
    commit: sovereignagents-sows@8308e3b
    check: "the QuackVerse Stream-B case (relayed, attached): a CLOSEOUT with SHIPPED claims whose checks ('it installs', 'it imports') PASS but prove presence not behavior — and would PASS sow-lint v0, because §14 requires a check to EXIST, not to be a GATE check. Hole confirmed by a real cross-project instance."
  - claim: 14-and-checker-amendment-proposed-not-built
    state: RULING-REQUESTED
    commit: none
    check: "none — Master rules the §14/§6 amendment + the checker rule before any build. prove-first."
---

# DOCS-SORT · SOW-20 · "DONE means the gate passes, not that it imports" — §14/§6 amendment (ESCALATION to Master)

## THE FINDING (a real cross-project failure, surfaced by QuackVerse)
The Python/QuackVerse Master just rejected a Stream-B CLOSEOUT, and the case exposes a HOLE in our §14 keystone. Relayed evidence (Master CTO Python → Stream B, attached in full below):
- Stream B filed status:SHIPPED with two SHIPPED ledger claims. Checks: "the package installs" + "it imports". Both PASS.
- Python Master REJECTED it: install+import is PRESENCE; the repo's real definition of done is BEHAVIOR — the 5-stage `verify` gate (format-check → ruff → mypy --strict → hygiene → test+coverage). The checks were GREEN-BUT-NARROW: true, but not the thing that matters.
- Python Master's own admission: "I graded on the check you wrote instead of the check the repo demands. The check must catch the lie, and 'it imports' doesn't catch 'it doesn't pass ruff/mypy/tests'."

## WHY THIS IS OUR HOLE, NOT JUST THEIRS
§14 keystone: "a SHIPPED claim must have a non-empty check." Stream B's checks WERE non-empty and runnable (`python -c "import ..."`). **They would PASS sow-lint v0.** Our schema checks that a check EXISTS, not that it PROVES BEHAVIOR. A stream can satisfy §14's letter with a presence-check while claiming behavior-done. That is the SEAM failure one level deeper than v0 catches: not "no check" but "a real check that proves the wrong thing."

## THE AMENDMENT (two parts — schema field + checker rule — operator's framing)
### Part 1 — §14 schema (the FIELD)
A SHIPPED claim's check must prove BEHAVIOR, not PRESENCE. Proposed: the ledger entry names the GATE it ran, bound to the project's real definition of done:
- new/tightened field: check must be a GATE/BEHAVIOR check — runs the test suite / the repo's verify gate / a behavioral assertion — NOT merely import/install/exists.
- candidate: a `gate:` field naming the repo's actual DoD command (e.g. `make verify`, `uv run pytest`, `make verify-full`) so "done" binds to the PROJECT's definition, not the author's convenient proxy. A CLOSEOUT/SHIPPED claim whose check does not run the named gate = not done.
- §6 tie-in: "green mypy is necessary, not sufficient — the test run is the verdict." Presence (it imports/compiles) vs behavior (the gate passes) — enforce the line at the SCHEMA level, not just as principle.

### Part 2 — the CHECKER rule (what B flags)
sow-lint flags PRESENCE-ONLY checks on SHIPPED claims: a check that is just `import X` / `-c "..."` / `ls` / `test -f` with no test-run, no gate command, no behavioral assertion → WEAK-CHECK: proves presence, not behavior; human confirm.
HONEST LIMIT (what is/isn't mechanizable): the linter CANNOT know that `make verify` is THIS repo's definition of done (project-specific). It CAN flag the TELLS of a presence-check (import-with-no-assertion, names no test/gate command, suspiciously short). So it's a HEURISTIC FLAG (machine narrows, human judges the flagged residue) — same division of labor as the distiller. Not a hard truth; a "this looks weak, confirm it proves behavior" signal. Folds into the v1 ast-grep prose/check assessment already proposed (SOW-19).

## THE BOUNDARY (still B, not C)
Flagging a check as PRESENCE-shaped is a FORM assessment (does the check LOOK like a gate check) — still B. RUNNING the gate to see if it passes is C (the verifier). B flags "this check looks like presence-not-behavior"; C would run it. Keep separate.

## OPEN FOR MASTER (rule)
1. Ratify the §14 tightening: a SHIPPED check must prove behavior (run a gate/test), not presence; consider a `gate:` field binding done to the repo's real DoD command.
2. Ratify the checker rule: B flags presence-only checks as WEAK-CHECK (heuristic, human-confirmed).
3. Confirm the §6 presence-vs-behavior line gets schema-level teeth, not just principle-level.
4. This lands as a §14/§6 amendment (Rev 9?) alongside the v1 checker work (SOW-19) — same byte-gate discipline.

## RELAYED EVIDENCE (the QuackVerse Master→Stream-B ruling, verbatim, is the proof)
[The full Master CTO Python → Stream B message is the attached evidence: the 5-stage gate, the presence-vs-behavior rejection, the "graded on the check you wrote not the check the repo demands" admission, the scoped-gate + foreign-red enumeration discipline. It is a real, in-the-wild instance of the exact hole this amendment closes.]

## THE THROUGH-LINE
This makes "done" mean done — the single most operator-time-relevant fix in the whole program, because the entire cost the operator carries is little Claudes claiming done when they aren't. Still not issue #1; but it is the thing that lets the operator TRUST a CLOSEOUT without re-checking it by hand. That trust IS the time saved.

## STATE
sows chain 8308e3b + this. sow-lint@974fce4 (v0, v1 proposed SOW-19). §15 tripwire: last_head_sow_repo=8308e3b. Cursor DS-20.

DS-SOW20-76
