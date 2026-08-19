---
sow: covers
project: ducktyper
n: 26
rev: a
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 25
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-defect-pass-2
branch: feat/covers-v3-defect-pass-2
last_host: rodbot
last_head_work_repo: DERIVE-AT-DISPATCH
requested_by: "ruling: 309"
resolved_by: null
done_when: |
  RULING-309 s3's four items, in Sparring's own priority order, each with
  a real, behavioral ledger entry:
  1. DPP history genuinely loads the real committed
     recent-covers-manifest.json at batch start (not const history = []);
     a real multi-run test proves cross-run conditioning actually works
     (e.g. two sequential --only runs, second run's DPP gain reflects the
     first run's real shipped covers). Variant-repeat assertion (no
     variant twice in five consecutive) lands and is proven with a real
     fixture. Relevance tags differentiate 917 (bubble prop)/910 (world
     set)/925 (chalkboard/teach) by real tag data, not a generic re-tune.
  2. Posterized-field world-selection weighting investigated and fixed
     (or diamond-wave-lattice capped) so the field is the real default;
     tile appears <=1-in-6 in a real batch sample.
  3. A real assertion against ANY panel-shaped container anywhere in the
     scene layer (not scoped to the one path RULING-303 item 2 already
     fixed) -- 925's specific instance root-caused first, the assertion
     targets the real mechanism found.
  4. The saliency-layout solver's head-exclusion box is recomputed after
     a close-up crop; 910/917-shaped compositions (title scrim reaching
     the character's head at a crop boundary) fixed and reproven with a
     real fixture.
  Then: a real batch (7 covers minimum, same episode set or fresh sample,
  implementer's call) meeting RULING-309 s4's bar: >=5 distinct variants,
  >=4 posterized-field backgrounds, zero panels, zero title/head overlap,
  902's own quality held as the floor.
restaufwand: 5   # the four dispatch items + the final acceptance batch as
  # its own real deliverable. FLAT at introduction.
next_three_acts:
  - "read RULING-309 in full -- especially s1's own root-cause finding
     (render-cover-batch.mjs:157's const history = [] never loading
     recent-covers-manifest.json) before touching any code. This is NOT
     a DPP math/weighting bug -- confirm this yourself against the real
     current line numbers (main will have moved) before assuming the fix
     is a re-tune rather than a loading fix"
  - "item 1 first, alone, its own commit -- it's the single fix most
     likely to resolve the variant-collapse Sparring's review led with,
     and every other item's own acceptance testing (item 2's batch
     sample, item 3/4's fixtures) is more meaningful once real DPP
     conditioning is actually running"
  - "items 2-4 in Sparring's own stated order after item 1 lands -- do
     not skip ahead to the acceptance batch until all four are real and
     tested individually"
ledger: []
---

# SOW — covers, Rev 26 (charter: the second defect pass, RULING-309)

## Why this exists

Sparring reviewed the 7-episode refix batch (already merged to main via
`covers-SOW-24`/`25`) and found real, live problems: 5 of 7 covers share
one character variant, the diamond-tile background dominates 3 of 7, a
boxed panel recurred on episode 925, and two covers show the title
overlapping the character's head after a close-up crop. `RULING-309`
adopts this review and, crucially, traces the variant-collapse to its
EXACT mechanical cause before chartering the fix — read that ruling's own
§1 before starting, it changes where item 1's real fix needs to land.

## The one thing to get right before anything else

`packages/comic-episodes/scripts/render-cover-batch.mjs` initializes the
DPP's own "recent covers" conditioning set as an empty array on every
single run and never loads the real, committed
`packages/covers/src/coverFrame/gate/recent-covers-manifest.json` at all.
This means the variety gate has never actually had real cross-run data to
condition against — every batch run, full-scale or `--only`-scoped,
starts from zero diversity pressure. This is very likely THE reason 5 of
7 covers collapsed onto one variant, more precisely than "the gate isn't
weighting variant" (Sparring's own framing, correct in effect, and this
ruling's own investigation found the specific mechanism). Fix this first,
alone, and re-test before assuming anything else needs tuning.

## Scope: exactly RULING-309 §3's four items, in Sparring's own order

Do not reorder. Do not skip to the final acceptance batch before all four
land individually with their own real proof. Full detail in `RULING-309`
§3 — read it directly, this charter does not re-paraphrase every clause.

## What NOT to touch

`RULING-303`'s own already-merged items 2/5/7 — this SOW charters NEW,
adjacent gaps those fixes' own narrow scope never covered, not a
re-opening of closed work. Confirm before editing that you're touching a
genuinely different code path than what's already fixed (e.g. `WorldScene.tsx`'s
own item-2 panel-removal code should stay as-is; 925's panel is a
different mechanism). `packages/screenwriter/`, `content/definitions/story/`,
`packages/comic-primitives/` — unrelated, other streams' territory.

## Required reading, in order

`RULING-309` in full. `RULING-303` for the prior defect pass's own real
scope (so you can tell what's already fixed vs. genuinely new).
`RULING-300`/`covers-v3-technical-proposal.md` §3 for the DPP's own
original spec (the manifest-loading gap is an implementation bug against
an already-correct design, not a design flaw — confirm this yourself
against the real spec text).

## Operational discipline

Same as every stream this session: small checkpointed commits, one per
item where practical, item 1 gets its own commit before anything else.
File real SOWs, self-lint before filing. Real `ledger[]` entries with a
BEHAVIORAL check — for item 1 specifically, "the manifest loads" is not
enough; prove real cross-run conditioning with an actual two-run test or
equivalent. Merge ritual: gate on branch, do not merge/push yourself —
file ready-for-review and stop. `.env` symlink + `npm install` +
`make link-media` before any render — provision the worktree fully before
starting, this session's own standing lesson. Known flaky test:
`postiz-watcher.test.ts`'s "independent folders" case, re-run in isolation
if it fails.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
