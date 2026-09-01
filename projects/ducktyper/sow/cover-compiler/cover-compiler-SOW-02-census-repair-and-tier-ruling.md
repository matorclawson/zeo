---
sow: cover-compiler
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: dtp1-cover-compiler-20260901
created: '2026-09-01'
updated: '2026-09-01'
requested_by: "operator directive 2026-09-01 and cover-containment#2#q1-tier-mapping"
status: HELD
lifecycle: DECISION-RECORD
genre: sow
predecessor: cover-compiler-SOW-01-exact-target-compiler-nucleus-shipped.md
supersedes: 1
issue_first: true
restaufwand: 2
done_when: "Sparring approves DuckTyper PR #87 at its repaired exact head, Master merges it without classifier reimplementation, and the containment packet consumes the semantic-tier ruling below without weakening any mobile floor"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-compiler-sow-20260901
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-compiler-20260901
branch: principal/dtp1/cover-compiler-target-registry-20260901
last_host: rodbot
last_head_sow_repo: c61763fdf80dd6de5c1ab5b7d69740b3e100e076
last_head_work_repo: b5685a7e35a4f2fef587890408c044a979b7b2c9
next_three_acts:
  - "Sparring re-runs the isolated census and returns an exact-head verdict on DuckTyper PR #87 at b5685a7e35a4f2fef587890408c044a979b7b2c9."
  - "Master dispatches or amends the containment packet using the q1 and q2 decisions in this filing: semantic role controls the floor and every painted glyph belongs to a reading tier."
  - "After both packets land, run the exact nine-cell fixture through descriptor and independent painted-pixel gates before requesting Operator eyes."
ledger:
  - claim: provisioned-worktree-census-is-bounded-to-tracked-production-sources
    state: HELD
    commit: ducktyper@b5685a7e35a4f2fef587890408c044a979b7b2c9
    check: "NODE_OPTIONS=--max-old-space-size=4096 npm test -w @sa/covers -- src/census/census.test.ts -> 3 tests pass in 0.89 seconds; full @sa/covers suite -> 40 files and 629 tests pass; package typecheck and strict lint pass"
    gate: "Sparring exact-head re-review and Master merge-seam review"
  - claim: semantic-tier-mapping-is-total-over-current-comic-cover-text
    state: HELD
    commit: org@self
    check: "TypographicDrama protocol.description maps to dek; protocol.pillar, protocol.series, issue label and issue number map to metadata in every design; protocol.title maps to title; no painted glyph is exempt as ornament"
    gate: "Master incorporates the ruling into the containment packet and its descriptor tests"
  - claim: mobile-floors-and-clean-five-form-a-conjunction
    state: HELD
    commit: org@self
    check: "Every rendered title is at least 24 CSS px, every rendered dek at least 16 CSS px, and every rendered metadata run at least 12 CSS px at a 360 CSS px viewport; the five previously clean fixtures still render without clipping or collisions and remain legible, with only localized explained pixel deltas"
    gate: "Combined nine-cell fixture exits zero through both independent gates and then receives Operator eyes"
---

# Cover compiler SOW-02 — census repair and semantic-tier ruling

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HELD ·
**Supersedes:** SOW-01, whose original implementation evidence is preserved

## Outcome

Sparring reproduced a real exact-head defect in DuckTyper PR #87: the cover
census recursively walked all of `packages/`, including untracked dependency
and build residue in a provisioned worktree. The scan reached roughly 9,699
files and exhausted the heap. The original 628-green report remains true of its
pristine environment but did not cover the environment in which seats work.

The repair is pushed at DuckTyper head
`b5685a7e35a4f2fef587890408c044a979b7b2c9`. Discovery now asks Git for tracked
paths beneath `packages/`, admits only TypeScript production source, and
independently excludes dependency, build, coverage and content-cache residue.
The regression test plants both production and residue paths and proves that
only the production source reaches classification. In the provisioned
worktree, the isolated census passes under the same 4 GB heap limit in 0.89
seconds; the full package suite passes 40 files and 629 tests.

