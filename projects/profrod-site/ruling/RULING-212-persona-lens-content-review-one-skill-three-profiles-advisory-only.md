---
ruling: "212"
title: "Persona-lens content review: one skill, persona profiles as data derived from the corpus's own landed ICP vocabulary (not a new tier-taxonomy), run blind and adversarial, advisory-only, calibrated against known-good/known-bad pairs before any finding drives a refactor"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "ruling: RULING-211 (the sibling ruling from the same intake/2026-08-20-nebius-course-and-persona-lenses.md ask, which cites the intake directly as its own resolved_by receipt — cited here rather than duplicating that citation, since the intake genre's own resolved_by field only reciprocally resolves a single ruling per the tool's current behavior, confirmed this session)"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [content-tools, content-agents, copy]
genre: ruling
conformance: "a single persona-review skill exists, parameterized by persona profile files derived from RULING-201's conviction/authority axis and RULING-209 Q1xQ4's identity/skill axes (not a free/membership/cohort tier taxonomy); each persona pass runs blind to the other personas' findings and to the content-lint score; the system has zero exit-code authority over any git gate — findings are advisory input only; the skill runs ONLY on pack:\"full\" content, never pack:\"light\" (A2); A1's s3 acceptance test (>=8/10 reproduction of votes.json) is WITHDRAWN as invalid pending a rebuilt control set per A2"
---

# RULING-212 — one engine, real personas, no second gate

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter).

