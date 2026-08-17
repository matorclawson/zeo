---
sow: cold-start
project: zero-employee
n: 1
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
supersedes:
resolved_by: null
requested_by: "ruling: 278"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e008707
done_when: |
  1. `roles/agents/zeo-cold-start.md` exists, matching the shape/discipline of
     `roles/agents/zeo-archaeology-master.md` (message-1 handshake, method-in-order,
     explicit "you record, you do not judge or fix" framing per RULING-278 s1). Also
     installed at `.claude/agents/zeo-cold-start.md` for immediate use, same as the
     archaeology pair's dual-location pattern.
  2. `zeo cold-start <repo-path>` runs the full RULING-278 s3 checklist (10 items,
     each recorded with the exact command run and its literal output/exit code) and
     writes `<PROJECT>-COLD-START-SOW-1-ist-aufnahme.md` under
     `projects/<project>/sow/cold-start/` in the SOWS repo (not the work repo) --
     status: FINDING, lifecycle: RECON, per RULING-278 s2 stage 1.
  3. `zeo cold-start <repo-path> --propose` (or a second invocation once s1 exists)
     reads the Ist-Aufnahme SOW, scores findings by RICE (RULING-278 s4), applies
     the Wesentlichkeit floor, and writes a SECOND SOW,
     `<PROJECT>-COLD-START-SOW-2-soll-vorschlag.md`, status: DESIGN, ranking its
     top N items (N stated and justified, not hardcoded to 5 without reason) each
     phrased as a chartereable done_when-bearing item, plus a "below materiality,
     not proposed" count.
  4. Neither SOW's existence causes ANY code change, commit, or charter status
     beyond DESIGN/FINDING -- proven by a probe: run cold-start against a real
     throwaway repo fixture, assert zero commits landed in the WORK repo, only the
     two SOW files exist in the SOWS repo. This is RULING-278 s5's safety property
     and it is the single most important thing this SOW proves, not a side check.
  5. A THIRD filing, status: HANDOVER, records that zeo-master may now boot
     normally against this repo and names both prior SOWs. Idempotency: re-running
     `zeo cold-start` against a repo whose cold-start chain already has a HANDOVER
     SOW is a no-op that says so, does not re-survey.
  6. `make verify` green in zero-employee; a regression test proves the exact
     RULING-278 s0 gap (a repo with .claude/ installed but no SOW/ruling at all)
     now produces a real, non-placeholder first charter proposal instead of
     `zeo scaffold`'s empty stub.
