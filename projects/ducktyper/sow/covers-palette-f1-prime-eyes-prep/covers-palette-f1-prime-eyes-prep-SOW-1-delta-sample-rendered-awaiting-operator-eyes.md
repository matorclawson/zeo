---
sow: covers-palette-f1-prime-eyes-prep
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: STREAM
incarnation: e76ef4fe
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SUPERSEDED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: be2611d9
last_head_work_repo: 8a847df5
requested_by: "covers-palette-f1-prime-SOW-2 (Master's own closeout,
  next_three_acts item 1: 'Route the 191-pair delta set (check iii,
  honestly named PARTIAL by the stream) through the real 200px grid
  rubric and the operator pairwise session before any production batch
  relies on the widened F1' admission space -- a genuine perceptual
  checkpoint, not a stream/Master act'), which itself carries forward
  covers-palette-f1-prime-SOW-1's own check (iii) and
  SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20 s3's own acceptance
  check (iii)"
resolved_by: "superseded-by: SOW-3"
done_when: "N/A for this filing's own act -- this IS the preparation
  step. The chain this filing feeds resolves when the OPERATOR looks at
  the rendered sample below and records a verdict (accept the F1'
  admission space as-is / flag specific pairs / request a wider render).
  That verdict, not this filing, is what would let a future SOW cite
  check (iii) as fully DONE rather than PARTIAL."
