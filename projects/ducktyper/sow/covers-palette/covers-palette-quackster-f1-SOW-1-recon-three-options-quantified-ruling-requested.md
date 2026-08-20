---
sow: covers-palette-quackster-f1
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master dispatch: recon/proposal on Quackster's F1 collision,
  the one restaufwand item named by covers-palette-SOW-7/8 and
  session-handover-2026-08-20-SOW-1 s3 item 2"
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: a820b81a
done_when: "Sparring rules which of the three real options (loosen F1, add
  a real anchor -- quantified below, no existing @sa/brand token qualifies
  -- or accept/charter an art-side follow-on) to take for Quackster's
  confirmed, re-verified 0/288-per-variant F1 collision. This filing's own
  job is investigation and relay with real numbers attached, not the
  decision -- same discipline as covers-palette-SOW-5/6, which this SOW
  is modeled on directly."
restaufwand: 1   # the ruling-request itself; this dispatch is recon-only,
  # no code changed, nothing else in its own narrow scope remains
next_three_acts:
  - "await Master/Sparring's ruling on the fork below"
  - "once ruled: if an anchor is added or F1 is retuned, re-run
    castCoverage.test.ts and regressionFixtures.test.ts and update
    Quackster's own pinned 0/288 assertions to the new real result
    (only after the ruling, not unilaterally)"
  - "if option 3 (accept, charter art-side follow-on) is chosen: the
    9-variants-collapse-to-1-fallback-profile finding below (all 9 of
    Quackster's real reactive variants are byte-identical, because
    resolveVariantSvgPath falls back to default.svg for him) is
    load-bearing context for that follow-on's own charter -- it means
    Quackster's real problem may be 'no real per-reaction art exists yet'
    more than 'his art's palette is unusually narrow', and the two
    charters are different work"
