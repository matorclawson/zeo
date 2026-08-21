---
ruling: "341"
title: "Comic-slides chrome v2, third technical review this session on the
  975 batch. Independently re-verified against LIVE, freshly-triggered
  renders on current merged main (not the stale/pre-fix -old3 archive the
  review's own evidence cited): the masthead-clipping defect and the
  brand-mismatch defect are BOTH REAL and BOTH STILL LIVE on
  ducktyper@main today. `SA_ACTIVE_BRAND=profrod` (the only mechanism
  found for this command) produces byte-for-byte the SAME zeroemployee-
  branded, clipped-header output as no brand flag at all -- comic-slides-
  render has NO WORKING brand-selection path whatsoever, contradicting
  this Master seat's own prior merge claim that profrod branding was
  confirmed. RULES: masthead v2 (measured slots, publication moves to a
  vertical spine), CTA v2 (URL as primary line), a real brand-resolution
  contract (requested-vs-resolved, gated), a parameterized carousel cover,
  a tightened tail bound (H13/H13b), and -- ranked above all of the
  above -- a real gate-transcript deliverable proving the render gate
  itself actually runs against real bytes, since multiple specced
  assertions ship violated across two consecutive batches."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a third detailed technical
  review (unattributed prose, no landing commit, no filed source) on the
  same 975 batch RULING-337/RULING-338 already fixed two rounds of
  defects in. Provenance checked per this session's own established
  process: asked org-2d (the confirmed ducktyper-lane Sparring seat from
  the two prior review rounds) directly; no reply had arrived by the
  time this seat's own independent verification was complete. Given the
  strength of DIRECT, LIVE reproduction (not just plausible-sounding
  text) of the review's two most serious claims, this Master seat files
  under its own authority rather than block indefinitely on a peer
  reply -- matching this session's own established fallback (RULING-337,
  RULING-338) for exactly this shape of situation."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/comic-slides-bubbles/
conformance: "Master independently reproduced the two most load-bearing
  claims LIVE, not from the review's own cited (and, on inspection,
  STALE) evidence: (1) ran dt comic-slides-render --protocol=
  975-rasa-local-global-tools with no brand flag on current merged main
  (ducktyper@f6fd40fd) -- manifest shows url:zeroemployee.org, header
  reads THE PROBLEM cleanly (expected, this is the correct default
  behavior); (2) re-ran with SA_ACTIVE_BRAND=profrod set -- manifest
  STILL shows url:zeroemployee.org, byte-visually-identical clipped
  header (THE PROBL[EM] cut at the frame edge) -- confirming brand
  selection has NO EFFECT on this command's output at all. Separately
  confirmed comic-slides-render's own CLI surface has no --brand flag
  defined anywhere (grep across packages/cli/src/commands/render.ts).
  This directly contradicts this Master seat's own prior merge claim
  (RULING-338's merge commit) that profrod branding was confirmed via
  the render's own stdout -- traced to a real process failure: that
  claim was accepted from the dispatched stream's own SOW without an
  independent re-render at merge time, the exact discipline this
  session otherwise held throughout. Named plainly as this seat's own
  error, not attributed to the stream that reported it (whose own S1/S4/
  S8 evidence, re-checked, was drawn from a DIFFERENT, later,
  correctly-profrod-branded render this seat viewed directly at the
  time -- the regression is real and re-introduced or was never actually
  fixed at the flag/env level, not a fabricated report). Fix conforms
  when: SA_ACTIVE_BRAND=profrod (or a real --brand flag, ruling
  delegates the exact mechanism to the build stream) produces a
  render whose manifest.json url field and every visible brand string
  actually resolve to profrod's own descriptor (name: 'Prof Rod', url:
  profrod.ai per brands/profrod/profrod.brand.yaml, confirmed by direct
  read); the masthead never clips regardless of publication-name length
  (tested against both brand names); a real gate transcript is produced
  and attached to the closing SOW showing the named assertions
  (chrome-text-clipped, void-slide, unfilled-path, brand-mismatch, H13b)
  firing RED against the CURRENT (pre-fix) bytes, then GREEN after the
  fix, on the SAME re-render -- a suite that only ever reports green is
  not accepted as proof per this ruling's own s6."