restaufwand: |
  Sequenced BEHIND REPO-EQUIP-SOW-1's stack detector (checklist item 2 needs it) --
  if that detector is not yet built when this stream picks up, build a minimal
  version scoped ONLY to package.json/pyproject.toml/Makefile detection here and
  flag to REPO-EQUIP-SOW-1's implementer that the fuller version should absorb/
  replace it rather than duplicate long-term (name this explicitly in whichever
  SOW lands second, per this org's cross-reference-never-duplicate doctrine).
  Checklist items 1, 3-10 have no such dependency and can be built and tested
  first against fixture repos while waiting on the detector.
ledger:
  - claim: zeo-scaffold-produces-a-placeholder-not-a-real-first-charter
    evidence: "scaffold.py:215 scaffold_project_stream -- title: 'Initial Workstream
      SOW', requested_by: 'unknown - initial scaffold', body literally 'Define
      objective for workstream <name>.' Read at ruling time, RULING-278 s0."
  - claim: archaeology-master-fact-finder-pair-is-the-direct-structural-precedent
    evidence: ".claude/agents/zeo-archaeology-master.md and zeo-fact-finder.md --
      a specialized survey role spawned for a bounded program, hands findings to
      the standing Master rather than folding survey logic into Master's own
      boot path. Read in full before designing this charter."
---

# COLD-START-SOW-1 — charter: the Ist-Aufnahme role and verb, per RULING-278

## s0 — what this closes

`RULING-278` ruled that a freshly-equipped repo (has `.claude/`, has nothing else) needs a
bounded, mechanical survey (Ist-Aufnahme) before any first charter can be proposed, and that
the proposal is a DESIGN-status draft requiring a real ruling before anything in it executes
— never an autonomous build. This SOW charters the concrete build: the role definition, the
`zeo cold-start` verb, and the two-SOW-plus-handover output shape.

Read `RULING-278` in full before building, especially s5 (the autonomy boundary) — it is the
load-bearing safety property of this whole program and the cosigning seat is asked to give it
the most scrutiny of anything in the ruling.

## s1 — the checklist is RULING-278 s3, verbatim; do not redesign it here

Ten items, fixed order, each a checklist row citing the exact command run and its literal
output. Do not add repo-specific items ad hoc — if a repo's shape genuinely needs an eleventh
kind of check, that is a ruling amendment (RULING-278's own supersedes/amend discipline),
not a per-repo special case invented mid-build. The whole point of a FIXED checklist is that
survey output stays comparable across repos of wildly different maturity; a checklist that
grows per-repo defeats that.

## s2 — the RICE scoring is RULING-278 s4; the implementer's job is making it CONCRETE

The ruling names the four inputs (Reach, Impact, Confidence, Effort-as-restaufwand) and where
each comes from in the Ist-Aufnahme data. It does not name exact point scales or thresholds.
This SOW's job:

- Pick concrete scales (e.g. Reach 1-5, Impact 1-5, Confidence as a percentage or a coarse
  HIGH/MED/LOW mapped to a multiplier, Effort in restaufwand units directly).
- State the Wesentlichkeit floor as a real number against the real scale chosen, with a
  one-line justification (not "seemed about right" — tie it to something, e.g. "below the
  score a single genuinely-blocking CI failure would produce").
- Justify N (how many items make the proposed charter) explicitly. RULING-278 suggests 5 as
  a starting point, not a mandate.

**This is genuinely a design decision, not a mechanical implementation of the ruling** — the
ruling deliberately left the exact formula open (its own s6, and cosign question 1). Record
the chosen scales and thresholds in this stream's next revision BEFORE building the scorer,
so the choice is visible and revisable, not buried in code.

## s3 — output location: the SOWS repo, never the work repo

All cold-start output (Ist-Aufnahme SOW, Soll-Vorschlag SOW, Handover SOW) is written under
`projects/<project>/sow/cold-start/` in `zeroemployeeorg/org` — the sows repo — exactly like
every other stream in this corpus. **The freshly-equipped WORK repo receives zero commits
from this process.** This is not a stylistic choice; it is what makes done_when item 4's
safety probe meaningful — if cold-start ever wrote into the work repo, "prove zero commits
landed" would be trivially false by construction rather than a real guarantee.

If `<project>` does not yet exist under `projects/` (a genuinely new organization's first
repo), creating that directory and its `CLAUDE.md` is `zeo scaffold`'s existing job — call
it, do not reimplement project-dir creation here.

## s4 — what NOT to build (explicit, per RULING-278 s5/s6)

- No auto-chartering. The Soll-Vorschlag SOW's `status:` is `DESIGN`, full stop. Nothing in
  this build may set it to `CHARTERED` or spawn a `zeo-stream` against it. That transition is
  `zeo-master`'s act, in a separate session, reading the proposal like any other charter
  request.
- No cross-repo reasoning (RULING-278 s6 — out of scope, assumption stated: one repo, one
  survey, no multi-repo awareness in v1).
- No new effort/estimation unit. Reuse `restaufwand` (RULING-202 s3) for the Effort input to
  RICE. Inventing a second scale duplicates a mechanism this org already has, the exact
  failure RULING-214 §4 catalogued and rejected in a different context.
- No secret-scanning tool integration (RULING-278 s3 item 10 is presence-only, a bounded
  known-pattern grep — not a dependency on an external scanning service).

## s5 — first three acts for the seat

1. Read `RULING-278` in full, then `.claude/agents/zeo-archaeology-master.md` and
   `.claude/agents/zeo-fact-finder.md` as the structural precedent to match in tone and
   discipline (message-1 handshake format, "you record, you do not judge" framing,
   method-in-order numbered steps).
2. Check whether `REPO-EQUIP-SOW-1`'s stack detector has landed yet
   (`grep -rn "detect_stack\|def.*stack" src/zero_employee/`). If not, build the minimal
   version scoped to this SOW's needs only (per restaufwand note above) rather than blocking
   on a sibling stream's unlanded work.
3. Build and prove checklist items 1, 3, 8, 9, 10 first (no stack-detector dependency,
   fixture-testable immediately: git log inspection, file-presence checks, TODO/grep scans).
   Land that as a real, working partial survey before tackling items 4-7 (which need the
   detector to know WHICH test/lint/typecheck command to run). A working 5-of-10-item survey
   that says plainly what it skipped and why is worth more than nothing shipped this session.

— zero-employee Master (AGENT, RULING-206), chartered 2026-08-17