## q1 decision — semantic role, never JSX location, selects the floor

The canonical mapping is total and declarative:

| Canonical tier | Source semantics | Current comic-cover runs |
| --- | --- | --- |
| `title` | the primary promise | `protocol.title` |
| `dek` | explanatory summary or subtitle | `protocol.description`, including TypographicDrama's footer description |
| `metadata` | identity, provenance or navigation context | pillar, series, issue label and issue number, including combined kicker rows |

The DOM location and the local variable name do not alter the semantic role. A
description does not become metadata because one design paints it in a footer;
a combined kicker containing pillar and issue remains metadata.

There is no text-bearing ornamental exemption. Geometry such as rules, rings,
background marks and underlines may be ornament. Once a run paints glyphs that
communicate content, it MUST declare `title`, `dek` or `metadata`, and the
corresponding mobile floor binds. This keeps the mapping finite, machine-checkable
and closed against future designs inventing exemptions by renaming a component.

The descriptor must therefore enumerate every painted text run with a stable
run ID, canonical tier, full source string, production font metrics and resolved
box. The gate refuses an undeclared run and a declared run that does not appear
in the render; presence in JSX is not proof of descriptor/render identity.

## q2 decision — neither modification yields

Modification 3 and modification 8 are a conjunction, not a conflict:

```text
LEGAL_FIXTURE_CELL =
  every_text_run_declared
  AND title_css_px >= 24
  AND dek_css_px >= 16
  AND metadata_css_px >= 12
  AND full_text_fits
  AND safe_bounds_hold
  AND dilated_collision_graph_is_empty
  AND independent_painted_probe_passes
```

The nine measured sub-floor runs make the current designs illegal inputs to the
new gate. They do not grandfather an exception and they do not make the
acceptance predicate inconsistent. The containment implementation must
reflow, resize or reposition them while respecting all floors. If a particular
design cannot do that, explicit selection refuses with its stable reason and
auto selection excludes it.

“The clean five must remain clean” means those post-correction outputs remain
structurally contained and mobile-legible. It does not require their pre-fix
bytes to remain unchanged: modification 8 already limits byte identity to an
untouched layout branch and otherwise permits localized, explained pixel
deltas. Enlarging a sub-floor metadata run is therefore a required correction,
not a regression. No floor is reduced to preserve a baseline that the mobile
contract proves illegible.

For the exact nine-cell acceptance fixture, each formerly clean cell must still
produce a legal render. A design-level refusal remains correct behavior for an
arbitrary incompatible request, but it is not a substitute for preserving the
five named regression cells. The four Operator-rejected cells retain the
charter's render-or-named-refusal rule.

## Failure modes this decision closes

1. **Name-based exemption:** calling the description `footer` cannot demote it
   from the 16 CSS px dek floor.
2. **Decorative-text exemption:** a small series or issue string cannot evade
   the 12 CSS px metadata floor by being called ornament.
3. **Grandfathered baseline:** a fixture previously judged collision-free
   cannot preserve sub-floor text under the word “clean.”
4. **Silent deletion:** fitting may reflow, resize or reposition full content;
   it may not truncate or discard a declared run to make the gate pass.
5. **Circular proof:** the independent painted probe must observe raster output;
   it may not merely reread the descriptor's claimed boxes or sizes.

## Scope and handoff

This filing does not edit the three comic-cover designs and does not absorb the
containment implementation into PR #87. It answers the two Principal-owned
questions in `cover-containment-SOW-02-tier-floor-conflict.md`, records the
census repair, and leaves both code packets at their declared review boundary.

Master owns incorporation into the containment packet. Sparring owns exact-head
review and combined-fixture grading. Operator eyes remain the perceptual verdict
after both mechanical gates pass.

## Channel audit and resume pointer

Peer delivery is on org issues #176 and #249 in linted envelopes. No peer
coordination depends on chat. Resume PR #87 at
`b5685a7e35a4f2fef587890408c044a979b7b2c9`; resume the containment decision at
org PR #262 head `3008e46668d61e53b541be020590674e6468bec8` and issue #176.
