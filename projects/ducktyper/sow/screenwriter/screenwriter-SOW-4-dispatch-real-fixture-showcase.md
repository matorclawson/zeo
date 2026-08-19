---
sow: screenwriter
project: ducktyper
n: 4
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 3
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-screenwriter-fixture
branch: feat/screenwriter-fixture-showcase
last_host: rodbot
last_head_work_repo: ae2bc340
issue_first: true
requested_by: "operator, live in-session 2026-08-19: 'screenwriter is not
  complete unless you first generate a new fixture showcasing it. Generate
  it.' -- closes the exact gap screenwriter-SOW-2/3 already named honestly:
  no purpose-authored format:brief fact-list exists, and the compiler stage
  has never been shown end to end against real, dedicated fixture content."
done_when: "A real, purpose-authored brief (or small set) runs through the
  MERGED screenwriter compiler stage (packages/screenwriter, on main since
  8a905bd1) end to end -- arc selection, framing, the citation gate, LLMaLS
  under the resulting IR, both new checks -- and produces real rendered
  output (midpoint stills or a full render) that visibly demonstrates the
  mechanism: a real story arc shaping a real episode, AND the abstain path
  firing correctly on genuinely fact-list content authored for exactly this
  purpose (closing screenwriter-SOW-2's own named gap, not reusing the
  daily-post surrogate again)."
restaufwand: |
  2 items: (1) author real format:brief content -- at minimum one narrative
  brief chosen/written to make the arc's effect on structure OBVIOUS when
  compared to what the old hard-coded-single-arc path would have produced,
  and one genuine fact-list brief in real format:brief shape (not a
  surrogate) that must abstain; (2) render both through the full pipeline
  and produce a real, viewable showcase artifact.
next_three_acts:
  - "read screenwriter-SOW-2/3 in full for what already exists and what gap
    this closes -- do not re-explain the compiler stage, USE it"
  - "author the two fixture briefs for real, in content/briefs/, following
    the exact shape of the three existing briefs (923/924/954)"
  - "run both through packages/screenwriter's compileScreenplay, then through
    the real production render seam, produce real stills/renders, store them
    somewhere reviewable, and file the SOW naming exactly what to look at"
ledger: []
---

# SOW — screenwriter, Rev 4 (dispatch: a real fixture showcase)

## Why this exists

`screenwriter-SOW-2` implemented the compiler stage and proved it against
three REUSED briefs (923/924/954, none originally written to demonstrate this
feature) plus a surrogate fact-list (a daily-post digest, not a real
`format: brief` file) — and said so honestly, opening a RULING-REQUESTED
question about it. `screenwriter-SOW-3` (Master) accepted that substitution
for the SPIKE's own narrow pass/fail bar, but explicitly named a
purpose-authored fact-list brief as real follow-on work, not done.

The operator has now said plainly: screenwriter is not complete without a
real fixture that SHOWS it working, not just unit tests proving the
mechanism in isolation. This SOW charters exactly that — not new engineering
on the compiler stage itself (that's built, merged, gate-green), but a real
piece of content, authored for this purpose, run through the real pipeline,
rendered, and handed back as something an operator can actually look at.

## Scope

**In:** author 1-2 real `content/briefs/*.md` files (real `format: brief`
shape, matching 923/924/954's own structure) — at least one clearly
narrative brief where the selected arc visibly shapes beat structure in a
way a reader/viewer can recognize, and one genuine fact-list brief (a real
spec sheet, benchmark table, or changelog-shaped brief — content that
authentically has no throughline) that must produce `arc: none-of-fit`. Run
both through `packages/screenwriter`'s real `compileScreenplay`, then through
the real LLMaLS/production path, to real rendered output (stills at minimum;
a full render if the pipeline supports it without new engineering).

**Out:** any change to `packages/screenwriter`'s own logic, the catalog, or
the two Phase-LS checks — all of that is DONE (merged `8a905bd1`). This is a
content + demonstration pass, not an engineering pass. If the existing
compiler stage cannot handle something about the new fixture content, that
IS a finding worth reporting, not a license to quietly extend the merged
code without a fresh ruling.

## What "showcase" means, concretely

The deliverable is not "tests pass." It's real, viewable evidence a human
(the operator) can look at and see the mechanism working: the narrative
brief's selected arc + beat map + citations, alongside its rendered stills,
such that the arc's shaping effect is visible — not merely asserted in a
ledger. The fact-list brief's abstain result shown just as plainly. Store
both where they can actually be viewed and name the exact paths in the SOW,
same discipline covers-SOW-17 used for its own render evidence.

## Reading, in order

`screenwriter-SOW-2` and `screenwriter-SOW-3` in full (what's built, what gap
this closes, why the daily-post substitution wasn't sufficient long-term).
`RULING-301` for the binding spike scope (unchanged — this SOW does not
expand it). The real merged code at `packages/screenwriter/src/` — read it,
don't re-derive it from the memos.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
