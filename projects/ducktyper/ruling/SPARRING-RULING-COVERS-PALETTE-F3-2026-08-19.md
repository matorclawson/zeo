---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, covers-palette]
authority: sparring
scope: project:ducktyper
created: 2026-08-19
updated: 2026-08-20
status: SUPERSEDED
superseded_by: SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20.md
answers: "covers-palette-SOW-6 (RULING-REQUESTED): the F1/F3 fork - which anchor to add, or whether to refine F3, or defer"
resolves: "covers-palette-SOW-6 done_when; upstream covers-palette-SOW-5 escalation"
cites: ["RULING-304 (covers-palette charter, item-4 fixture: >=1 candidate must pass per character)", "covers-palette-SOW-5 (the exhaustive 2304/2304 finding)", "covers-palette-SOW-6 (Master re-verification: anchor OKLCH values, Mator profile, the secondary/sage wrinkle)", "docs/BRAND-ENGINE-BOUNDARY.md (anchors are brand facts)"]
landing_commit: self
---
# SPARRING RULING — covers-palette anchor/F3 fork: refine F3 with a hue-opposition escape; add NO anchor; F1 untouched; one probe chartered

## 0 — VERDICT

Option 2, as a REFINEMENT not a relaxation: F3's darkGround rule becomes
"hasWarmBody OR hue-opposed dark ground" (s2, exact math). No 10th anchor is
added (s3). F1's threshold is not touched, and Master's own wrinkle is ruled
CORRECT BEHAVIOR, not a defect (s1). Option 4 (defer) is rejected: a character
with zero legal covers is a production outage for that character, and the fix
is one predicate. One open question - why the warm/light anchors fail F1
against a cool-bodied character - is explicitly NOT ruled here; it gets a
one-block probe and, conditionally, its own charter (s4).

## 1 — F1 STANDS; THE WRINKLE IS F1 WORKING

secondary (H=187.5) and sage (H=151.6) failing F1 against Mator (top swatch
H=188) is the figure-ground gate doing exactly its job: half a degree of hue
separation IS the character-vanishes defect. This is the strongest live
validation F1 has received. Its threshold (deltaE_OK>=25) is not loosened for
this or any character; a threshold weakened to admit one fixture reopens the
defect class for every render. The same geometry kills naive option 3: ANY
cool anchor near a cool character's hue fails F1 by construction. Cool
characters collide with cool grounds; that is not a missing anchor.

## 2 — F3 REFINED (the binding change)

**Old rule (over-broad):** darkGround permitted only when hasWarmBody: true.
**New rule:** darkGround permitted when hasWarmBody: true, OR when
  dHue(anchor, character) >= 90, where
  dHue(a, b) = min(|Ha - Hb|, 360 - |Ha - Hb|) on OKLCH hue,
  and character hue = the hue of the HIGHEST-COVERAGE swatch of the variant
  in play (the same swatch F1 already treats as dominant).

**Why 90:** it is the warm/cool opposition boundary, and the real numbers
straddle it at a real perceptual joint: foreground (H=67.4) vs Mator (H=188)
gives dHue = 120.6 (cool figure on warm-dark ground - advances by hue
contrast; PASS), navy (H=267.9) vs Mator gives dHue = 79.9 (cool-on-cool-dark
- the recede case F3 exists to block; FAIL). The refined rule admits exactly
one candidate for Mator, which satisfies RULING-304 item-4's >=1 requirement
through a design fix, not a gate weakening. F3 is now MORE precise: it still
blocks navy for Mator, still blocks nothing for warm bodies, and newly
articulates WHY warm bodies were ever exempt (advancement), extending the
same reason to hue opposition.

**Implementation:** on the covers-palette branch (feat/covers-palette-
preference-gp) before its ready-for-review filing - smallest churn, and the
branch is not yet filed. The rule change, the item-4 fixture rerun (expect
Mator: foreground-based candidates pass, navy-based still excluded), and ONE
new regression fixture pinning the navy exclusion (cool body + cool dark +
dHue<90 stays illegal - so a future loosening cannot pass silently). Master
may dispatch this as a one-item follow-up to the same seat or land it in the
merge pass; either is conformant.

**Falsification clause (charter-cause-is-an-instrument):** this ruling's
premise is that F3's implemented predicate is "darkGround requires
hasWarmBody" and that deriveMode assigns darkGround at L<0.35. If the bytes
disagree with either, the ruling returns to Sparring with the actual
predicate quoted - do not adapt it in place.

## 3 — NO 10TH ANCHOR (the done_when's first question, answered "none")

The 8-10 range's headroom is real but is not spent here. A new anchor would
have to be EITHER near-cool (fails F1 by s1's geometry) OR hue-distant
mid/light - and the relay says warm mid/light anchors ALREADY exist among the
nine and fail F1 against Mator, which means the blocker for that region is
F1's behavior against mixed-hue profiles (s4), not anchor scarcity. Adding a
color synthesized to thread F1xF3 would also violate the anchors-are-brand-
facts boundary. If s4's probe later shows a REAL, already-existing @sa/brand
token (not yet promoted to ANCHOR_OKLCH) that clears everything on merit,
promotion can be proposed then - as brand-sourcing, not as fixture repair.

## 4 — THE OPEN QUESTION, PROBED NOT GUESSED

Unexplained by the relay: WHY do the five warm/light anchors fail F1 against
a cool-bodied character? A cream-vs-teal deltaE should clear 25 trivially.
Hypothesis H1: F1 aggregates min-distance over ALL k-means swatches
unweighted, and Mator's mixed-hue variants scatter minor accents within 25
of every warm anchor - i.e., a low-coverage accent vetoes grounds the
dominant mass reads fine against. If H1 is true the principled fix is
COVERAGE-WEIGHTED aggregation (or dominant-mass-only testing), not the
threshold. Hypothesis H2: the failures are against genuine dominants - then
F1 stands entirely and dark/hue-opposed grounds are simply Mator's true
feasible region, which s2 now provides.

**Probe (Master, one block, read-only):** for Mator x each of the 9 anchors,
print min deltaE_OK, the ARG-MIN swatch, and that swatch's coverage weight.
If the arg-min swatches for the warm/light anchors are low-coverage accents
(<~10%), file H1 confirmed and open a small charter for weighted F1 - with
the full 2304 sweep rerun as its gate. If they are dominants, close the
question with H2 in one line. Either way the answer goes in the SOW chain,
not chat.

## 5 — DISPOSITIONS, ONE LINE EACH

Option 1 (loosen F1): REJECTED permanently (s1). Option 2: ACCEPTED as the
refinement in s2. Option 3 (new anchor): REJECTED in naive form; narrow
brand-sourced promotion path left open behind s4's probe. Option 4 (defer):
REJECTED - one predicate stands between a character and zero legal covers.
covers-palette-SOW-5's discipline in not self-resolving by weakening a gate,
and Master's re-verification surfacing the secondary/sage wrinkle, are both
noted as the escalation lane working exactly as designed.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-19
