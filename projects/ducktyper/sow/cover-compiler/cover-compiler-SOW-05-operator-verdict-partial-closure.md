---
sow: cover-compiler
project: ducktyper
n: 5
rev: e
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator eye 2026-09-02"
status: HELD
lifecycle: HANDOVER
genre: sow
predecessor: cover-compiler-SOW-04-branded-publication-substrate.md
supersedes: 4
issue_first: true
restaufwand: 2
done_when: "The rejected 20260901202908 artifact has a named visible failure class and the ungraded 975 ensemble has an Operator verdict or is explicitly removed from the eyes set"
standdown_cause: GATE-CLOSED
standdown_ground: "Operator accepted five named artifacts, rejected 20260901202908 without a visible defect class, and did not grade 20260901202917; neither a bounded correction nor full closeout is authorized yet."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-operator-verdict-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-cover-operator-verdict-recon-20260902
branch: principal/dtp1/cover-operator-verdict-sow-20260902
last_host: rodbot
last_head_sow_repo: 271f1ce081d1216983bcff971d445aaf42055caf
last_head_work_repo: 90b554c5edb900e63aca496e68018f99435adc81
next_three_acts:
  - "Operator names the visible failure class for rejected LinkedIn run 20260901202908."
  - "Operator grades 975 LinkedIn ensemble run 20260901202917 or explicitly removes it from the eyes set."
  - "Principal then authors exactly one bounded correction packet or a terminal successor from those verdicts."
ledger:
  - claim: five-named-cover-artifacts-are-mobile-approved
    state: FINDING
    commit: ducktyper@90b554c5edb900e63aca496e68018f99435adc81
    check: "none — Operator eyes approved LinkedIn 20260901133712, 20260901202859, 20260901202903 and 20260901202906 plus Instagram 20260901202912"
  - claim: linkedin-20260901202908-is-rejected-without-a-defect-class
    state: FINDING
    commit: ducktyper@90b554c5edb900e63aca496e68018f99435adc81
    check: "none — Operator rejection is the perceptual verdict; no causal defect class was supplied"
  - claim: linkedin-975-ensemble-20260901202917-remains-ungraded
    state: FINDING
    commit: ducktyper@90b554c5edb900e63aca496e68018f99435adc81
    check: "none — the artifact exists, but only Operator eyes can supply the missing perceptual verdict"
---

# Cover compiler SOW-05 — Operator verdict partial closure

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-04 after publication substrate and containment reached trunk

## Outcome

The Operator's mobile-publishability verdict closes five fixture artifacts and
rejects one. Accepted artifacts are frozen: a later packet must not reopen or
regress them while correcting the rejected cell.

| Target | Source | Run | Operator verdict |
|---|---|---:|---|
| LinkedIn carousel | `001-memory-architecture` | `20260901133712` | PASS |
| LinkedIn carousel | `001-memory-architecture` | `20260901202859` | PASS |
| LinkedIn carousel | `001-memory-architecture` | `20260901202903` | PASS; visually equivalent to `20260901202859` |
| LinkedIn carousel | `001-memory-architecture` | `20260901202906` | PASS |
| LinkedIn carousel | `001-memory-architecture` | `20260901202908` | REJECT |
| Instagram story | `001-memory-architecture` | `20260901202912` | PASS |

The two visually equivalent LinkedIn runs are not evidence of an additional
failure. Formal fixture grading already established that auto-selection and
explicit `hero-spotlight` resolve to byte-identical output for this source.

## Algorithmic disposition

The verdict is normalized through a fail-closed state machine:

```text
PASS
  -> freeze exact artifact identity
  -> add to non-regression set

REJECT + named visible failure class
  -> derive one bounded correction predicate
  -> preserve every frozen PASS
  -> render and return to Operator eyes

REJECT + no failure class
  -> record rejection
  -> forbid causal inference from layout bytes
  -> HELD pending Operator classification
```

Run `20260901202908` has a valid sidecar and identifies a 1080 by 1080
typographic layout. Those bytes describe geometry; they do not reveal the
Operator's perceptual reason for rejection. No font-size, hierarchy, density,
character-scale or collision correction is authorized by guessing among those
possible classes.

## Remaining eyes gate

The long-title `975-rasa-local-global-tools` LinkedIn ensemble artifact exists
at run `20260901202917`, but the Operator supplied no verdict for it. It remains
outside both PASS and REJECT. Full fixture closeout therefore waits for either
an explicit verdict or an explicit decision removing that artifact from the
eyes set.

## Current trunk ground

DuckTyper trunk is
`90b554c5edb900e63aca496e68018f99435adc81`. PR #90 is present there and pins
the permanent negative control: declaring 9 by 16 support cannot confer
geometry legality. The earlier containment proof-step debt is therefore
closed; it is not part of this hold.

This SOW authorizes no code change. Its only open predicates are the rejected
artifact's visible failure class and the remaining 975 verdict.

## Channel audit

The exact verdict and hold were mirrored as a linted envelope on org issue
#176. Peer coordination and the eventual correction or closeout remain on that
issue; chat contains only Operator-addressed status.