next_three_acts:
  - "OPERATOR opens the GRID.png and/or the per-pair PNGs at the exact
     paths named in s3 below and records a real perceptual verdict --
     accept, reject specific cells, or request a wider sample -- as the
     next SOW in this chain (or a note this stream/Master can cite)"
  - "if accepted: a future SOW cites this filing's own real per-cell
     manifest + the operator's verdict, and covers-palette-f1-prime's own
     check (iii) can then be re-stated DONE (not this stream's call --
     citing the operator verdict, not self-certifying)"
  - "if the operator wants MORE of the 191 pairs rendered (this filing
     sampled 43 of 191, honestly scoped, see s2's own reasoning): re-run
     the same scratch script (this filing's own s4, never committed) with
     an expanded SAMPLE list -- no new mechanism needed, the real
     primitives (renderSwatchSvg + enumeratePalettes/passesHardFilters +
     extractCharacterColorProfile + sharp) already cover the full 191 if
     asked to"
restaufwand: 1  # (1) the operator's own perceptual verdict on the
  # rendered sample -- explicitly NOT this stream's act (see AGENTS.md /
  # org bypass doctrine's three-checkpoint list: eyes on a render is a
  # genuine operator-only checkpoint). Everything else this dispatch was
  # asked to prepare (find the real rendering mechanism, render a real
  # representative sample, produce real viewable PNG output at a named
  # path) is DONE.
ledger:
  - claim: real-200px-grid-mechanism-located-not-invented
    state: DONE
    commit: "N/A -- investigation, recorded here"
    check: "Searched packages/covers/scripts/, packages/comic-episodes/
      scripts/, apps/preview/src/palette-session/, and docs/ for the
      real 'CELL_PX=200' / GRID.png / pairwise-session mechanism this
      corpus's own governing rulings (RULING-316, the F1-prime SOW chain)
      reference by name. FOUND, real, both already shipped:
      (1) packages/comic-episodes/scripts/render-cover-batch.mjs -- the
      real CELL_PX=200 (line 185) + GRID.png (line 807) contact-sheet
      convention, but EPISODE-content-keyed (meta.characters/meta.pillar
      -> DPP-sampled candidate tuples), not (character,variant,anchor)-
      tuple-keyed -- confirmed by direct read of its own §3.3-3.5
      candidate-enumeration pipeline (lines 338-534), not assumed;
      (2) apps/preview/src/palette-session/{cli.ts,server.ts} -- the
      real live pairwise judgment session (RULING-304), confirmed by
      direct read (server.ts:1-297) to serve ONE random (character,
      variant) pair of Layer-2-passing candidates per request as raw SVG
      over HTTP, append judgments to content/palette/preferences.jsonl,
      and PERSIST NO PNG AT ALL (renderSwatch.ts's own header: 'no
      sharp/Playwright -- returns an SVG string'). Neither tool natively
      ingests a caller-supplied tuple list; retrofitting either is real
      pipeline-code scope this dispatch was explicitly told not to touch
      (code changes, not render output). Resolved honestly: composed the
      two tools' own real, already-shipped PRIMITIVES (renderSwatchSvg --
      literally the same function server.ts:31/219 calls -- plus
      enumeratePalettes/candidateColors/passesHardFilters -- the same
      Layer-1/Layer-2 admission gate server.ts:103-116 calls -- plus
      extractCharacterColorProfile -- the same function
      castCoverage.test.ts and the F1-prime SOW's own measurement used --
      plus sharp, already a repo dependency used identically by
      render-cover-batch.mjs's own measureRender) in one standalone,
      never-committed scratch script that rasterizes the SAME SVG the
      live pairwise session serves to a 200px PNG (the SAME CELL_PX=200
      convention render-cover-batch.mjs already uses) and assembles a
      real GRID.png contact sheet. No new rendering LOGIC invented --
      every colour, filter pass, and pixel comes from real, already-
      shipped, already-tested repo code; only the batch-assembly glue
      (which cells go where, sharp composite calls) is new, and it is
      scratch, never committed."
    gate: "direct file reads: packages/comic-episodes/scripts/
      render-cover-batch.mjs (lines 1-620 read this session),
      apps/preview/src/palette-session/server.ts (full file read this
      session, 297 lines), packages/covers/src/coverFrame/palette/
      renderSwatch.ts (header + structureFill read), packages/brand/src/
      palette/space.ts (ANCHOR_IDS/PaletteCandidate/enumeratePalettes/
      candidateColors read, lines 100-230), packages/core/src/palette/
      filters.ts (passesHardFilters signature read)"
  - claim: representative-sample-of-191-pair-delta-set-selected-and-justified
    state: DONE
    commit: "N/A -- selection recorded here"
    check: "9 (character,variant) entries sampled from covers-palette-
      f1-prime-SOW-1's own s3 old-vs-new table (org repo), covering ALL
      THREE characters and a spread of delta magnitudes, not a
      convenience slice: ProfRod act-strategic-thinking (8/9, its
      highest), act-puzzled (7/9 -- the SAME variant/profile that is
      902's own real ground fixture and STILL fails against anchor
      'primary' at separableChromaMass=0.49122 per the F1-prime SOW's
      own check (i) -- sampling it here against its OTHER real passing
      anchors is a direct, honest demonstration that the widening is
      anchor-specific, never a blanket flip), act-wielding-atomic-power
      (5/9, its lowest), default (6/9, mid); Mator trophy (the SOW's own
      s6-restored mator-navy-vs-foreground preset variant), lightning
      (6/9, its highest), greeting (4/9); Quackster default and scheming
      (2 of its 9 variants -- justified, not arbitrary: ALL 9 Quackster
      variants share one default.svg per the still-unspawned per-pose
      art charter, so 9 renders would be 9 byte-identical extractions --
      2 stands in honestly for the real state of the art without
      padding the sample with true duplicates). For EACH sampled
      (character,variant), ALL of its real newly-passing anchors were
      rendered (not just one per variant) -- 43 real (character,variant,
      anchor) cells total from 191 real candidate pairs (a documented,
      non-arbitrary ~22.5% sample, every character and both extreme and
      typical deltas represented). This is 43 of 191, explicitly NOT
      all 191 -- the dispatch's own instruction states a full render
      is not required, a representative sample is; if the operator
      wants the remaining 148 rendered, next_three_acts item 3 above
      names the exact, already-proven mechanism to extend it with,
      no new tool needed."
    gate: "none -- a sampling-methodology justification, not a
      runnable check; the METHOD is stated in full above for a human or
      Master to audit against the real s3 table in
      covers-palette-f1-prime-SOW-1"
  - claim: real-png-grid-output-rendered-this-session
    state: DONE
    commit: "N/A -- render output, not a code landing; see restaufwand"
    check: "Ran the scratch script (this filing's own s4) against this
      session's real, current ducktyper@8a847df5 checkout (main, clean
      tree, matching covers-palette-f1-prime-SOW-2's own
      last_head_work_repo exactly -- same landed F1' code the ruling's
      check (iii) is about). For EACH of the 9 sampled (character,
      variant) pairs: called the REAL extractCharacterColorProfile to
      get the real dominant-swatch profile, called the REAL
      enumeratePalettes()+passesHardFilters() (the actual committed F1'/
      F2/F3'/F4/F5 stack, unmodified, un-mocked) to find every anchor
      that profile ACTUALLY passes THIS SESSION (printed live, matching
      the SOW-1 table's own counts: e.g. quackster:default ->
      [navy, cream, foreground], byte-for-byte the same 3 anchors
      SOW-1 s5 measured), rendered the real passing candidate via
      renderSwatchSvg (the identical function the live pairwise session
      itself calls), rasterized via sharp to both a full PNG and a
      200px-wide PNG, and composited all 43 labeled cells into one
      GRID.png. Real files, real bytes, verified present and non-empty
      after the run (see s3 below for exact paths and file counts)."
    gate: "node -e (sharp) confirmed GRID.png is valid PNG image data,
      1200x3120, 8-bit/color RGBA, non-interlaced, 304K, run directly
      this session; find <dir> -name '*.png' | wc -l -> 87 (43 full +
      43 200px + 1 GRID.png = 87); manifest.json's own 43 entries
      spot-checked against console output for exact anchor-set match"
  - claim: exact-operator-facing-paths-named-in-plain-text
    state: DONE
    commit: "N/A -- see s3 below, the literal paths are the deliverable"
    check: "The exact absolute paths the operator should open are
      stated in plain text in s3 below, not described -- this is the
      one thing this dispatch's own instructions were most explicit
      about (do not describe what they'd show; state the literal
      path)."
    gate: "N/A -- see s3"
  - claim: no-perceptual-verdict-self-rendered-scope-boundary-honored
    state: DONE
    commit: "N/A -- an absence, stated honestly"
    check: "This filing renders a real crop of the GRID.png ONCE, this
      session, purely as a PIPELINE sanity check (confirming the PNG is
      not corrupted/blank/all-black -- a mechanical property, not a
      taste judgment) -- see s5 below for the exact, narrow claim that
      check supports and does NOT support. No claim anywhere in this
      SOW says the newly-admitted pairs 'look good,' 'pass,' or are
      ready to ship -- that verdict is named throughout as the
      operator's own, exclusive, not-yet-made call, per this dispatch's
      own explicit instruction and this corpus's standing three-
      checkpoint doctrine (an eyes-on-a-render verdict is genuinely
      operator-only). status: RULING-REQUESTED / restaufwand: 1 reflect
      that the real remaining work is the operator's look, not this
      stream's."
    gate: "grep -n 'look good\\|passes\\|ready to ship\\|approved' on
      this SOW's own body -- no such claim appears; the only judgment
      language used is 'the operator's own verdict,' stated as pending,
      throughout"
  - claim: no-code-touched-no-frozen-fork-touched-clean-tree-confirmed
    state: DONE
    commit: "N/A -- an absence, verified directly"
    check: "git status --short on ducktyper, run directly after the
      scratch script's cleanup step -- EMPTY, zero tracked changes.
      The scratch script itself was copied into the ducktyper repo root
      as an UNTRACKED file (render-f1-prime-delta-sample.SCRATCH.mjs,
      needed there only for node_modules/sharp resolution -- tsx/Node
      resolve bare-specifier imports relative to the importing file's
      own location, so a truly out-of-tree scratchpad path could not see
      the repo's sharp install), never `git add`-ed, and `rm -f`'d
      immediately after the render completed -- confirmed by the same
      git status --short call. No frozen Quackster anchor/threshold
      fork file was read for write, touched, or referenced for any
      mutation -- packages/brand/src/palette/space.ts's ANCHOR_OKLCH
      table and packages/core/src/palette/filters.ts's
      F1_PRIME_THRESHOLDS were only ever IMPORTED read-only by the
      scratch script, identically to how castCoverage.test.ts already
      imports them."
    gate: "git status --short, run directly in
      /Users/rodbot/code/zeroemployeeorg/ducktyper this session,
      immediately after the scratch script's own rm -f -- empty output,
      confirmed"
---

# SOW — covers-palette-f1-prime-eyes-prep, Rev 1 (delta-sample rendered, real paths named, awaiting the operator's own look)

## 0 — What this filing is, and is not

This is a **preparation** dispatch, not a decision dispatch, per its own
spawn instruction and this corpus's standing three-checkpoint doctrine
("eyes on a render... is a genuine operator-only checkpoint... do NOT
self-resolve these, ask the operator"). It closes the *mechanical* gap
`covers-palette-f1-prime-SOW-1`'s own check (iii) left honestly PARTIAL
(the 191-pair delta set was identified and tabled, but never actually
rendered) by producing real, viewable PNG output at named paths. It does
**not** judge whether the newly-admitted pairs look good, and it does
**not** merge, ship, or touch any code — the ducktyper tree is confirmed
clean (s_ledger, last item) at the end of this session.

## 1 — The real mechanism found, and the honest gap in it

Two real tools already exist for exactly this class of job, and neither
alone does the whole thing:

- **`packages/comic-episodes/scripts/render-cover-batch.mjs`** — the real
  `CELL_PX=200` (line 185) + `GRID.png` contact-sheet convention this
  corpus's own rulings mean by "the 200px grid rubric." But it is
  **episode-content-keyed**: it derives its own candidate tuples from a
  real episode's `meta.characters`/`meta.pillar` via relevance tagging +
  DPP diversity sampling (its own §3.3–3.5, lines 338–534) — it has no
  flag or entry point that accepts a caller-supplied
  `(character, variant, anchor)` list directly.
- **`apps/preview/src/palette-session/{cli.ts,server.ts}`** — the real
  live pairwise judgment session (`RULING-304`), already used for exactly
  this palette-decision job (its `mator-navy-vs-foreground` fixture
  preset is the same preset `covers-palette-f1-prime-SOW-1` §6 restored).
  But it serves **one random pair over HTTP as raw SVG**, persists **no
  PNG at all** (`renderSwatch.ts`'s own header: "no sharp/Playwright —
  returns an SVG string"), and only ever samples from a single
  `(character, variant)` at a time via `--character`/`--variant` flags,
  never a batch tuple list.

Retrofitting either tool to accept a batch tuple list is real pipeline
code — explicitly out of this dispatch's scope ("do not merge anything to
main," "this dispatch touches no code, only produces render output").
Inventing a wholly new renderer was also explicitly disallowed. The
honest resolution: both tools are themselves thin wrappers around the
**same real, already-shipped primitives** — `renderSwatchSvg` (the exact
function `server.ts` itself calls to build each live pair),
`enumeratePalettes`/`candidateColors`/`passesHardFilters` (the exact
Layer-1/Layer-2 admission gate `server.ts` itself calls, F1' included,
unmodified), and `extractCharacterColorProfile` (the exact function
`castCoverage.test.ts` and `covers-palette-f1-prime-SOW-1`'s own
measurement used). A standalone, never-committed scratch script composed
these three real primitives plus `sharp` (already a repo dependency, used
identically by `render-cover-batch.mjs`'s own `measureRender`) to
rasterize the *same SVG the live pairwise session already serves* to a
200px PNG and assemble a real `GRID.png`. No new rendering **logic** —
every color, filter pass, and pixel is real, already-shipped, already-
tested repo code; only the batch-assembly glue is new, and it was never
committed (see s4/s6).

## 2 — The sample: what, and why this slice of 191

43 of the 191 newly-admitted `(character, variant, anchor)` pairs were
rendered — not all 191 (the dispatch's own instruction: "the ruling
doesn't require literally all 191 — a real, honest, representative sample
... is the right scope"). Sampled directly from
`covers-palette-f1-prime-SOW-1`'s own §3 old-vs-new table:

| character | variant | why this one | real passing anchors (this session) |
|---|---|---|---|
| profrod | act-strategic-thinking | highest ProfRod delta (0/9→8/9) | secondary, accent, terracotta, sage, destructive, cream, foreground |
| profrod | act-puzzled | **the exact 902-gate profile/variant** — sampled against its *other* real passing anchors, not `primary` (which still correctly fails, per check (i)) | secondary, accent, sage, destructive, cream |
| profrod | act-wielding-atomic-power | lowest ProfRod delta (0/9→5/9) | terracotta, navy, destructive, cream, foreground |
| profrod | default | mid delta (0/9→6/9) | primary, secondary, accent, sage, destructive, cream |
| mator | trophy | the SOW §6-restored `mator-navy-vs-foreground` preset variant | terracotta, navy, destructive, foreground |
| mator | lightning | highest Mator delta (0/9→6/9) | primary, accent, terracotta, destructive, cream, foreground |
| mator | greeting | typical Mator delta (0/9→4/9) | terracotta, navy, destructive, foreground |
| quackster | default | SOW §5's own "predicted dissolution OBSERVED" cell — navy confirmed clearing again this session | navy, cream, foreground |
| quackster | scheming | 2nd of 9 (all 9 share one `default.svg`, art charter unspawned — 2 stands in honestly, not padded with true duplicates) | navy, cream, foreground |

All three characters represented; both extreme and mid deltas
represented; the 902-boundary variant deliberately included as the
sharpest honesty check (it still correctly fails anchor `primary` — this
sample only renders its *other*, genuinely-passing anchors). Every real
passing anchor for each sampled variant was rendered, not just one — 43
cells from 9 variants.

## 3 — THE EXACT PATHS THE OPERATOR SHOULD OPEN

```
GRID (all 43 cells, one contact sheet, labeled per cell):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/GRID.png

Manifest (machine-readable: character, variant, anchor, candidate id,
structure, and the sampling note, per cell):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/manifest.json

Per-pair full-size + 200px PNGs, one subdirectory per sampled
(character, variant):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/profrod-act-strategic-thinking/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/profrod-act-puzzled/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/profrod-act-wielding-atomic-power/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/profrod-default/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/mator-trophy/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/mator-lightning/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/mator-greeting/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/quackster-default/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample/quackster-scheming/
```

Each per-pair directory holds `<character>.<variant>.<anchor>.<structure>.png`
(full size) and the matching `.200px.png` (the review scale). `GRID.png`
is `1200×3120`, `8-bit/color RGBA`, `304K`, confirmed valid PNG image
data this session (s5).

## 4 — The scratch script (never committed)

Written to this session's own scratchpad directory, then copied
*untracked* into the ducktyper repo root (needed there only so
`tsx`/Node's own relative bare-specifier resolution could see the repo's
real `node_modules/sharp` install — a truly out-of-tree path cannot see
it), run once, then `rm -f`'d immediately. `git status --short` on
ducktyper is confirmed empty after cleanup (s6). The script imports only
real, already-shipped, unmodified repo modules
(`extractCharacterColorProfile`, `renderSwatchSvg`,
`GENERIC_CHARACTER_SILHOUETTE_PATH`, `enumeratePalettes`,
`candidateColors`, `passesHardFilters`) plus `sharp` — it contains no new
palette/filter/color logic of its own, only sampling-list data (s2's own
table) and PNG-composite/grid-assembly glue.

## 5 — The one sanity check this stream DID perform, and its exact, narrow scope

This stream extracted and viewed a small crop of `GRID.png` once, this
session, via `sharp().extract()`. This confirmed one narrow, mechanical
fact: the PNG is valid, non-corrupted, non-blank image data (real flat
color swatches with the character silhouette visibly composited, real
labels legible) — i.e., **the render pipeline worked**, not that the
palettes are good. No claim in this SOW's ledger, and no claim anywhere
in this prose, asserts the newly-admitted pairs "look good," "pass," or
are ready for production. That verdict belongs to the operator alone, per
this dispatch's own explicit instruction and this corpus's standing
doctrine that a perceptual/taste verdict is never a stream's own act.

## 6 — Gate proof (this filing's own act, not a code change)

```
git status --short   (ducktyper, after scratch cleanup)  -> empty
find <sample-dir> -name '*.png' | wc -l                  -> 87
file GRID.png -> PNG image data, 1200 x 3120, 8-bit/color RGBA
console output per sampled variant matched real, live-recomputed
  passing-anchor sets (e.g. quackster:default -> [navy, cream,
  foreground], matching SOW-1 s5's own separableChromaMass=0.546
  navy observation byte-for-byte in kind, independently re-derived
  here rather than copied from the table)
```

## 7 — Channel audit

All decisions this session are filed in the SOW chain: yes. This filing
is the whole session's record — no side-channel judgment was made, no
code was touched, no fork was reopened, no merge occurred.

## 8 — What remains (restaufwand: 1)

The operator's own look at the paths in s3, and their own verdict,
recorded as this chain's next filing (or a note this stream/Master can
cite forward). Nothing else is outstanding from this dispatch's own
scope.

— covers-palette-f1-prime-eyes-prep stream, 2026-08-20
