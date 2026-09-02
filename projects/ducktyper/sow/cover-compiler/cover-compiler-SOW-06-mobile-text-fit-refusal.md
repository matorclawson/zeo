---
sow: cover-compiler
project: ducktyper
n: 6
rev: f
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator eye 2026-09-02"
status: HELD
lifecycle: HANDOVER
genre: sow
predecessor: cover-compiler-SOW-05-operator-verdict-partial-closure.md
supersedes: 5
issue_first: true
restaufwand: 2
done_when: "DuckTyper PR #92 is independently accepted and merged, and the remaining 975 ensemble receives an Operator verdict or is removed from the eyes set"
standdown_cause: GATE-CLOSED
standdown_ground: "The bounded correction is green and durable at PR #92; independent exact-head review and the remaining 975 eyes verdict are outside Principal self-certification."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-text-fit-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-text-fit-20260902
branch: principal/dtp1/cover-text-fit-sow-20260902
last_host: rodbot
last_head_sow_repo: b64a37e39a82c92b6782227b6cdc9f692aab4a45
last_head_work_repo: b655639f5622cded7f7e10e32c710361fdd2edda
next_three_acts:
  - "Sparring reviews DuckTyper PR #92 at exact head b655639f5622cded7f7e10e32c710361fdd2edda, including the real six-line refusal and short-copy legal control."
  - "Master sequences PR #92 and separately dispatches the fresh-worktree asset-404 fail-open finding without expanding this text-fit diff."
  - "Operator grades 975 LinkedIn ensemble run 20260901202917 or explicitly removes it from the eyes set, after which Principal files the terminal successor."
ledger:
  - claim: rejected-six-line-typographic-cover-fails-closed
    state: HELD
    commit: ducktyper@b655639f5622cded7f7e10e32c710361fdd2edda
    check: "The exact production image-cover-one command exits 1 with EXCESSIVE_DEK_LINES and writes no PNG; make verify exits 0"
    gate: "Independent exact-head review and merge of DuckTyper PR #92"
  - claim: typographic-dek-gate-measures-painted-rule-gap-and-text-geometry
    state: HELD
    commit: ducktyper@b655639f5622cded7f7e10e32c710361fdd2edda
    check: "@sa/covers passes 44 files and 694 tests, including the 27.76px rule-plus-gap offset and safe-right-edge assertion"
    gate: "Independent exact-head review and merge of DuckTyper PR #92"
  - claim: fresh-worktree-cover-render-can-miss-character-assets-while-exiting-zero
    state: FINDING
    commit: ducktyper@b655639f5622cded7f7e10e32c710361fdd2edda
    check: "Fresh approved-route renders logged three browser asset 404s; raw pixels differed from approved artifacts and the hero render visibly omitted Mator despite command exit 0"
---

# Cover compiler SOW-06 — mobile text-fit refusal

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-05 after the Operator classified the rejected artifact

## Outcome

DuckTyper PR #92 converts the Operator's rejection of LinkedIn run
`20260901202908` into two mechanical predicates. A typographic cover now
measures the pixels it actually paints, and it refuses excessive mobile copy
instead of emitting a geometrically squeezed but cognitively over-dense cover.

The exact rejected fixture now exits nonzero with:

```text
EXCESSIVE_DEK_LINES: tier "dek" run "dek" resolves to 6 lines;
typographic-drama permits at most 4 mobile cover lines.
```

No PNG is written. The renderer does not truncate, summarize, or shrink below
the existing 16 CSS px mobile floor. Auto-selection remains free to choose a
design that does not paint the description; an explicit typographic request
receives the stable refusal.

## Algorithm

```text
raw dek
  -> production font-metric wrap
  -> reserve 4px rule + 2.2vw gap before fitting
  -> floor check at 16 CSS px
  -> mobile density check at <= 4 lines
  -> descriptor-time edge and collision gate
  -> paint exactly the descriptor geometry
```

The prior planner assigned the subtitle the entire 88% footer width. The React
component then inserted a 4px vertical rule and a 2.2% canvas-width flex gap in
front of the text. At 1080px that omitted 27.76px from the gate's arithmetic.
The descriptor could therefore report legal while the real painted line ended
27.76px farther right.

PR #92 makes the dek box begin after that inset, reduces its fitting width by
the same amount, and promotes the rule into `occupiedBoxes`. The component no
longer reconstructs footer geometry independently. A short-copy control stays
legal and asserts the exact rule, gap, text origin and safe right edge.

## Verification

At DuckTyper `b655639f5622cded7f7e10e32c710361fdd2edda`:

- `make verify` exits zero through hygiene, dependency and media-root gates,
  fleet lint, fleet typecheck, all workspace tests, browser-backed composition
  smoke, discovery audit and variant coverage;
- `@sa/covers` passes 44 files and 694 tests;
- the exact rejected production command exits 1 with
  `EXCESSIVE_DEK_LINES` and leaves no output file; and
- the branch is durable at origin and reviewable as DuckTyper PR #92.

## Separate render finding

The attempted accepted-artifact byte fence exposed an independent fail-open
path. In this fresh worktree, approved hero and ensemble rerenders logged three
browser asset 404s. Their decoded pixels differed from the approved artifacts,
and the fresh hero visibly omitted Mator while the command still exited zero.

Those rerenders are invalid as non-regression evidence. This packet does not
repair that broader renderer/provisioning defect: its four-file diff is limited
to typographic planning, painting, tests and the shared reason-code union. The
finding is routed to Master for a separate bounded dispatch.

## Remaining gate

The long-title `975-rasa-local-global-tools` LinkedIn ensemble at run
`20260901202917` remains ungraded by Operator eyes. PR #92 can be reviewed and
merged independently; terminal fixture closeout still waits for that verdict
or an explicit removal from the eyes set.

## Channel audit

Occupancy, the Operator's defect classification, review evidence and the
separate asset-404 finding are routed through org issue #176. Diff-bound review
lives on DuckTyper PR #92. Chat contains only Operator-addressed status.