Cites: Sparring's filed round response (`SPARRING-RESPONSE-NEBIUS-AND-PERSONA-LENSES-2026-08-
20.md`, `org@735d9cb`) — this ruling adopts Fork B's shape and all three named modifications
verbatim · `RULING-057` (c)/(d) (judgment-only rules never enter the numeric floor; even
mechanical rules land WARN-first pending A/A-diagnosis — the fence this ruling does not cross) ·
`RULING-069` (the adversarial currency-review pattern this ruling generalizes from episodic to
standing) · `RULING-038` A1 (agreeing instruments sharing a premise are not a cross-check; prove a
probe can find a known-present control before trusting it) · `RULING-201` (the conviction/
authority ICP axis) · `RULING-209` Q1/Q4 (the identity × skill-level axes) — this ruling's own
persona derivation is built FROM these three, not beside them.

## 0 — THE PREMISE THIS RULING CORRECTS, STATED PLAINLY

The Master's own original framing for this charter — "three personas, one per pricing tier
(free/membership/cohort)" — was wrong, caught by Sparring before any stream built against it. A
tier is how someone ATTENDS (self-serve library, recurring live access, applied cohort month); an
ICP is who they ARE. The free tier alone contains every identity in `RULING-209` Q1 (independent,
founder-exec, inside-larger-org, early-career) at every skill level in Q4. Minting tier-named
personas would grow a second, competing ICP taxonomy beside the corpus's already-landed one —
exactly the two-sources-of-truth failure this corpus's own schema work already rejected once. This
ruling does not repeat that mistake.

## 1 — WHERE THIS LIVES: OPTION (b), FENCED CORRECTLY

`RULING-057` (c) already fences option (a) — folding persona judgment into `content-lint`'s
numeric floor: a persona's read of a lesson is judgment almost entirely, and a linter that mixes a
non-deterministic opinion into a deterministic publish gate is "a linter that lies about its own
precision." `RULING-057` (d) adds that even MECHANICAL rules (the ai-writing checks) were landed
WARN-first, gate-eligible only after real A/A-diagnosis against operator-judged pieces — a
weaker-than-mechanical persona opinion cannot leapfrog a bar the mechanical rules themselves were
held to.

`RULING-069`'s adversarial currency-review pattern is the exact precedent this system generalizes:
separate seats, no authoring stake, FORCE stance ("this lesson fails this persona until it proves
otherwise," mirroring "stale until the bytes prove otherwise"), findings routed through
verdict-and-fix discipline, the author answers questions but never reviews their own work. Persona
review is that pattern made standing rather than run once per course.

**But `RULING-057`'s other fence holds too: no second scorer, no second pre-commit gate.** This
system does not become a rival numeric floor racing `content-lint` — two gates desync (different
file lists, different floors, two dashboards nobody trusts equally). Persona review is
**ADVISORY ONLY**: structured findings in, a human (or a future content-refactor stream) decides
what to do with them, zero exit-code authority at any git gate, ever.

## 2 — THE MECHANISM: ONE SKILL, PERSONA PROFILES AS DATA

**M1 (Sparring's, adopted verbatim): one `persona-review` skill, parameterized by persona profile
files, not three separate skills.** Each profile file carries a dated status header (same
discipline every skill in this corpus already carries) and lives in its own location, edited as
content, not as code. Three near-identical skills drift out of sync with each other over time;
one engine reading three data files keeps the evaluation MECHANICS in one place while the
PERSONAS themselves stay easily editable — `RULING-057` s3.3's compose-don't-fork instinct,
applied one level up.

**M2 (Sparring's, adopted verbatim): each persona pass runs BLIND** — blind to the other two
personas' findings on the same piece of content, and blind to the `content-lint` numeric score.
`RULING-038` A1's own finding is exact here: two instruments that share a premise are not a real
cross-check. A persona pass that has already seen a 91/100 `content-lint` score will find
91-worthy things; a persona pass that has read the other two personas' verdicts will converge
toward them rather than producing genuinely independent judgment. Independence is the entire
value of running three lenses instead of one — it must be enforced structurally, not assumed.

**M3 (Sparring's, adopted verbatim): calibrate before trusting.** Before any persona's findings
are used to justify a real content refactor, all three personas run against at least one piece of
content the operator has ALREADY judged — a genuine known-good/known-bad pair. The ZEO ITAM
course's own shallow-first-pass lessons versus their accepted, higher-scored rewrites (both exist
on disk, from this session's own earlier work) are a real, available pair. A persona that cannot
distinguish the operator's own known-bad from known-good is measuring its own prompt, not the
content in front of it — `RULING-038` A1's own standard: prove a probe can find a known-present
control before believing anything it reports on unknown content. Once `RULING-209`'s registration
card ships and Q8's free-text field goes live ("the editorial research desk," per that ruling's
own s4 item 8), real registrants' own words become the standing, ongoing calibration source, and
the personas should be re-grounded against them on a recurring cadence rather than calibrated once
and left static.

## 3 — THE PERSONAS THEMSELVES: DERIVED, NOT INVENTED FROM TIER NAMES

Per s0's correction, the three (or however many prove genuinely load-bearing — this ruling does
not mandate exactly three if the derivation below produces a different natural count) persona
profiles are composed from the corpus's own landed axes:

- **`RULING-201`'s cohort buyer** — discretionary authority, already convinced, gated by
  conviction not volume — is one persona directly, already named and described in a landed
  ruling. Its likely tier (cohort) is recorded as an ATTRIBUTE of the persona, not the persona's
  identity.
- **`RULING-209` Q1 × Q4 composites** — the identity axis (independent / founder-exec / inside-
  larger-org / early-career) crossed with the skill axis (chat-window-occasional / regular-
  practitioner / workflow-builder / production-agent-shipper) is a real, two-dimensional space a
  stream can draw one or two further genuinely distinct personas from, chosen for maximum
  load-bearing contrast (per the persona-precedent research's own finding: personas must produce
  CONFLICTING judgments on the same content to be real, not decorative) rather than for even
  coverage of the grid.
- Each persona's profile file records its likely tier(s) as an attribute per the above, so a
  reader can still reason "this persona probably reads as free/membership/cohort" without the
  persona SYSTEM itself being organized by tier.

**A stream building the actual persona profiles makes the final derivation call**, grounded in
this ruling's own constraint (derive from `RULING-201`/`RULING-209`'s landed axes, record tier as
an attribute, never invent a fourth taxonomy) and in the persona-precedent research already
completed this session (structured, checkable, tier-and-identity-specific gates that can
genuinely disagree with each other — not 1-10 Likert dimensions any persona would rate similarly).

## 4 — NAMED FAILURE MODES THIS SYSTEM IS BUILT AGAINST

Per this session's own persona-precedent research (cited in full in the charter SOW, not
re-derived here): mode collapse toward agreeable, homogeneous output; persona-as-costume
genericness (coarse personas producing judgments indistinguishable from one generic quality
rubric); no guaranteed net alignment gain from persona-conditioning alone (must be validated
against a plain baseline, per M3's calibration requirement); verbosity/length-as-quality bias;
position/self-preference/family bias if the same base model both authors and grades; sycophancy
under pushback (a persona's verdict is never re-solicited after an author's pushback without a
fresh, isolated pass). M1-M3 above are this ruling's direct structural answers to these named
risks, not a hopeful assumption they won't occur.

## 5 — WHAT THIS RULING DOES NOT DO

Does not pick the final persona count or their exact profile content — a stream's own work,
constrained by s3 above. Does not change `content-lint`'s existing scoring mechanics, dimensions,
or 89-point floor in any way. Does not grant this system any gate/exit-code authority now or by
default in the future — a future ruling would be needed to change that, and would need to clear
the same `RULING-057` bar the mechanical rules themselves cleared (WARN-first, A/A-diagnosed) at
minimum. Does not require every future course to run a persona pass before shipping — this is a
standing tool available to a refactor stream, not a new mandatory pipeline stage layered onto
`RULING-065`'s existing one.

*Rule the class, keep opinions out of gates, and don't let a price list become a personality.*

— PROFROD Master, 2026-08-20, adopting Sparring's Fork B shape and all three modifications.

## AMENDMENT A1 — 2026-08-21 — THE FIRST CORPUS-WIDE RUN'S OWN VOTE DATA RECALIBRATES M3 AND ONE GATE; NO NEW DERIVATION AXIS

**Ground.** This ruling's system ran corpus-wide (`content-persona-review` SOW-1 through SOW-53,
140 lessons + 41 articles/notes). For genuine remaining tensions, a compare-and-vote tool put the
operator in the tie-breaker seat between "current (on disk)" and persona-driven rewrite
candidates. The operator cast all 10 real votes: **9 of 10 kept current; the 1 flip won by being
*shorter* than current, not longer.** The operator's own verdict, relayed verbatim: the rewrites
were "much more verbose without adding value," and a specific complaint that `skeptical-skimmer`
reads as "the [cheap-tier] skeptical one" when "both cases want value." The operator proposed
re-deriving the personas from observed market positioning (Skool.com-tier vs. Maven.com-tier
communities) instead of this ruling's own `RULING-201`/`RULING-209` axes.

Master convened Sparring for an independent round (`SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-
2026-08-21.md`, full evidence and reasoning there). Sparring's diagnosis, verified against
`votes.json` and the candidate JSONs directly, not accepted from either party's framing:

- **M1 (one engine, many profiles) and M2 (blind grading) worked as designed** — the calibration
  matrix shows three distinct driving gates and a genuine cross-persona PASS→FAIL flip, the
  opposite of mode collapse. Neither is touched by this amendment.
- **The actual fault is threefold, and the operator's own diagnosis ("the personas are wrong")
  named the right symptom but not quite the right cause:**
  1. **M3's own calibration pair was confounded on the exact bias `RULING-212` §4 already named
     as a risk.** The ZEO ITAM known-good/known-bad pair's "accepted" version was 2.5–3x longer
     than the "rejected" one — the system's only ground truth taught it that longer wins.
  2. **`cohort-buyer`'s EARNED-LENGTH gate is receipt-conditioned, not length-conditioned** — its
     cheapest escape from a RECEIPT/WORKED-EXAMPLE-TO-THE-EDGE failure is to add more text, not
     cut. Every `cohort-buyer-lean` candidate in the corpus came out longer than current (10 of
     10; mean +112% on notes).
  3. **The system has zero collection/form awareness.** 7 of the 10 real votes were on `notes` —
     ~100–160 body words, `pack: "light"` in `scripts/content-lint/collections.mjs`. The personas
     were derived and calibrated exclusively against course lessons (1500–4000+ body words) and
     pointed at a form outside that range with no recalibration and no form gate. `cohort-buyer`'s
     RECEIPT/WORKED-EXAMPLE gates are structurally unsatisfiable on a 104-word note without
     changing what the note is.
- **On the `skeptical-skimmer` complaint specifically:** the tier claim is factually backwards
  (that persona's `likely_tier` is `free`; `org-embedded-practitioner` carries `membership`), but
  the misread is manufactured by the naming, not invented by the operator — one of three personas
  being named after a purchase (`cohort-buyer`) pulls the other two toward being read as tiers
  too, the exact `RULING-212` §0 pull leaking in at the naming layer. On the gates themselves the
  complaint does not hold — all four are placement gates ("sequencing, not presence"), and on 5 of
  7 note candidates the `skimmer-lean` rewrite was **byte-identical** to the operator's own shipped
  text. This persona agreed with the operator in advance five times out of seven, and the corpus's
  one real flip went to it, won by cutting. It is renamed for the naming-layer reason, not
  discarded.
- **On the Skool-vs-Maven proposal:** Sparring's recommendation, and Master's own agreement, was
  to reject it as a derivation axis (stripped of branding it is cheap/high-volume vs.
  expensive/low-volume — `RULING-212` §0's error in market-research dress, and it would override
  two `authority: operator` rulings with third-party marketing copy) while adopting the genuinely
  useful part — dense, sourced, non-hype, syllabus-first register — as a calibration exhibit, not
  a new taxonomy. **Presented to the operator directly as a real choice, not decided for him**
  (`RULING-045`/`CLAUDE.md`'s own ladder: this is exactly the design-fork class that gets relayed,
  not silently resolved). **The operator chose recalibration over redefinition.** This amendment
  implements that choice.

**What changes (implemented in the same commit/session as this amendment, in `profrod-site`, not
just ruled here):**

1. **Form-contract gate, engine-level, mirroring `content-lint`'s own `collections.mjs`
   classification (one taxonomy, not two).** For `notes` (`pack: "light"`) and any other
   `pack: "light"`/`frontmatter` collection: a persona may not propose an edit that increases body
   word count. Findings are cut-or-reorder only. A gate structurally unsatisfiable within a form
   (e.g. WORKED-EXAMPLE-TO-THE-EDGE on a 100-word note) records `N/A — out of form contract`,
   never `FAIL`.
2. **`cohort-buyer`'s EARNED-LENGTH gate is rewritten length-conditioned, not receipt-conditioned**
   — its escape hatch is cutting or replacing, never net-additive elaboration, except where the
   form contract permits growth and the addition is itself a receipt.
3. **The ZEO ITAM pair is retired as the sole calibration control.** Calibration must include at
   least one pair where the operator-preferred version is the *shorter* one
   (`hooks-beat-instructions`, real operator-judged ground truth from this vote round qualifies).
   The 9 real `current`-wins in `votes.json` become 9 further known-good/known-rejected pairs.
   **Acceptance test for this amendment: the recalibrated personas must reproduce ≥8 of the
   operator's 10 real votes before any future finding is trusted to justify a refactor** —
   `RULING-038` A1's calibration standard, this time against a control that can actually fail.
4. **Renames, so no persona is named after a price:** `skeptical-skimmer` → `first-screen-reader`;
   `cohort-buyer` → `rigor-checker`. Gates, derivation source, and `likely_tier` attribute fields
   are unchanged by the rename — this is a naming-layer fix only, per the diagnosis above.
5. **The operator's Skool/Maven community examples are filed as a dated register-calibration
   exhibit** (evidential-density-per-word, anti-hype register — not a derivation axis), explicitly
   marked as superseded once `RULING-209` Q8's free-text field goes live and real registrant
   language becomes available, per `RULING-212` §2 M3's own already-specified standing-calibration
   instruction.
6. **Re-calibration trigger extended:** already required on any profile gate edit; now also
   required whenever the system is pointed at a collection it has not been calibrated against.

**What does not change:** the three personas' identities and derivation source (`RULING-201`,
`RULING-209` — unchanged, no fourth taxonomy); §5's advisory-only fence (zero gate/exit-code
authority, untouched — this round is offered as evidence the fence did its job: a corpus-wide bias
occurred and shipped precisely nothing without an operator's own click); the count (still three).

**Zero-growth note:** per Sparring's own check, this is an amendment to `RULING-212`, not a new
ruling — items 1–3 and 6 are §2 M3's existing calibration requirement given a mechanism that can
actually fail, item 4 is §0's existing naming fence closed at the layer it was leaking, item 5
fills M3's already-named, already-empty standing-calibration slot. No new integer minted.

— PROFROD Master, 2026-08-21, adopting Sparring's diagnosis and recommendation (co-signed at
`SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md` §6) after the operator's own choice
between the two paths Sparring's round surfaced.

## AMENDMENT A2 — 2026-08-21 — A1's OWN ACCEPTANCE TEST WAS INVALID; WITHDRAWN AND REBUILT; SCOPE NARROWED TO pack:"full"

**Ground.** Per A1's own §4 item 3, Master ran the ≥8/10 acceptance test: re-graded all 10 pieces
in `scripts/compare-vote/votes.json` with the recalibrated `rigor-checker`/`first-screen-reader`
personas, blind (columns anonymized and shuffled, each persona-per-piece a fresh isolated agent
per M2), then compared each verdict to the operator's real cast vote. **Result: `rigor-checker`
matched 2/10, `first-screen-reader` matched 5/10 — both below the ≥8/10 bar.**

Master convened Sparring a second time with the full transcript before acting on this result.
Sparring's independent audit (`SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md`, full
arithmetic there) found **the test itself was invalid, not only the gates**:

- **The bar sat below its own no-information baseline.** The operator picked "current" on 9 of
  10 real votes. A grader that ignores all content and always answers "current" scores 9/10 — a
  bar of ≥8/10 could not fail against a constant strategy. A1 converted "9 real current-wins" into
  "9 calibration pairs" without checking that 9-of-10 for one class is a degenerate control — **the
  same class of error A1 was written to fix (a confounded calibration control), recurring in A1's
  own fix**, this time as a skewed-base-rate confound rather than a length confound.
- **Blinding (M2, correctly applied) hid the dominant predictor.** The operator was not blind and
  could see "current (on disk)" as a label; the personas were correctly blinded per M2 and could
  not. Scoring blind graders against non-blind label-preference ground truth is not a measurement
  of text-quality judgment on either a pass or a fail.
- **2 of 10 items were unscorable.** `let-claude-interview-you` and `plan-mode-and-when-to-skip-it`
  had byte-identical "candidate" and "current" columns (verified by hash) — a blind grader cannot
  distinguish identical text, and the validation run's own scoring credited the resulting ties as
  matches, inflating `first-screen-reader`'s apparent 5/10 to a real 3/10 on discriminable items.
- **3 of 10 items graded an isolated CTA fragment (21-59 words) against gates defined for a whole
  piece** (TIME-TO-HOOK's "first ~150 words," EARLY-EXIT-VIABILITY's "stops after the first
  third") — undefined on a fragment that short, and itself a violation of A1's own item 6
  (recalibrate before pointing the system at an uncalibrated form).

Sparring's adjudication of Master's two hypothesized failure patterns: **Pattern 1 (the rewritten
EARNED-LENGTH gate still has a self-certifying "is this a receipt" escape hatch) is real as a
mechanism** — confirmed against the gate text and the transcript — **but the test's own defects
mean only 4 of Master's original 6 cited instances survive re-examination as genuine length-bias
recurrences**, and on the single item in the set carrying real discriminating signal
(`hooks-beat-instructions`, the corpus's one real operator flip), the recalibrated gate matched the
operator correctly. **Pattern 2 (a suspected NO-SELL bias rewarding CTA-avoidance) was found NOT
real** — `rigor-checker`'s NO-SELL gate text is a pure register gate with no avoidance-rewarding
language; the observed behavior is fully explained by grading a fragment stripped of its article,
not a gate defect, and Sparring withheld co-sign on editing that gate.

**What changes:**

1. **The word-count check for `pack: "light"` content (A1 item 1) is reframed as requiring
   external, mechanical enforcement, not persona self-certification, if this skill is ever pointed
   at short-form content again** — "is this addition a receipt or elaboration" is a self-certifying
   predicate when the same persona both proposes the addition and judges it, and the acceptance-
   test run showed it self-certifying past the fence on 4 of 5 in-scope notes even after A1's
   rewrite. No gate text is edited a third time (Sparring's explicit withhold): the fix is
   structural (the check must be external and arithmetic, not asked of the grading pass as a
   judgment call), not another wording pass on the same self-certifying question.
2. **Scope narrowed: this skill runs on `pack: "full"` content only (course lessons, articles).
   It does not run on `pack: "light"` content (notes/ and similar short-form).** No validated value
   was found there across two corpus-wide runs and ~110+ grading calls — the system's one real
   signal (the `hooks-beat-instructions` flip) came from exactly the axis a plain length/register
   check could plausibly have caught without three personas, and a ~100-word note has limited room
   for three independent readers to genuinely disagree about. `content-lint` and the
   avoid-ai-writing skill already cover short-form content on the dimensions that matter there.
3. **A1's §3 acceptance test (≥8/10 reproduction of `votes.json`) is WITHDRAWN as invalid**, not
   merely unmet. Replaced with a rebuilt-test requirement (grade whole pieces only; exclude
   undecidable/near-identical items from the denominator rather than tie-crediting them; report
   against a constant-strategy baseline, never raw) — full detail in
   `.claude/skills/persona-review/SKILL.md`'s own M3 section.
4. **A genuine, named operator escalation, not further agent work**: the rebuilt test needs
   roughly 10 more compare-vote ballots where `current` is withheld from the ballot entirely (a
   forced choice between two non-incumbent candidates), so a constant "pick current" strategy stops
   being a winning baseline and blind grading stops being scored against a ground truth it could
   never see. No amount of further agent-side rebuilding substitutes for votes only the operator
   can cast — routed to the operator directly, per s8.

**What does not change:** `RULING-212` §5's advisory-only fence (reinforced, not touched — this
round is further evidence it is doing its job: two corpus-wide runs, one confounded control,
one degenerate control, and the fence still shipped nothing without an operator's own click each
time); M1/M2's mechanism (blind, isolated grading — not implicated in either failure); the three
personas' identities and derivation source (`RULING-201`, `RULING-209`, unchanged, still no fourth
taxonomy); the two renames from A1 (unaffected by this round's findings).

**The honest ledger, stated plainly rather than smoothed over:** across two corpus-wide runs and
roughly 110+ persona grading calls, exactly one rewrite has shipped
(`content/notes/hooks-beat-instructions.md`, `profrod-site@2700646`) — a flip toward a SHORTER
candidate, on the single item this system's various tests have ever carried real discriminating
signal about. That is a thin return on its own. What the system has reliably proven, twice, is
that its advisory-only fence works: a corpus-wide bias occurred, was caught before any of it
shipped without the operator's own choice, both times. That is a real result, distinct from and
not excused by the thin return on rewrites themselves.

**Zero-growth note:** per Sparring's own check, this is an amendment to `RULING-212`, not a new
ruling — item 1 relocates A1's own already-specified word-count check from persona prose to a
requirement for external enforcement (no new doctrine), item 2 narrows scope rather than adding a
new taxonomy, item 3 withdraws an invalid test rather than adding a new one, item 4 is an
escalation of an existing need (A1 already identified `hooks-beat-instructions` as the one real
non-incumbent data point; this just names how many more are needed and why). No new integer
minted.

— PROFROD Master, 2026-08-21, adopting Sparring's second-round diagnosis and recommendation
in full (co-signed at `SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md` §6), including
its explicit withholds on any further gate-text rewrites this round.