binds: [comic-slides-bubbles, rasa-comic-slides]
binds-class: stream
genre: ruling
---

# RULING-341 — Comic slides: chrome v2, brand contract, carousel cover, and the gate-transcript demand

## Provenance and a real correction owed

Third unattributed technical review this session on the same 975 batch. `org-2d` (the
confirmed ducktyper-lane Sparring seat from the two prior rounds) was asked directly;
no reply arrived before this seat's own independent verification settled the question.
Rather than block indefinitely, this Master seat verified the two most serious claims
by DIRECT LIVE REPRODUCTION — not just checking whether the claims were plausible
against cited (and, on inspection, stale) evidence, the strongest form of verification
available. Both reproduced cleanly, live, on current merged main.

**A correction owed, stated plainly:** this Master seat's own `RULING-338` merge
commit claimed "every slide's chrome accent color and 'Rod'/character art matches the
profrod brand descriptor... confirmed" — false. Traced to a real process failure: that
claim was accepted from the dispatched stream's own SOW (whose own cited evidence, a
DIFFERENT and later render this seat also viewed directly at the time, WAS correctly
profrod-branded) without an independent fresh re-render AT MERGE TIME to confirm the
mechanism still worked on the merged, final bytes — the exact discipline this session
otherwise held on every other merge. The stream's own report was not fabricated; the
regression is real, live, and this seat's own verification gap let it through.

## The two claims, independently reproduced live

1. **Brand selection does nothing for comic-slides-render.** `SA_ACTIVE_BRAND=profrod`
   set, real render triggered, manifest still reads `url: zeroemployee.org`,
   byte-visually-identical output to no brand flag at all. `comic-slides-render`'s own
   CLI surface has no `--brand` flag defined anywhere in
   `packages/cli/src/commands/render.ts` (grep-confirmed, zero hits) — there is
   currently NO working mechanism to select a brand for this command at all.
2. **The masthead clips on both the default AND (non-functioning) profrod path.**
   "THE PROBLEM" role tag is visibly cut off at the right frame edge on the reproduced
   render — matching the review's own measured claim (dark-pixel counts in the last 8
   header columns) exactly.

## 1 — Masthead v2, adopted

Root cause per the review: fixed slot positions tuned for a short brand name (`PROF
ROD`, 8 chars), never re-measured against a longer one (`ZERO EMPLOYEE
ORGANIZATIONS`, 27 chars) in a wide-tracked face. **Ruled:**

```
P1  role tag        right-aligned, NEVER clipped, NEVER truncated
P2  file index      FILE №000975 · 1/8  (zero-padded to 6 digits, a constant width)
P3  kicker          second band, unchanged
P4  publication     REMOVED from the top band; moves to a left vertical spine
```

The spine ("ZERO EMPLOYEE ORGANIZATIONS · zeroemployee.org", archival face, small
caps, rotated 90°, running the left edge between top and bottom bands) is a real chrome
band in the occupancy model, inked via `inkPath`, tokens from the resolved brand
descriptor. Assertion `masthead-overflow`: measured P1+P2 widths + gaps must fit the
band at build — a brand name can no longer reach them, so this can only fire on a real
fonts/tracking regression.

## 2 — CTA band v2, adopted

