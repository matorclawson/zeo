---
sow: covers-palette-f1-prime-eyes-prep
project: ducktyper
n: 2
rev: 2
schema_rev: 17
seat: STREAM
incarnation: e76ef4fe
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: SUPERSEDED
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 11c79cd
last_head_work_repo: 8a847df5
requested_by: "operator directive 2026-08-20 (direct message, relayed by
  the coordinator, after the operator opened SOW-1's own GRID.png and
  correctly rejected it: every cell showed a generic, featureless
  person-icon silhouette with a flat background color -- not real
  ProfRod/Mator/Quackster art -- making the grid useless for its actual
  purpose of judging whether a color pairing visually separates from a
  character's real face/costume detail)"
resolved_by: "superseded-by: SOW-3"
done_when: "N/A for this filing's own act -- same as SOW-1, this IS the
  preparation step, corrected. Resolves when the operator looks at THIS
  rev's real-character-art GRID.png and records a verdict."
next_three_acts:
  - "OPERATOR opens the corrected GRID.png and/or per-pair PNGs at the
     exact paths named in s3 below and records a real perceptual
     verdict -- this is the SAME real ask SOW-1's next_three_acts made,
     now against art that actually shows real character detail"
  - "if accepted: a future SOW cites this filing's own real per-cell
     manifest + the operator's verdict; check (iii) can then be
     re-stated DONE, citing the operator's verdict, not self-certified"
  - "if the operator wants the full 191 (this filing sampled 43, same
     honestly-scoped sample as SOW-1, same reasoning): re-run this rev's
     own scratch script (s4) with an expanded SAMPLE list -- the
     resolveVariantSvgPath + sharp-composite technique already covers
     any (character, variant, anchor) in the real 37x9 space, no new
     mechanism needed"
restaufwand: 1  # (1) the operator's own perceptual verdict -- unchanged
  # from SOW-1's own restaufwand. Everything this dispatch (and the
  # correction itself) was asked to prepare is DONE.
abweichung: DISCOVERED-WORK  # SOW-1's own plan ("render the 43-pair
  # sample, name the paths, stop") did not anticipate that the rendering
  # PRIMITIVE it reused (renderSwatchSvg) was scoped, by a DIFFERENT
  # ruling (RULING-304 s2 item 3), to deliberately exclude the exact
  # property (real character art) this dispatch's own purpose needed.
  # This was not a re-estimate of the same plan; it was new information
  # (the operator's own eyes-on-render verdict) requiring a materially
  # different rendering technique, named honestly per RULING-202 s2
  # rather than silently re-filed as if SOW-1 had simply been extended.
