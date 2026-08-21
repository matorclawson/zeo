---
ruling: "352"
title: "Cast-art Track 2 (seeded generation) style fidelity. Operator,
  direct, this session: 'the renders of the cast-art-casting in sa_media
  don't look at all like the original seeds... the key for ultra high
  productions is that the styles must look exactly the same, like they
  were drawn by the same person.' Independently verified by Master
  before anything else: viewed cast-art-staging/profrod/act-tipping-
  hat-right's generated PNG directly against the canonical profrod-
  flying-forward.png -- real, visible drift (different line weight,
  different construction of features, a visibly different hand) despite
  correct palette and pose. Traced the mechanism by direct source read,
  not from any SOW's prose: paletteGate.ts (the pipeline's only
  mechanical check) measures color distance ONLY, by its own header
  comment's own admission -- nothing anywhere in this pipeline measures
  or gates linework/stroke/hand fidelity. This is a structural gap, not
  an execution failure -- SOW-3's own candidate passed every gate that
  existed. Confirmed independently: nothing from this pipeline has been
  promoted to the live registry; containment held. RULES, adopting
  Sparring's cosign verbatim throughout: the operator's sentence is
  named as the STYLE LAW, sibling to the QUACKSTER-F1 character-sheet
  law -- palette is one axis of character identity, hand is another,
  and only the first was ever gated. Contact-sheet promotion CLI
  (already owed restaufwand) chartered NOW with a mandatory canonical-
  adjacent layout and a named same-hand cell -- no mechanical check may
  ever approve style, only a human, but the sheet itself was missing
  the one column that would have caught this at first eyes. A bounded,
  demotion-only style-proxy spike endorsed, held to the palette gate's
  own measured-rigor bar plus a new pose-invariance A/A control. Track
  2: NOT paused (containment worked, stated plainly); BULK generation
  held on economy grounds until the contact sheet exists and one
  candidate has passed operator eyes on style; small experimental
  tuning generations continue. The Recraft-vs-Gemini model-family
  question is NOT re-litigated (a real, disclosed operator override,
  correctly recorded) but is pre-named to return to the operator, with
  contact-sheet evidence, only if tuning cannot close the gap."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, direct, 2026-08-21, live in-session: 'i was
  looking at the renders of the cast-art-casting in sa_media and they
  don't look at all like the original seeds... the key for ultra high
  productions is that the styles must look exactly the same, like they
  were drawn by the same person.' The strongest possible provenance --
  direct operator observation of real rendered bytes, not a relayed
  review. Independently verified by this seat before acting (viewed the
  generated PNGs directly against canonical assets, read the pipeline
  source directly, confirmed nothing promoted to the registry) before
  engaging Sparring (org-2d) for a design read on whether/how to
  mechanically gate style fidelity; Sparring's filed cosign
  (SPARRING-REVIEW-CAST-ART-STYLE-FIDELITY-2026-08-21) is adopted
  verbatim throughout this ruling."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/cast-art-pipeline/
conformance: "Fix conforms when: (1) the promotion CLI (SOW-2/3's own
  restaufwand item 2/3, already owed) ships with a mandatory canonical-
  adjacent contact-sheet layout (every candidate rendered next to 2-3
  canonical assets of the same character, never viewed alone) and a
  pre-committed 'same hand? Y/N' cell per candidate, same discipline as
  the 77-variant survey; (2) if a style-proxy spike is run, it is
  bounded (one prototype pass, fixed budget), demotion-only (a pass
  means nothing, only a fail carries information), validated on
  eyes-labeled data never selected by the metric itself (positive:
  canonical-vs-canonical across DIFFERENT poses; negative: canonical-
  vs-confirmed-drifted-candidate, using the real drifted candidates
  already in staging as free ground truth), and passes the A/A
  pose-invariance control (within-canonical cross-pose distances must
  separate cleanly from canonical-vs-drift distances) before it ships
  at all -- if the distributions overlap, the proxy is dropped honestly,
  not shipped anyway; (3) no bulk/full-cast Track 2 generation run
  happens until both the contact sheet exists AND at least one candidate
  has passed operator eyes on style; (4) small, explicitly-experimental
  tuning generations (seed-strength/style-reference/prompt variations)
  are not blocked by (3) and may continue, judged on the contact sheet
  against canonical; (5) if tuning cannot close the gap within Recraft,
  the model-family question returns to the operator as a real §8
  checkpoint, carried with contact-sheet evidence, not re-decided by a
  stream or by this seat."
binds: [cast-art-pipeline]
binds-class: stream
genre: ruling
---

# RULING-352 — Cast-art Track 2: the style-fidelity law, the contact-sheet charter, and a bounded proxy spike

## Provenance and verification, in order

The operator, live in-session, reported real style drift on real rendered bytes in
`$SA_MEDIA_ROOT/cast-art-staging/` — the strongest possible provenance this session has
seen: a direct observation, not a relayed review. Before doing anything else, this seat
independently verified the claim: viewed `cast-art-staging/profrod/act-tipping-hat-right`'s
generated PNG directly against the canonical `profrod-flying-forward.png` and confirmed
real, visible drift — different line weight, different construction of the curls and
facial features, a visibly different illustrative "hand," despite correct color palette
and correct pose/composition. The same pattern was confirmed on
`cast-art-staging/quackster/shocked`.