ledger:
  - claim: baseline-independently-reconfirmed-on-current-main
    state: FINDING
    commit: "N/A (verification only, no code changed)"
    check: "Did not trust the dispatch's own claim on its word. Re-ran
      both real committed test files on ducktyper@a820b81a (current main,
      clean, up to date with origin/main): `npx vitest run
      packages/covers/src/coverFrame/palette/castCoverage.test.ts
      packages/covers/src/coverFrame/palette/regressionFixtures.test.ts`
      -> 13/13 passing. The exhaustive fixture's own console output
      confirms the exact numbers claimed: `quackster: 0/2592 passing`
      (9 variants x 288 candidates), matching covers-palette-SOW-7/8's
      claim exactly. Additionally discovered (not previously stated this
      precisely in SOW-7/8): all 9 of Quackster's real reactive-pose
      profiles are BYTE-IDENTICAL -- same 4 dominant swatches, same
      masses, for every variantId. This is because
      resolveVariantSvgPath's own documented fallback behaviour routes
      every one of his 9 reactive poses to the same default.svg (no
      real per-reaction art exists for Quackster yet, unlike Mator/
      ProfRod who have real distinct per-pose SVGs). This does not change
      the F1 finding's validity (F1 depends only on dominant[*].color,
      confirmed real regardless of the fallback) but is real, relevant
      context for whichever option Sparring picks -- see restaufwand."
    gate: "npx vitest run castCoverage.test.ts regressionFixtures.test.ts,
      run directly on current main by this stream; console output read
      directly, not summarized from a prior SOW"
  - claim: quackster-real-dominant-profile-and-per-anchor-mindeltae
    state: FINDING
    commit: "N/A (read-only measurement, throwaway tsx script, not
      committed -- moved to this stream's own scratchpad, not left in
      the work repo; git status confirmed clean afterward)"
    check: |
      Quackster's real (single, fallback-derived) dominant swatch table,
      via extractAllProfilesForCharacter("quackster"):
        L=0.7840 C=0.1615 H=75.62  mass=0.4090
        L=0.8498 C=0.1677 H=89.22  mass=0.2826
        L=0.6648 C=0.1327 H=77.89  mass=0.1716
        L=0.4703 C=0.0924 H=73.27  mass=0.1368
      All four swatches share H=73-89deg (saturated yellow/orange), C
      0.09-0.17 -- a narrow, single-hue-family cluster, confirming the
      dispatch's own H~75-90/C~0.13-0.17 characterization with real
      per-swatch data rather than a summary statistic.

      Real min deltaE_OK per CURRENT anchor (all 9, ANCHOR_OKLCH,
      packages/brand/src/palette/space.ts), against Quackster's full
      real profile:
        primary      minDeltaE=8.79   (H=49.6, closest hue match)
        accent       minDeltaE=4.17   (H=88.2, near-identical hue)
        terracotta   minDeltaE=11.72  (H=38.4)
        sage         minDeltaE=14.25  (H=151.6)
        secondary    minDeltaE=18.66  (H=187.5)
        destructive  minDeltaE=18.88  (H=27.3)
        navy         minDeltaE=20.36  (H=267.9, coolest anchor, still fails)
        cream        minDeltaE=20.88  (H=78.3, same hue family as Quackster)
        foreground   minDeltaE=21.54  (H=67.4) <- CLOSEST TO CLEARING F1
      Every one of the 9 real anchors fails F1 (threshold 25). The
      single closest anchor, `foreground`, misses by 3.46 units (13.8%
      of the threshold) -- a real, quantified gap, not "close to zero"
      or "wildly off."
    gate: "throwaway tsx script reading ANCHOR_OKLCH +
      extractAllProfilesForCharacter('quackster') + deltaEOk directly,
      run in this session; moved to scratchpad after use, work repo left
      clean (git status --porcelain empty)"
  - claim: option-1-loosen-f1-quantified-with-real-collateral
    state: FINDING
    commit: "N/A (read-only, hypothetical-threshold sweep against real
      character data, not a code change)"
    check: |
      To admit Quackster's single closest anchor (`foreground`,
      minDeltaE=21.54), F1's threshold would need to drop from 25 to
      <=21.54 -- a 13.8% loosening.

      Real collateral, computed by re-running the SAME real per-
      character dominant-swatch data through a threshold sweep (25 down
      to 15), counting (profile, anchor) pairs that would newly clear F1
      at each level that are correctly blocked at 25 today:
        thresh=25: profrod=0  mator=0  quackster=0  (current state)
        thresh=23: profrod=1  mator=0  quackster=0
        thresh=22: profrod=3  mator=0  quackster=0
        thresh=21: profrod=9  mator=0  quackster=9   <- the level needed
        thresh=20: profrod=16 mator=2  quackster=27
      At thresh=21 (the exact level needed to admit Quackster's
      `foreground`), ProfRod ALSO gains 9 newly-admitted (profile,
      anchor) pairs. Read directly, these are not edge cases: `cream`
      (a near-white ground) newly clears F1 against SIX of ProfRod's
      real variants (act-puzzled, act-celebrating, face-excited,
      face-happy-grin, act-atomic-jetpack-leap, act-presenting,
      default) at deltaE 21.0-22.1, against real dominant swatches with
      SUBSTANTIAL mass (0.24-0.33, not minor accents) at H=62-69deg --
      i.e. a near-white ground against ProfRod's own real warm
      skin/costume-tone dominant colour. This is the literal `902`-class
      figure-ground collision (RULING-300 Problem 4 / RULING-304 s0) F1
      exists to prevent, re-admitted as real, concrete collateral, not a
      hypothetical risk. `act-reading` also newly clears against
      navy/foreground at deltaE 22.7/23.8 (real swatch H=33.0, mass
      0.296). Mator is not affected at 21 (F3' already governs his own
      admitted set at threshold 25; his profile's real min-deltaE values
      don't sit in the 21-25 band against any anchor).
    gate: "throwaway tsx script performing a real threshold sweep against
      the same real per-character dominant tables, cross-checked against
      the F1 implementation in packages/core/src/palette/filters.ts read
      directly; not estimated"
  - claim: option-2-new-anchor-quantified-no-existing-token-qualifies
    state: FINDING
    commit: "N/A (read-only, checked against the real, complete
      colorTokens.ts, not a code change)"
    check: |
      Checked ALL 24 real entries in packages/brand/src/tokens.ts's own
      colorTokens object (not just the 9 currently-promoted ANCHOR_IDS)
      against Quackster's real profile, to test the F3-PRIME ruling's
      own s2/s3 escape hatch ("if real measurement later shows an
      existing @sa/brand token that clears everything on merit,
      promotion can be proposed... as brand-sourcing"). RESULT: ZERO of
      the 24 real tokens clear F1 (threshold 25). Best two:
        foreground / cardForeground / popoverForeground /
          accentForeground (all four are the SAME literal NEAR_BLACK
          triple, "30 10% 15%")  minDeltaE=21.54
        warmWhite ("40 40% 98%")                        minDeltaE=21.42
      No promotable existing brand token closes the gap. A genuinely
      NEW colour (not currently in colorTokens.ts at all) would be
      required -- this is a real design decision (a new brand fact),
      not a config toggle, exactly as covers-palette-SOW-5's own
      analysis of the Mator fork framed option 3.

      Geometrically, what would clear F1 AND derive an F3'-passing mode
      for Quackster (computed directly against his real profile and the
      real F3' predicate in packages/core/src/palette/filters.ts):
        - A cool/blue-violet hue (H approx 250-300deg, opposite
          Quackster's real H=73-89deg cluster) at moderate-to-high
          chroma (C>=0.15) clears F1 comfortably regardless of
          lightness in that hue range (tested minDeltaE 25.3-29.4
          across L=0.30-0.50).
        - At DARK lightness (L~0.30-0.35, derives darkGround): F3'
          PASSES easily -- massAbove(L+0.30) against Quackster's real
          profile is 0.863 for any L in that range (86.3% of his real
          mass sits above L=0.60-0.65), well clear of the 0.25 bar.
        - At MID lightness (L~0.45-0.50, derives midGround): F3' does
          not even apply (midGround has no F3' clause); F1 alone
          governs, and a saturated blue/violet clears it (tested
          minDeltaE 24.2-29.4 depending on exact hue/chroma -- H=270 at
          C=0.15 is marginal at 24.18/fail, H=260 at C=0.20 passes at
          29.35 -- chroma matters more than hue precision here).
        - At LIGHT lightness (L>=0.70, derives lightGround): F3' FAILS
          -- Quackster has ZERO real dominant mass below L=0.45
          (massBelow(0.45)=0.000 for a hypothetical L=0.75 ground), so
          a light cool anchor would clear F1 but be dead on arrival at
          F3'. A light-toned synthetic anchor is not viable for
          Quackster regardless of hue.
      Sourcing: none of this exists in @sa/brand today (confirmed
      above) -- it would be a genuinely new brand-fact addition, most
      naturally a dark or mid-lightness saturated blue/violet, which
      is also the design-space RULING-304 s1's own "8-10 anchors"
      framing already anticipated as headroom (9 is not a hard ceiling,
      same framing covers-palette-SOW-5 used for the Mator fork,
      though the F3-PRIME ruling's own s2/s3 rejected a NEW anchor for
      MATOR specifically because his failure was diagnosed as a genuine
      dominant-colour collision rather than anchor scarcity -- Quackster's
      case is a live re-test of that same question with different, real
      numbers, not an automatic precedent either way)."
    gate: "throwaway tsx script reading the full colorTokens object
      (packages/brand/src/tokens.ts) directly (not just ANCHOR_IDS),
      converting every entry via the same HSL-triple-to-OKLCH path
      space.ts itself uses, checked against Quackster's real profile;
      hypothetical anchor geometry checked directly against the real,
      committed passesF3PrimeModeConsistency implementation and
      massAbove/massBelow, not reimplemented or approximated"
  - claim: work-repo-left-clean-no-code-changed
    state: SHIPPED
    commit: "N/A -- no commit; this dispatch is investigation-only per
      its own charter"
    check: "All measurement was done via throwaway tsx scripts under
      packages/covers/scratch-probe/, never committed. Moved out of the
      work repo into this stream's own scratchpad directory after use
      (mv, not rm -- rm is denied under this seat's own mechanical
      guard). `git status --porcelain` on ducktyper confirmed empty
      (clean, matching origin/main) before filing this SOW. No branch
      created, no commit made, no push attempted -- exactly per this
      dispatch's own instruction ('Do not merge, push, or modify any
      code on ducktyper main')."
    gate: "git status --porcelain (ducktyper), run directly, empty
      output confirmed"
---

# SOW — covers-palette-quackster-f1, Rev 1 (recon: three options quantified with real numbers, ruling requested)

## What this stream is and is not

This is a narrowly-scoped recon/proposal sub-thread, NOT a resumption of
the closed `covers-palette` chain (SHIPPED at SOW-8). It picks up the one
`restaufwand` item that chain left open: Quackster's F1 collision, first
named by `covers-palette-SOW-7`, independently re-confirmed by Master in
`covers-palette-SOW-8`, and re-stated as open item 2 in
`session-handover-2026-08-20-SOW-1` s3. **No implementation code was
written or changed this rev.** Every claim below is either a direct
re-run of a real, already-committed test file, or a throwaway read-only
measurement script, moved out of the work repo before filing.

## Baseline, re-confirmed independently before proceeding

Per this dispatch's own instruction not to assume the finding is
unchanged: re-ran `castCoverage.test.ts` and `regressionFixtures.test.ts`
on `ducktyper@a820b81a` (current main, clean). 13/13 passing, and the
exhaustive fixture's own console output confirms `quackster: 0/2592
passing` — matching `covers-palette-SOW-7/8`'s claim exactly, unchanged.

One additional real fact surfaced this rev, not previously stated this
precisely: **all 9 of Quackster's real reactive-pose profiles are
byte-identical** — `resolveVariantSvgPath` falls back to `default.svg`
for every one of his 9 reactive poses (unlike Mator/ProfRod, who have
real distinct per-pose SVGs). This doesn't change the F1 finding's
validity — F1 only reads `dominant[*].color`, confirmed real regardless
of the fallback — but it is real context for whichever option is chosen
(see `next_three_acts`).

## The three options, quantified with real numbers

### Option 1 — loosen F1's threshold

**Requires:** dropping `deltaE_OK>=25` to `<=21.54` (a 13.8% loosening) to
admit Quackster's single closest anchor, `foreground`.

**Real, quantified collateral:** at threshold 21, ProfRod gains 9 newly-
admitted `(profile, anchor)` pairs that are correctly blocked today.
Six of these are `cream` (near-white ground) against real ProfRod
variants at deltaE 21.0–22.1, against dominant swatches with real
substantial mass (0.24–0.33) at H≈62–69° — a near-white ground against
ProfRod's own warm skin/costume dominant colour. This is not a
hypothetical edge case; it is the literal `902`-class figure-ground
defect (RULING-300 Problem 4 / RULING-304 s0) F1 exists to prevent,
concretely re-admitted. Mator is unaffected at this threshold.

### Option 2 — add a new brand anchor

**No existing `@sa/brand` token qualifies.** Checked all 24 real entries
in `colorTokens.ts` (not just the 9 promoted `ANCHOR_IDS`) — every one
fails F1 against Quackster; the closest (`foreground`/`warmWhite`) still
misses by ~3.5 units. The F3-PRIME ruling's own s2/s3 "promote an
existing token on merit" escape hatch does not apply here — there is
nothing to promote.

**What a genuinely new anchor would need, geometrically** (computed
directly against Quackster's real profile and the real, committed F3'
predicate): a saturated blue/violet (H≈250–300°, opposite Quackster's
real H=73–89° cluster) at C≥0.15, at EITHER dark lightness (L≈0.30–0.35,
derives `darkGround`, F3' passes comfortably — Quackster's real mass is
86.3% above L=0.60–0.65) OR mid lightness (L≈0.45–0.50, derives
`midGround`, F3' doesn't apply, F1 alone governs). A light-toned cool
anchor (`lightGround` mode) is dead on arrival — Quackster has zero real
mass below L=0.45, so `massBelow` reads 0.000 regardless of hue.

This would be a genuinely new brand-fact addition (not sourced from
anything currently in `@sa/brand`), which is real headroom under
`RULING-304` s1's own "8–10 anchors" framing, but is a real design
decision this stream should not make unilaterally — same reasoning
`covers-palette-SOW-5/6` used for the Mator fork, though note the
F3-PRIME ruling rejected a new anchor for Mator specifically because his
case was diagnosed as a genuine dominant-colour collision, not anchor
scarcity. Quackster's case re-opens that same question with different,
real numbers — it is not automatically decided either way by that prior
rejection.

### Option 3 — accept; charter a follow-on (is this an ART problem?)

A real, live possibility distinct from Mator's case: Quackster's real
art is not just "narrow" in palette — his entire 9-variant reactive-pose
registry currently collapses to ONE real profile (the `default.svg`
fallback). This may mean the actual gap is "Quackster has no real
per-reaction art yet," which is an asset-pipeline/authoring problem, not
a palette-filter problem — expanding his art (giving him real distinct
poses, potentially with palette variety across them, the way Mator/
ProfRod already have) could be the more durable fix, upstream of
anything F1/F3' can do. This is a genuinely different charter than
either option 1 or 2, and worth stating as its own real option rather
than folding it into "defer."

## This stream's own lean (non-binding, stated for the record)

Between options 1 and 2, this stream's lean matches `covers-palette-SOW-5`'s
own reasoning for the Mator fork almost exactly: **option 1 is the wrong
call** — the collateral against ProfRod is real, concrete, and reopens
the exact defect class F1 exists to close, for a threshold change that
would still only barely clear Quackster (3.46 units, no margin). **Option
2 (a new anchor) is the more surgical fix on the palette-filter side
alone** — the geometry is clean (a dark or mid-lightness blue/violet
clears both F1 and F3' with real margin, unlike Mator's own tighter
fork), and it does not touch F1's own threshold for anyone else.

That said, this stream flags — without ranking it above or below option
2 — that **option 3 deserves real consideration as a parallel, not
competing, track**: the finding that all 9 of Quackster's variants
degenerate to one fallback profile is a separate, real gap that a new
anchor alone would not fix (a new anchor gives Quackster ONE more legal
ground; it does not give him real per-pose art). Sparring may reasonably
rule "add the anchor AND charter the art follow-on separately" rather
than treating these as mutually exclusive — this stream states both
quantified options plainly and leaves the combination call to Sparring,
per this dispatch's own instruction not to make the design decision
here.

## Gate status

No implementation gate applies — no code changed. The two real,
already-committed test files (`castCoverage.test.ts`,
`regressionFixtures.test.ts`) were re-run directly on current main and
both pass (13/13), confirming the baseline this recon reasons from is
current, not stale. `git status --porcelain` on the `ducktyper` work
repo is empty — no branch, no commit, no push, per this dispatch's own
"investigation only" instruction.

## Resume pointer

`status: RULING-REQUESTED`. The next act is Master relaying this filing
to Sparring exactly as `covers-palette-SOW-6` did for the Mator fork —
not further unsupervised work by this stream.

## Channel audit

All reasoning, all real numbers, and this stream's own non-binding lean
are filed here in full. No chat-only ruling-request occurred. This
filing reuses `covers-palette-SOW-5/6`'s own structure deliberately, per
the dispatching instructions, so a reader who already knows that shape
can navigate this one directly.

— covers-palette-quackster-f1 (AGENT, RULING-206), 2026-08-20