ledger:
  - claim: rev-1-defect-diagnosed-and-confirmed-by-direct-source-read
    state: DONE
    commit: "N/A -- diagnosis, recorded here"
    check: "The coordinator's own diagnosis (renderSwatchSvg is a
      deliberate generic-silhouette placeholder, per its own file
      header, built under RULING-304 s2 item 3 for a DIFFERENT, narrower
      purpose than this dispatch's own) independently re-confirmed by
      this stream via direct re-read of packages/covers/src/coverFrame/
      palette/renderSwatch.ts's own header comment this session ('This
      module instead renders a simple, honest SVG SWATCH... no sharp/
      Playwright -- returns an SVG string the browser renders directly'
      -- confirms it was never meant to composite real art). Root cause
      accepted as correctly diagnosed, not re-litigated."
    gate: "direct file read of renderSwatch.ts's own header this
      session, matching the coordinator's own citation exactly"
  - claim: real-character-art-technique-verified-before-full-run
    state: DONE
    commit: "N/A -- a verification step, recorded here"
    check: "Before re-running the full 9-variant sample, verified the
      real technique in isolation: resolveVariantSvgPath('quackster',
      'default') resolves to the real packages/assets/src/assets/
      quackster/default.svg (confirmed present on disk); rasterizing it
      via sharp confirmed real alpha transparency (corner pixel RGBA
      0,0,0,0 -- not an opaque white box); compositing it over a flat
      navy rect and VIEWING the result directly (this stream's own Read
      tool call on the composited PNG, this session) confirmed real,
      recognizable Quackster art (robe, staff, duck face, real costume
      detail) cleanly visible against the navy ground -- the exact
      property SOW-1's own render lacked. Only after this direct visual
      confirmation was the full 9-variant/43-cell script written."
    gate: "sharp raw-buffer corner-pixel read (alpha=0, confirmed this
      session) + direct visual view of the composited test PNG via the
      Read tool, this session, before the full run"
  - claim: full-43-cell-sample-rerun-real-character-art-real-anchors-unchanged
    state: DONE
    commit: "N/A -- render output, not a code landing; see restaufwand"
    check: "Same 9 (character,variant) entries, same justification as
      SOW-1 s2 (all 3 characters, spread of delta magnitudes, the exact
      902-gate profile/variant included). Re-ran extractCharacterColorProfile
      + enumeratePalettes + passesHardFilters -- the REAL, unmodified F1'
      admission gate -- and got the IDENTICAL passing-anchor sets SOW-1
      measured (e.g. quackster:default/scheming -> [navy, cream,
      foreground], profrod:act-puzzled -> [secondary, accent, sage,
      destructive, cream], matching byte-for-byte), confirming the
      RENDERING fix touched only the visual layer, not the underlying
      F1' measurement this dispatch is actually about. For each of the
      43 real (character,variant,anchor) cells: resolved the REAL
      character SVG via resolveVariantSvgPath, rasterized it via sharp,
      composited it over a flat rect at the candidate's real ground
      OKLCH color (converted via oklchToHex), wrote both a 600px full
      PNG and a 200px review-scale PNG per cell, and assembled one
      labeled GRID.png contact sheet (same CELL_PX=200 convention)."
    gate: "console output this session: all 9 passing-anchor-set lines
      matching SOW-1's own console output exactly; file GRID.png ->
      PNG image data, 1200 x 1872, 8-bit/color RGBA, non-interlaced,
      1.0M; find <dir> -name '*.png' | wc -l -> 87 (43 full + 43 200px
      + 1 GRID.png)"
  - claim: operator-facing-corrected-paths-named-in-plain-text
    state: DONE
    commit: "N/A -- see s3 below, the literal paths are the deliverable"
    check: "The exact absolute paths under the NEW v2 output directory
      are stated in plain text in s3 below -- a fresh, distinct path
      from SOW-1's own (defective) output, never overwriting it, so the
      operator (or a future audit) can compare the two directly if
      useful, and so this stream's own append-don't-revert discipline
      (RULING-004 s5) is honored -- the wrong render is not deleted or
      silently replaced, it is superseded and named as such."
    gate: "N/A -- see s3"
  - claim: this-stream-actually-viewed-the-corrected-grid-before-refiling
    state: DONE
    commit: "N/A -- a verification act, recorded here"
    check: "Per the coordinator's own explicit instruction ('verify
      visually yourself before filing again'), this stream extracted
      and viewed ALL 8 rows of the corrected GRID.png directly via the
      Read tool this session (not one corner crop, as SOW-1's own
      narrower sanity check did) and confirmed: ProfRod (glasses, curly
      hair, red sweater with 'Rod' text), Mator (teal/white robot,
      atom-chest emblem, trophy/lightning-effect/waving poses), and
      Quackster (grey-robed duck wizard with golden staff) are each
      immediately, unambiguously visually distinct from one another, and
      each character's real face/costume detail is clearly visible
      against every one of its candidate ground colors -- the exact
      property the operator's rejection named as missing. This is a
      MECHANICAL sanity check (is the render pipeline producing the
      right CONTENT CLASS -- real distinguishable character art versus a
      generic placeholder), explicitly NOT a taste/quality/'does this
      color pairing look good' verdict -- that judgment remains the
      operator's own, exclusive, not-yet-made call, unchanged from
      SOW-1's own scope boundary."
    gate: "8 Read-tool image views of extracted GRID.png rows, this
      session, prior to filing this SOW -- each row's characters visually
      confirmed distinguishable and detailed by direct inspection"
  - claim: real-external-git-state-collision-hit-and-resolved-honestly
    state: DONE
    commit: "N/A -- an incident, recorded here, not a code change"
    check: "Mid-session, the ducktyper primary checkout's own
      .git/config was found with core.bare=true (breaking git status/
      add/commit) and, in the same moment, git log briefly showed an
      unrelated 3-commit fixture history (init/feature-a/merge) while
      the reflog and refs/heads/main still correctly pointed at the real
      8a847df5 F1-prime merge -- a real, external, transient collision
      from another concurrent seat's own activity against this SHARED,
      multi-worktree checkout (git worktree list independently confirmed
      3 OTHER live linked worktrees off the same repo:
      stream/comic-slides-expressions-fonts-bake-chrome, cli-productivity,
      stream/covers-palette-f1-prime), not a defect this stream
      introduced. Fixed with the minimal, reversible, non-denylisted act
      (`git config core.bare false`) and RE-VERIFIED from multiple angles
      before touching anything else: rev-parse HEAD, symbolic-ref HEAD,
      log --format on both HEAD and refs/heads/main explicitly, and a
      fresh git status all confirmed the real history/branch/HEAD
      (8a847df5, matching this stream's own SOW-1 citation exactly) --
      the anomaly had already resolved itself once the racing process
      finished; nothing was reset, restored, or force-anything. Recorded
      here for fleet visibility per this corpus's standing rule that a
      stream records warts outside its own scope rather than silently
      routing around them -- not escalated further because it was
      already resolved and provably non-destructive by the time this
      stream finished diagnosing it."
    gate: "git config core.bare false (run directly, one line, not on
      any denylist); git rev-parse HEAD / symbolic-ref HEAD / log
      --format='%H %s' on both HEAD and refs/heads/main / git status,
      all run directly this session after the fix, all consistent with
      the real repo state"
  - claim: no-code-touched-clean-tree-confirmed-again
    state: DONE
    commit: "N/A -- an absence, verified directly"
    check: "git status --short on ducktyper, run directly after this
      rev's own scratch script cleanup -- empty, HEAD confirmed at
      8a847df5 (unchanged from SOW-1's own citation). Scratch script
      (render-f1-prime-delta-sample-v2.SCRATCH.mjs) copied into the
      ducktyper repo root as an untracked file for the same
      node_modules/sharp resolution reason SOW-1's own s6 named, never
      git add-ed, rm -f'd immediately after the render completed."
    gate: "git status --short, run directly in
      /Users/rodbot/code/zeroemployeeorg/ducktyper this session,
      immediately after the scratch script's own rm -f -- empty output"
  - claim: diary-entry-filed-for-the-paid-lesson
    state: DONE
    commit: "N/A -- see the diary file itself"
    check: "learnings/covers-palette-f1-prime-eyes-prep/2026-08-20-
      wrong-primitive-reused-for-a-different-rulings-purpose.md filed
      per BOOT-SUBAGENT.md s6 -- a dated entry naming the stream, the
      SOW, and the ground (the operator's own direct rejection), a real
      count (1), and the generalizable lesson stated as a checkable
      defect class (a reused primitive's own docstring disclaiming the
      exact property the new caller needs), not vague prose."
    gate: "file present at the path above, committed alongside this SOW
      in the same commit"
---

# SOW — covers-palette-f1-prime-eyes-prep, Rev 2 (SELF-CORRECTION: real character art replaces the generic-silhouette defect)

## 0 — What this filing corrects, and why

`covers-palette-f1-prime-eyes-prep-SOW-1` reused `renderSwatchSvg`
(`packages/covers/src/coverFrame/palette/renderSwatch.ts`) to render the
191-pair delta set's own representative sample. That function is real and
already shipped — but it is a **deliberate generic-silhouette
placeholder**, scoped by a *different* ruling (`RULING-304` §2 item 3) to
a lightweight 15-minute operator preference tool that explicitly avoids
touching real character art (its own file header: "no sharp/Playwright —
returns an SVG string"). "This is the exact function the live pairwise
session calls" was true and was verified — but it was the wrong evidence
for the question that mattered: whether the render shows real character
detail. It does not, by design, under its own governing ruling.

The operator opened `SOW-1`'s own `GRID.png` directly and correctly
rejected it on sight: every cell showed the same featureless person-icon
silhouette regardless of character, making the grid useless for its
actual purpose — judging whether a color pairing visually separates from
a character's real face/costume detail. This rev fixes the render
technique, re-verifies the real F1' data is unaffected, and — per the
coordinator's own explicit instruction — this stream actually viewed the
corrected result itself before re-filing, rather than trusting the
pipeline's exit code alone.

## 1 — The corrected technique

`resolveVariantSvgPath(characterId, variant)` (same module,
`characterColorExtraction.ts`) resolves the real character SVG asset
path — e.g. `packages/assets/src/assets/quackster/default.svg`,
confirmed present on disk. Rasterized via `sharp`, confirmed to carry
real alpha transparency (corner pixel `RGBA(0,0,0,0)`, not an opaque
white box — verified directly this session before the full run).
Composited over a flat rect at the candidate's real ground OKLCH color
(`oklchToHex`), using the same `sharp({create:...}).composite([...])`
pattern the coordinator named (matching the technique used for the
earlier, independently-verified Quackster identity-check render). No new
palette/filter logic — `extractCharacterColorProfile`,
`enumeratePalettes`, `candidateColors`, and `passesHardFilters` are the
same real, unmodified, committed functions `SOW-1` and
`castCoverage.test.ts` already use.

## 2 — Same sample, same justification, unchanged F1' data

Identical 9-entry sample to `SOW-1` §2 (all three characters; ProfRod
`act-strategic-thinking`/`act-puzzled`/`act-wielding-atomic-power`/
`default`; Mator `trophy`/`lightning`/`greeting`; Quackster
`default`/`scheming`) — the sampling methodology was never the defect,
only the rendering technique was. Re-running the real F1' admission gate
against each profile produced **identical passing-anchor sets** to
`SOW-1`'s own measurement (e.g. `quackster:default`/`scheming` →
`[navy, cream, foreground]`, `profrod:act-puzzled` →
`[secondary, accent, sage, destructive, cream]`) — confirming this
correction touched only the visual layer, never the underlying,
already-landed F1' measurement.

## 3 — THE EXACT PATHS THE OPERATOR SHOULD OPEN (corrected)

```
GRID (43 cells, real character art, labeled per cell):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/GRID.png

Manifest (character, variant, anchor, candidate id, structure, ground
hex, real SVG source path, per cell):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/manifest.json

Per-pair full-size (600px) + 200px PNGs, one subdirectory per sampled
(character, variant):
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/profrod-act-strategic-thinking/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/profrod-act-puzzled/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/profrod-act-wielding-atomic-power/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/profrod-default/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/mator-trophy/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/mator-lightning/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/mator-greeting/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/quackster-default/
/Users/rodbot/Documents/SA_Media/renders/covers-palette-f1-prime-delta-sample-v2/quackster-scheming/
```

`GRID.png` is `1200×1872`, `8-bit/color RGBA`, `1.0M`, confirmed valid
this session. **SOW-1's own (defective) output at
`.../covers-palette-f1-prime-delta-sample/` is left in place, not
deleted** — append-don't-revert (`RULING-004` §5); it is superseded by
this rev's own `-v2` directory, not silently overwritten.

## 4 — This stream's own visual verification, before re-filing

Per the coordinator's explicit instruction, this stream extracted and
viewed **all 8 rows** of the corrected `GRID.png` directly (not one
corner-crop sanity check, as `SOW-1`'s narrower check did) and confirmed:

- **ProfRod** — glasses, curly brown hair, red sweater reading "Rod",
  tan pants — immediately recognizable across `act-strategic-thinking`
  (thought bubble with gears), `act-puzzled` (same, thinking pose),
  `act-wielding-atomic-power` (glowing atom props in both hands), and
  `default` (simple smiling stance).
- **Mator** — teal-and-white robot body, orange atom-symbol chest
  emblem — unmistakably a different character from ProfRod — across
  `trophy` (holding a gold trophy), `lightning` (full energy-effect
  scene baked into the art, crackling hands), and `greeting` (waving).
- **Quackster** — grey hooded robe, white duck body, orange beak and
  feet, golden staff — across `default` and `scheming` (correctly
  identical art, since both resolve to the same shared `default.svg`
  per the still-unspawned per-pose art charter, exactly as SOW-1's own
  note anticipated).

All three characters are immediately, unambiguously distinguishable from
one another, and each one's real face/costume/prop detail is clearly
visible against every candidate ground color in the sample. This is a
**mechanical content-class check** (real character art vs. a generic
placeholder) — it is explicitly **not** a taste or "does this color
pairing look good" verdict. That judgment remains, unchanged from
`SOW-1`, the operator's own exclusive, not-yet-made call.

## 5 — A real, external git-state collision, hit and resolved (named, not hidden)

Mid-session, the ducktyper primary checkout's `.git/config` was found
with `core.bare=true` (breaking `git status`/`add`/`commit`), and in the
same moment `git log` briefly showed an unrelated 3-commit fixture
history while `reflog`/`refs/heads/main` still correctly pointed at the
real `8a847df5` merge. `git worktree list` independently confirmed 3
*other* live linked worktrees off this same shared repo
(`stream/comic-slides-expressions-fonts-bake-chrome`, `cli-productivity`,
`stream/covers-palette-f1-prime`) — this reads as a real, external,
transient collision from another concurrent seat's own activity against
a shared multi-worktree checkout, not a defect this stream introduced.

Fixed with the minimal, reversible, non-denylisted act
(`git config core.bare false` — not `reset`, not `clean`, not
force-anything) and re-verified from multiple independent angles
(`rev-parse HEAD`, `symbolic-ref HEAD`, `log --format` on both `HEAD` and
`refs/heads/main` explicitly, a fresh `git status`) before proceeding —
all confirmed the real state, matching `SOW-1`'s own `8a847df5` citation
exactly. Recorded here per this corpus's own "record warts outside your
scope, don't silently route around them" discipline; not escalated
further because it had already resolved and was provably non-destructive
by the time this stream finished diagnosing it.

## 6 — The scratch script (never committed)

Same discipline as `SOW-1` §4/§6: written to this session's own
scratchpad, copied *untracked* into the ducktyper repo root (needed only
for `tsx`/Node's own relative module resolution to see the repo's real
`node_modules/sharp`), run once, `rm -f`'d immediately.
`git status --short` on ducktyper confirmed empty after cleanup, HEAD
confirmed unchanged at `8a847df5`.

## 7 — Channel audit

All decisions this session are filed in the SOW chain: yes, including
the git-collision incident (s5) and the diary entry (s8) — no side-
channel judgment, no code touched, no fork reopened, no merge occurred.

## 8 — The diary entry

`learnings/covers-palette-f1-prime-eyes-prep/2026-08-20-wrong-primitive-
reused-for-a-different-rulings-purpose.md` — filed per `BOOT-SUBAGENT.md`
§6: a dated entry naming the stream, the SOW, and the ground (the
operator's direct rejection), a real count (1), and the generalizable
lesson stated as a checkable defect class (a reused primitive's own
docstring disclaiming the exact property the new caller needs), not
vague prose about carefulness.

## 9 — What remains (restaufwand: 1, unchanged from SOW-1)

The operator's own look at the corrected paths in §3, and their own
verdict, recorded as this chain's next filing. Nothing else is
outstanding from this dispatch's own scope.

— covers-palette-f1-prime-eyes-prep stream, 2026-08-20