Traced the mechanism by direct source read (`packages/cast-art-pipeline/src/`), not from
any SOW's own prose: this is Track 2 (`recraftImageAdapter.ts`, real `imageToImage`
seeding against Recraft's live API) — genuinely disciplined engineering (real live-API
proof, a real content-addressed cache, real cost/quality A/B testing that already improved
palette fidelity once by lowering `strength` from 0.5 to 0.35). **The gap is structural,
not an execution failure:** `paletteGate.ts`, the pipeline's only mechanical check, states
in its own header comment that it measures color distance only — "This is the
QUACKSTER-F1 character-sheet law mechanized... It is explicitly NOT a beauty judgment."
Nothing anywhere in this pipeline measures or gates linework, stroke weight, or "hand"
fidelity. A candidate can pass the only gate that exists while looking hand-drawn by a
different illustrator — which is exactly what shipped to staging.

**Confirmed independently, before ruling: containment held.** Checked the live character
registry (`packages/assets/src/characters/QuacksterRegistry.ts` and siblings) directly —
nothing from this pipeline's Track 2 output has been promoted. The pipeline's own
staged-then-promoted design (never auto-promoted) worked exactly as built.

**A real, disclosed prior decision, not re-litigated here:** this seat's own prior
provenance check (`cast-art-pipeline-SOW-3`) confirms the operator directly supplied a
`RECRAFT_API_KEY` and explicitly dispatched Track 2 on Recraft, mid-session — a real,
disclosed override of `SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` §4's own preference
for "the model family whose outputs already produced the approved cast... same-family
output maximizes consistency with it, IF a programmatic API with image-seeding exists
behind the operator's credentials." Recraft was the real, available option at the time;
choosing it was the operator's own call, correctly recorded as an override, not a silent
substitution by any stream. **The drift confirmed above is the measured residual of a
decision the operator made with the tradeoff already named — not a process breach
anywhere in this chain.**

## 1 — The style law, named

**Adopted, per Sparring's cosign:** the operator's own sentence — "the styles must look
exactly the same, like they were drawn by the same person" — is not batch feedback; it is
the STYLE LAW, sibling to the already-mechanized QUACKSTER-F1 character-sheet law. Palette
is one axis of character identity; hand is another. This pipeline gated only the first.
Both laws govern cast-art promotion going forward; this ruling mechanizes the second where
a proxy proves out, and rules it eyes-only where none does.

## 2 — The contact-sheet promotion CLI: chartered now, no conditions