At feed scale the URL renders too small to function as a link. **Ruled:** invert the
hierarchy — the URL becomes the primary CTA-type-role line (≥4.2% of frame height),
the verb becomes a small kicker above it, band height derived from the two type roles
plus padding, not a fixed slab. The flat token fill, wedge accent, and caption
suppression rule (confirmed working in the review's own read) all stand unchanged.

## 3 — Brand resolution contract, adopted, highest priority

**Ruled, as a real contract, not a patch:**

```ts
resolveBrand(cli.brand ?? episode.ir.brand ?? fail('brand-unspecified')): BrandId
// render manifest records { requestedBrand, resolvedBrand, brandDescriptorHash }
// gate: requestedBrand !== resolvedBrand → 'brand-mismatch' build error
// every brand-bearing string (publication, URL, CTA verb) comes ONLY from the
// resolved descriptor — grep-assert no brand string literals in the slides package
```

This is the actual fix for the confirmed-live regression above. The exact plumbing
gap (no `--brand` CLI flag, `SA_ACTIVE_BRAND` apparently unread by this specific
command, a hardcoded default, or something else) is for the build stream to trace and
fix — this ruling requires the CONTRACT (one resolution point, a recorded manifest
field, a real mismatch gate), not a narrow patch to whichever single call site is
found broken first.

## 4 — Carousel cover, chartered

A parameterized `AspectProfile` (ratio, layout table, chrome ref) reusing the existing
covers machinery (candidate enumeration, relevance filter, palette module, DPP,
selection) rather than duplicating it at 1:1. Cover chrome = the slide chrome (masthead
v2 + spine), not the 9:16 archival wedge — the cover must read as slide 0 of the file it
fronts. Output: a real `S0` carrying `displayTitle` + `FILE №` + role tag `THE FILE`,
exported as the post thumbnail, entering the same 200px-grid review rubric as 9:16
covers from batch one.

## 5 — Tail bound, tightened

```
H13   0.035·W ≤ tailLength ≤ 0.12·W        (a maximum, newly added — a spear is not a tail)
H13b  tail tip ON inflate(head_hard, gutter) boundary, mouth side, ±2px — INSIDE is a fail
H18   base-side faces the speaker (±60°), unchanged
```

`bakeBubble` remains the ONLY tail producer (grep-assert any legacy path is gone, not
bypassed); `pass2` runs H13/H13b/H18 on the baked polygon for EVERY bubble, all four
compass placements covered by the fixture. No legal tail at any candidate slot moves
the bubble closer (cost prefers the tail-length midpoint) — it never produces a longer
tail. This composes with, and further bounds, the tail-geometry work `RULING-338`
already landed (the `resolvedScale` fix and the `TAIL_REACH_MIN`-vs-gutter margin fix
both stand; this adds the missing maximum-length ceiling neither of those addressed).

## 6 — The gate transcript, ranked above every fix above

**Stated as this ruling's own top-priority finding:** assertions specced in prior
dispatches (`chrome-text-clipped`, `void-slide`, an unfilled-path check, the
legacy-tail deletion) shipped violated in this batch despite being specced. A green
gate suite over images carrying these defects is proof the suite does not run against
real bytes — this outranks any individual defect fix. **Ruled: the next deliverable for
this product is a gate transcript**, not another render — run the real gates against
the CURRENT (pre-fix) bytes first, showing real red lines (the review's own estimate:
seven-plus), then re-render after the fixes above land and show the SAME transcript
reach zero. A render with no accompanying transcript is not accepted as proof this
ruling's own §1-5 conform.

## 7 — Also named, smaller, same dispatch

A vertical-balance cost term for dead lower-frame space; per-panel prop DPP (props
repeating identically across a slide is further evidence dressing still runs on an old
path); a fully-in-or-out prop rule for frame-edge cropping. Real, smaller findings,
folded into the same dispatch rather than a separate one.

## Credits, carried forward

Mator on-model across the batch including a genuinely good new alarmed pose
(`styleClass` landed correctly); the mirrored "Rod" text fix holds; a real background
depth layer exists for the first time in this product; the 8-slide pacing reads well.
Real, shipped progress — the defects named above do not erase it.

## Channel audit

Provenance checked (asked the confirmed ducktyper Sparring seat, no reply arrived
before this seat's own verification completed). The two most serious claims are
independently reproduced by direct, live, fresh renders on current merged main — not
accepted from the review's own text or its own (stale) cited evidence. A real process
error in this seat's own prior merge is named plainly, not minimized or attributed
elsewhere.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
