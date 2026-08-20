---
sow: multi-brand-classroom
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 132f91ee
requested_by: "operator: live in-session 2026-08-20, asking Master to
  map recent off-relay commits to SOW coverage -- a dedicated
  investigation found this real, uncovered, large merge"
resolved_by: null
done_when: "N/A -- retroactive record of already-shipped, already-
  verified-working, gate-clean work; this filing's own job is to give
  it a real SOW citation, not to gate further work on it"
restaufwand: 1   # capabilities.generated.json staleness, real,
  # unrelated to this merge, named below, not blocking
next_three_acts:
  - "capabilities.generated.json is currently stale (drifted after
     landing on a different machine/path, per a068f8f 'feat(cli): close
     everyday dt coverage gaps' -- 9 missing 4x5-ratio composition
     entries, 3 missing make-targets). Real, separate, one-line fix
     (regenerate + commit) -- not chartered here, named so it isn't
     lost. Unrelated to the multi-brand work itself."
  - "The Brand SEAM acceptance grep (AGENTS.md's own 'Brand boundary'
     section) currently surfaces pre-existing hits in
     render-remotion/adapters.tsx, render-remotion/tokens.dead/*,
     image/renderer/build-bundle.ts, office-hours-scenes/atomic-orbital-
     pattern.tsx -- confirmed by this filing to PREDATE this merge
     unchanged (diffed against the merge's own first parent). Real,
     but not new, not this merge's own debt -- AGENTS.md itself already
     names SEAM-2 as the tracked closure for this, unchanged by this
     filing."
  - "No further act owed by this filing itself -- closeout record, not
     a live work item."
ledger:
  - claim: multi-brand-studio-chalk-classroom-shipped-outside-relay-now-recorded
    state: SHIPPED
    commit: "ducktyper@132f91ee"
    check: "BEHAVIORAL, not presence: dispatched a dedicated review
      pass (general-purpose agent, read-only investigation) before
      filing, given this merge's own real size (191 files,
      +19699/-871). Master independently re-verified its two most
      load-bearing claims directly, not merely trusted the review:
      (1) confirmed real render output exists on disk at
      $SA_MEDIA_ROOT/renders/episodes/959-fixture-profrod-classroom-
      e2e/ (a real MP4 + cover PNG, both present, timestamps
      consistent with the review's own render run) -- and personally
      viewed the cover PNG directly: a genuinely distinct visual
      identity from the zero-employee brand's own chrome (serif
      headline, cream/red/charcoal palette, 'PROF. ROD' plate), not a
      placeholder or a copy of the other brand's own look; (2) ran
      `git diff 53c0de81 -- packages/render-remotion/src/adapters.tsx`
      myself (the merge's own first parent vs. one of the review's
      cited pre-existing-violation files) -- empty diff, confirming
      the review's own claim that flagged brand-boundary grep hits
      predate this merge unchanged, not new debt this landing
      introduced."
    gate: "the review's own independent findings, cross-checked by
      Master on the two highest-stakes claims: real render output
      (file existence + direct visual view of the cover PNG) and
      brand-boundary non-regression (direct git diff against the
      merge's own first parent)"
  - claim: brand-boundary-respected-not-violated
    state: FINDING
    commit: "N/A -- architectural confirmation, not a code change"
    check: "The three new/touched brand-descriptor adapters this merge
      added (packages/comic-episodes/src/brand/descriptor.ts,
      packages/comic-primitives/src/brand/descriptor.ts,
      packages/hud-sm-shorts/src/brand/descriptor.ts) import ONLY
      @sa/brand-descriptor and parse the active brand's own YAML --
      no raw brand-facts leakage into engine packages, matching this
      repo's own documented BRAND-SEAM/BRAND-ENGINE-BOUNDARY
      discipline. brands/profrod/src/index.ts exports pure
      presentation components with no engine-package back-imports.
      This is the single most important correctness question for a
      merge of this shape and size, and it was checked directly, not
      assumed either way."
    gate: "review's own direct read of the three new descriptor
      adapters + brands/profrod/src/index.ts's own export surface"
  - claim: real-content-not-scaffolding-fixture-actually-renders
    state: SHIPPED
    commit: "N/A -- behavioral proof via a real render, not a code
      landing of its own"
    check: "content/shows/profrod/episodes/959-fixture-profrod-
      classroom-e2e.md is a genuine two-moment episode (real
      chalkboard scene, definition container, real dialogue/text) --
      confirmed by the review pass actually running it through the
      real pipeline (dt episode-render --brand=profrod): compiled,
      materialized, bundled, rendered 240/240 frames, encoded a real
      8.04s/2.3MB valid MP4 plus a 383KB cover PNG. Master
      independently confirmed both output files exist on disk at the
      real vault path and personally viewed the cover PNG. Multi-brand
      content now lives under content/shows/<brandId>/episodes/ -- a
      real, deliberate layout change from the prior single-brand
      content/episodes/ convention, confirmed working end to end."
    gate: "real dt episode-render run (review pass) + Master's own
      direct file-existence and visual confirmation"
  - claim: gate-state-clean-on-current-main
    state: SHIPPED
    commit: "N/A -- gate confirmation against current trunk state"
    check: "npm run typecheck: zero errors, every workspace. npx dt
      lint-ci: zero errors/warnings, every workspace
      (--max-warnings=0). Targeted suites for merge-touched code:
      packages/hud-sm-shorts 97/97 passing (including 22
      brandDescriptorContract.test.ts cases), packages/cli 17/17
      passing. One real, separate, PRE-EXISTING gate finding surfaced
      (not caused by this merge, confirmed via its own last-touching
      commit a068f8f, an unrelated CLI-coverage commit):
      capabilities.generated.json is stale relative to the current
      composition registry (9 missing 4x5-ratio entries, 3 missing
      make-targets) -- named in next_three_acts as its own real,
      separate, one-line housekeeping item, not folded into this
      merge's own SHIPPED claim."
    gate: "npm run typecheck / npx dt lint-ci / targeted vitest runs,
      all run directly by the review pass against current main"
---

# SOW — multi-brand-classroom, Rev 1 (retroactive genesis: multi-brand studio + Prof Rod chalk classroom)

## Why this exists

A commit-to-SOW gap-mapping investigation this session (operator-
requested) found this real, substantial, already-merged piece of work —
the single largest uncovered landing found — with no SOW anywhere in
`org/` citing it. Given its real size (191 files, ~20k lines), this
filing did not rubber-stamp it: a dedicated review pass ran first,
checking the specific architectural risk a merge of this shape and size
actually carries (does it respect this repo's own documented brand-
engine boundary, or does 20k lines of new multi-brand wiring quietly
violate it), whether the fixture content is real working output, and
whether current trunk's own gate state is genuinely clean. Master then
independently re-verified the review's own two highest-stakes claims
directly rather than trust the report alone.

## What actually shipped

`cursor/three-surface-backpressure-fixtures` (folding in `cursor/multi-
brand-studio-separation` and `cursor/profrod-chalk-classroom-outro`),
merged `132f91ee`, 2026-08-19, direct operator commit. A real second
production brand's own asset package (`brands/profrod/` — brand.yaml,
fonts, chalk motion primitives, chalk-classroom SVG chrome), multi-brand
wiring across `hud-sm-shorts` (a real `HudCover`/`VideoShell`/
`BrandCharacter` brand-descriptor seam), a new `@sa/covers`
`protocolCarousel` renderer, `narrative-author`'s own brief-to-hud and
brief-to-comic-slides stages, an `@sa/image` comic-carousel CLI command,
and real three-surface (episode/HUD/comic-slides) fixture proofs
(`959`/`960`/`961`/`963`/`974`) plus `gate2` brand fixtures.

## The one question that actually mattered, checked directly

A merge this size, landing outside review, carries one real
architectural risk above all others in this repo: does it respect the
documented brand-boundary discipline (`docs/BRAND-SEAM.md`/`BRAND-
ENGINE-BOUNDARY.md` — brand facts stay in `brands/<id>/`, engine
packages only ever get descriptor adapters, never raw `@sa/brand`
imports)? Checked directly, not assumed: the new descriptor adapters
this merge added import only `@sa/brand-descriptor`; `brands/profrod`'s
own exports are pure presentation with no back-imports into engine
code. The repo's own acceptance grep does surface hits elsewhere in the
tree, but Master independently confirmed (direct `git diff` against the
merge's own first parent) that those specific hits predate this merge
unchanged — pre-existing debt this landing did not introduce, matching
`AGENTS.md`'s own framing of that grep as "informational until SEAM-2
complete."

## Real, working content — not scaffolding

The `959` classroom fixture was actually rendered through the real
pipeline this filing's own review pass, producing a genuine 8-second MP4
and cover PNG — both confirmed present on disk and, for the cover,
personally viewed by Master. The visual identity is genuinely distinct
from the `zero-employee` brand's own chrome, confirming this is a real,
working second brand, not a copy or a stub.

## What remains, named honestly, not blocking

One real, separate gate finding: `capabilities.generated.json` has
drifted stale since a later, unrelated commit regenerated it on a
different machine/path. Confirmed unrelated to this merge (its own last-
touching commit is a separate CLI-coverage landing). Named in
`next_three_acts` as its own small, real housekeeping item.

## Channel audit

This filing's own trigger is the operator's direct request this session
to map off-relay commits to SOW coverage. The review that informed this
filing is documented above with its own method, and Master's own
independent re-verification is distinguished from the review's own
findings throughout, not conflated — the same discipline
`composition-canvas-SOW-1` established for the first retroactive filing
this session made.

— DUCKTYPER Master, 2026-08-20