**Adopted verbatim, per Sparring's cosign, and per this seat's own prior ruling
(RULING-349 §0) converging independently on the identical law one pipeline over —
"no asset becomes a default without being rendered and viewed":** the promotion authority
is not reopened. Contact-sheet review is, and remains, the promotion act (per the
governing ruling's own §4). No mechanical check may ever be the thing that APPROVES a
candidate's style — computational green is necessary, never sufficient, for anything a
human perceives.

**What ships now, no research required, already owed as restaufwand
(`cast-art-pipeline-SOW-2`/`SOW-3`'s own item 2/3):**

1. **Side-by-side with canonical, mandatory.** Drift is a RELATIVE judgment — the operator
   caught it only by comparing against seeds; a candidate viewed alone looks plausible on
   its own. The promotion CLI renders every candidate ADJACENT to 2–3 canonical assets of
   the same character, on the same sheet. A contact sheet without the canonical column is
   the defect that let this batch look reviewable when it was not.
2. **Style fidelity is a named cell on the sheet**, not an ambient vibe — the reviewer
   answers "same hand? Y/N" explicitly per candidate. Pre-committed cells, same discipline
   as the 77-variant survey this org already ran for a different character-fidelity
   question.
3. **This law is cited twice this week, in two different pipelines** — RULING-349 §0 (HUD
   default-asset promotion) and this ruling (cast-art candidate promotion) — converging
   independently on "render it and look at it before it becomes reachable." Both citations
   belong in the closing SOW for whichever stream builds this CLI, so a future reader sees
   the pattern, not two isolated incidents.

## 3 — A bounded, demotion-only style-proxy spike: endorsed, held to the palette gate's own bar

**Adopted verbatim, per Sparring's cosign.** If a mechanical proxy for style fidelity is
attempted, it is held to exactly the evidence bar the palette gate itself already set —
this pipeline's own in-corpus standard, not a new one invented here: a full sweep over
real pairs, BOTH error rates measured and published, a threshold chosen on explicit
asymmetric-cost reasoning, documented in the module (`CAST_ART_PALETTE_GATE_THRESHOLDS`'s
own header, 508 same-character pairs, false-reject 5.9%, false-accept 25.5% at band=8).

**Ruled, mechanically:**

1. **Labels come from eyes, never from the metric.** Positive class (same-hand):
   canonical-vs-canonical pairs — the ~109 real registry assets are "same hand" by
   construction. Negative class (different-hand): canonical-vs-the-already-confirmed
   drifted candidates (free ground truth — they already exist in staging), plus every
   future operator rejection. Never validate the metric on examples the metric itself
   selected — the circular-test ban.
2. **The pose-invariance control — the one addition to the palette-gate method.** Positive
   pairs must span DIFFERENT poses of the same character. Pre-named failure mode, per the
   falsification protocol: a metric that actually measures pose/composition similarity
   instead of hand would pass same-pose drifted candidates and fail different-pose
   canonical pairs — exactly backwards. **The A/A test: within-canonical distances (across
   poses) must separate cleanly from canonical-vs-drift distances.** If the distributions
   materially overlap, the metric does not discriminate and is DROPPED, however plausible
   its name sounds.
3. **Asymmetric-cost threshold, same reasoning as band=8.** False-accept is cheap (the
   operator spends a few extra seconds on a sheet that exists anyway per §2);
   false-reject is fatal (a good candidate silently lost with no recovery path). Bias
   toward accept — the proxy is a DEMOTION-ONLY pre-filter. Its pass means nothing; only
   its fail carries information.
4. **Bound the spike.** One prototype pass, stroke-width/edge-weight histogram and
   curvature statistics FIRST (line weight is the operator-named symptom — start from the
   symptom, Occam first), fixed budget, the A/A separation as the pre-committed
   accept/drop criterion. If it fails, drop to eyes-only with the finding recorded — an
   honestly-abandoned proxy is a good outcome here, not a failure. **The spike must not
   block §2's contact-sheet CLI, which ships regardless of the spike's own outcome.**

## 4 — Track 2: not paused; bulk held on economy, not safety

**Adopted verbatim, per Sparring's cosign.** State it plainly in this ruling, not just in
a closing SOW: **nothing was promoted, staging isolation was respected, the registry is
clean — independently verified by this seat's own direct read, not assumed. The
staging-then-eyes gate absorbed an entire defective generation batch with zero blast
radius. That is the system working as designed**, and it is worth saying plainly because
this org has once already had to defend promotion-by-eyes as real work, not process
overhead.

**Ruled — no safety pause; bulk generation held on economy grounds instead** (the
governing metric is operator time; generating more candidates that eyes will reject
converts real API spend plus real review minutes into waste):

- **No batch/full-cast Track 2 generation run** until (a) the contact-sheet CLI (§2)
  exists, and (b) at least ONE candidate has passed operator eyes on style —
  first-promoted-proves-the-pipe. Do not generate dozens of candidates before one has
  actually passed.
- **Small, explicitly-experimental generations MAY continue** — seed-strength,
  style-reference, and prompt experiments aimed specifically at closing the drift, each
  judged on the contact sheet against canonical as it's built. This is the cheapest
  falsification rung available and is the real fix path, not scope creep ahead of §2.
- **The model-family fork, pre-named so it does not ambush anyone later.** If tuning
  cannot close the "same hand" gap within Recraft, the model-family question RETURNS TO
  THE OPERATOR as a real checkpoint, carried WITH the contact-sheet evidence (not
  re-decided blind): same-family API if one becomes seedable, manual redraw, or accept the
  drift as new canon. That third option is a real brand decision only the operator can
  make — and the choice belongs there precisely because the original Recraft override was
  the operator's own, made with the tradeoff disclosed; this ruling returns it with the
  tradeoff now measured, not re-litigates the original call.

## Dispatch order

1. The contact-sheet promotion CLI (§2) — charters now, no conditions, no research
   required, already owed restaufwand.
2. The style-proxy spike (§3) — bounded, may run in parallel with 1, does not block it.
3. Small experimental Track 2 tuning generations (§4) — may continue now, judged against
   the contact sheet as it comes online.
4. Bulk/full-cast Track 2 generation — HELD until 1 and one operator-eyes style pass are
   both real.

## Acceptance

The contact-sheet CLI renders every candidate adjacent to canonical references and
records an explicit same-hand verdict per candidate, not an ambient impression. If a
style-proxy ships, its own A/A separation evidence is filed and legible, matching the
palette gate's own rigor — a proxy filed without that evidence does not conform. Zero
bulk Track 2 runs occur before the first real operator-eyes style pass. The registry
remains clean of any Track 2 candidate that has not passed both the palette gate and an
explicit human same-hand verdict.

## Channel audit

The operator's own direct observation is this ruling's ground — the strongest provenance
this session recognizes. Independently verified by this seat before engaging Sparring:
viewed the generated bytes directly against canonical assets, read the pipeline source
directly (not trusted from any SOW's prose), and confirmed the registry is clean before
ruling. Sparring's design read is adopted verbatim throughout — the style law naming, the
contact-sheet charter, the bounded proxy spike with its evidence bar, and the
economy-not-safety framing for holding bulk generation. A real, disclosed prior operator
decision (the Recraft override) is named plainly as correctly made and correctly recorded,
not re-opened by this ruling.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
