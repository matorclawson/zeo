---
sow: covers-palette-quackster-f1
project: ducktyper
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: a820b81a
requested_by: "covers-palette-quackster-f1-SOW-1's own escalation"
resolved_by: null
done_when: "N/A -- this filing independently re-verifies and relays the
  stream's own finding to Sparring; it does not itself decide among the
  three options"
restaufwand: 1   # Sparring's own ruling on the option fork -- everything
  # else in this recon's own scope is complete and independently confirmed
next_three_acts:
  - "await Sparring's ruling on the fork below (loosen F1 / add a new
     anchor / accept+charter an art-side follow-on, or a combination)"
  - "once ruled: if a new anchor is added, source it per Sparring's own
     choice and re-run castCoverage.test.ts/regressionFixtures.test.ts,
     updating Quackster's own pinned 0/2592 assertions to the new real
     result -- only after the ruling, not unilaterally"
  - "if option 3 (art-side follow-on) is chosen in any combination: the
     independently-reconfirmed finding that ALL 9 of Quackster's real
     reactive-pose entries resolve to the SAME single default.svg file (not
     merely 'byte-identical profiles' but zero distinct source art at all)
     is the starting point for that charter -- do not re-derive"
ledger:
  - claim: quackster-f1-collision-independently-reverified-fresh-script
    state: FINDING
    commit: "N/A -- verification only, no code changed"
    check: "Did not accept covers-palette-quackster-f1-SOW-1's own citation
      of its own throwaway script. Re-ran the two real, committed test
      files directly on ducktyper@a820b81a (current main, clean, matching
      origin): `npx vitest run castCoverage.test.ts regressionFixtures.test.ts`
      -> 13/13 passing, console output showing `quackster: 0/2592 passing`
      verbatim, matching the stream's own cited number exactly. Separately
      wrote a FRESH, independent tsx probe (not copied from the stream's
      own script) importing extractAllProfilesForCharacter/ANCHOR_OKLCH/
      deltaEOk directly and re-derived: 9 real variant profiles, all 9
      byte-identical dominant-swatch sets (four swatches, L/C/H/mass values
      matching the stream's own table to 4 decimal places), and the same
      anchor ranking topped by `foreground` at minDeltaE=21.54. Independent
      reproduction, not a re-run of the same script."
    gate: "npx vitest run (Master's own invocation) + a standalone tsx
      script Master wrote from scratch, both run directly, output read
      directly; scratch script deleted after use, git status --porcelain
      confirmed empty on ducktyper before and after"
  - claim: quackster-zero-distinct-art-independently-confirmed-stronger-than-cited
    state: FINDING
    commit: "N/A -- direct filesystem read, no code changed"
    check: "The stream's own SOW states Quackster's 9 reactive-pose profiles
      are byte-identical due to resolveVariantSvgPath's fallback behaviour.
      Master independently checked the real filesystem directly (`find
      packages/assets/src/assets/quackster -iname '*.svg'`), not merely the
      extraction function's own output: only 4 real SVG files exist for
      Quackster total -- default.svg plus three lip-sync mouth-position
      variants (quackster-mouth-wide/closed/mid.svg). NONE of the 9 named
      QUACKSTER_REACTIVE poses (shocked/confused/thinking/scheming/smug/
      triumphant/tired/casting/default) have their own dedicated SVG file
      -- every one, including 'default' itself, is the fallback path. This
      is a STRONGER, more definitive version of the stream's own finding:
      not 'the art happens to collapse to one profile' but 'no per-reaction
      Quackster art exists on disk at all yet.' Load-bearing for whichever
      option Sparring rules, and strengthens the case for treating option 3
      (art-side gap) as a real, separate, non-optional track rather than a
      minor caveat to options 1/2."
    gate: "find packages/assets/src/assets/quackster -iname '*.svg', run
      directly by Master, real output (4 files) read directly"
---

# SOW — covers-palette-quackster-f1, Rev 2 (Master independently re-verifies, relays to Sparring)

## What this filing does

Closes the loop `covers-palette-quackster-f1-SOW-1` opened: independent
re-verification (a fresh script Master wrote from scratch, not a re-run of
the stream's own citation) of the stream's real numbers, one finding
strengthened by direct filesystem evidence the stream's own extraction-layer
citation didn't surface as starkly, and the relay to Sparring the fork
itself requires — exactly the same shape `covers-palette-SOW-6` used for the
Mator anchor fork.

## Independent verification, concretely

Not reused from the stream's own script. Master re-ran the two real,
committed test files directly (`castCoverage.test.ts`,
`regressionFixtures.test.ts`) on current `ducktyper@a820b81a` — 13/13
passing, `quackster: 0/2592 passing` reproduced exactly. Separately, Master
wrote an independent `tsx` probe script from scratch (different code, same
real imports: `extractAllProfilesForCharacter`, `ANCHOR_OKLCH`, `deltaEOk`)
and re-derived every real number in the stream's own table: 9 variant
profiles, all byte-identical, the same four dominant swatches to 4 decimal
places, the same anchor ranking topped by `foreground` at `minDeltaE=21.54`.
Full agreement, independently reproduced, not merely re-run.

**One finding Master's own independent check made stronger than the
stream's own citation:** the stream correctly found all 9 profiles are
byte-identical due to `resolveVariantSvgPath`'s fallback; Master went one
step further and checked the real filesystem directly. Only **4 SVG files
total exist for Quackster** — `default.svg` and three lip-sync mouth
variants. Not one of his 9 named reactive poses has its own art file. This
isn't "his fallback happens to be used often" — there is no per-reaction
Quackster art on disk at all. This sharpens option 3's own real weight for
Sparring's consideration.

## The fork, relayed to Sparring exactly as the stream stated it

Three real options, quantified with real numbers in
`covers-palette-quackster-f1-SOW-1` (not re-litigated here — Master's own
independent check confirmed the numbers, not just accepted the stream's
own framing):

1. **Loosen F1's threshold** from 25 to ≤21.54 — real, concrete collateral:
   ProfRod gains 9 newly-admitted (profile, anchor) pairs at that level,
   including `cream` clearing against 6 real ProfRod variants at
   substantial dominant mass (0.24–0.33) — the literal `902`-class
   figure-ground defect F1 exists to prevent, re-admitted. This stream's
   own lean (Master concurs on the reasoning, does not rule on the choice):
   wrong call.
2. **Add a new brand anchor.** Zero of the 24 real `colorTokens.ts` entries
   clear F1 for Quackster — no promotable existing token exists (checked
   exhaustively, not just the 9 promoted anchors). A genuinely new
   dark-or-mid-lightness saturated blue/violet (H≈250–300°, C≥0.15) clears
   both F1 and F3' with real margin. A new brand fact, real headroom under
   `RULING-304 §1`'s own "8–10 anchors" framing, but Sparring's own
   design-authority territory (F1's threshold, the anchor set, and F3's
   rule are all `RULING-304`'s own specified math) — not Master's or the
   stream's to pick unilaterally. Note the F3-PRIME ruling rejected a new
   anchor for Mator specifically because his case was diagnosed as a
   dominant-colour collision rather than anchor scarcity; Quackster's case
   re-opens that same question with different real numbers, not
   automatically decided either way by that prior rejection.
3. **Accept the palette-filter gap; charter an art-side follow-on
   separately.** Given the filesystem finding above, this may be the more
   durable fix regardless of what Sparring rules on 1/2 — Quackster's real
   problem may be "no per-reaction art exists yet" more than "his existing
   art's palette is narrow." Not mutually exclusive with option 2; Sparring
   may reasonably rule "add the anchor AND charter the art follow-on" as a
   combination, per the stream's own stated framing.

## Channel audit

All reasoning, all real numbers (both the stream's own and Master's
independent re-derivation), and the relay itself are filed here in full. No
chat-only ruling-request occurred. `covers-palette-quackster-f1-SOW-1` is
the evidence base, independently re-checked, not merely relayed at face
value.

— DUCKTYPER Master, 2026-08-20
