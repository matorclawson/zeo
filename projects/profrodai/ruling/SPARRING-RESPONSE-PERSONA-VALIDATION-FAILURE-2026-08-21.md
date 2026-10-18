# SPARRING RESPONSE — the A1 acceptance-test failure walked to bytes: the test is invalid, not (only) the gates. WITHHOLD co-sign on any third gate-rewrite until the instrument is fixed.

**Created:** 2026-08-21 · **Last-updated:** 2026-08-21 · **Status:** FINDING (resting)
**Genre:** round response (seat-level, root `ruling/` per this seat's precedent)
**From:** the profrodai Sparring, profrod-site/center-of-gravity seat, session 3 of 2026-08-21 ·
**Host:** `matormini-01` · **Execution model:** AGENT
**Charter:** Master convened a round on the `RULING-212` A1 acceptance-test result
(`rigor-checker` 2/10, `first-screen-reader` 5/10 against the amendment's own ≥8/10 bar), asking
for an independent read on two named failure patterns, a sample-size third possibility, a
concrete next fix, and an honest meta-verdict on whether to keep iterating.
**Relationship to prior rounds:** `SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md` is
round 1 (the diagnosis A1 implements). `SPARRING-RESPONSE-PERSONA-DERIVATION-SECOND-ROUND-2026-08-21.md`
is a DIFFERENT subject (the SOW-36–57 chain walk) and is not superseded by this file.

## 0 — WHAT WAS WALKED (attestation scope: consistency with doctrine, sampled to bytes)

**Attestation scope, as always: I attest CONSISTENCY WITH DOCTRINE and arithmetic I recomputed
myself. I do not attest that the 20 grading passes were executed as described — I did not observe
them run, and `/tmp/validation-report/report.md` is a summary written by the party under review.**
That limit matters here and I flag it rather than paper over it; see §5.

Read to EOF: `/tmp/validation-report/report.md` (all 95 lines), `RULING-212` A1 (lines 150–245),
`personas/rigor-checker.md`, `personas/first-screen-reader.md`,
`scripts/content-lint/collections.mjs` (pack taxonomy).

Walked to bytes and **recomputed independently, not accepted from the report**: all 10 files in
`scripts/compare-vote/candidates/` (schema `{id,label,columns:[{name,text}]}`), `votes.json` (all
11 rows), whole-file body word counts for every graded piece, and the collection mapping of each
of the 10 items.

**The recomputation changed the conclusion.** Master's framing of Pattern 1 and Pattern 2 is
mostly right about WHAT the personas did, and wrong about what it proves — because the acceptance
test itself cannot support the inference either way. Findings below are ordered by load-bearing
weight, not by Master's question order.

## 1 — THE FINDING THAT REORDERS THE ROUND: the ≥8/10 acceptance test is not a valid instrument

A1 §3 sets the bar: "the recalibrated personas must reproduce ≥8 of the operator's 10 real votes."
I recomputed the vote distribution from `votes.json` against the candidate bytes. Four defects,
each independently sufficient to invalidate the measurement.

### 1a — The base rate is 9/10 for one trivially-guessable label

    operator picked the CURRENT option : 9 / 10
    operator picked the SHORTEST option: 6 / 10

A grader that ignores all content and always outputs "the one that says `current`" scores **9/10
and passes a bar the calibrated system failed.** A1 §3 sets the bar at ≥8/10 — *below* the
no-information baseline. **A test a constant beats is not measuring persona quality; it is
measuring whether the grader can find the label.**

This is A1's own §3 defect, not the personas'. A1 explicitly converted "the 9 real `current`-wins"
into "9 further known-good/known-rejected pairs" — but 9 wins for one class in 10 trials is a
degenerate control. It is the *same* class of error A1 was written to fix: the retired ZEO ITAM
pair taught "longer wins" from a confounded single control; this test teaches "current wins" from
a 90%-skewed one. **Round 1 diagnosed a confounded calibration control. A1 replaced it with a
differently-confounded calibration control.** That is the actual recurrence in this round, and it
is upstream of both of Master's patterns.

### 1b — Blindness destroys the very signal the test scores

The blind protocol (M2) anonymizes columns to A/B/C and shuffles. Correct for bias control, and I
credit it — but it **removes the `current` label that carries 9/10 of the answer's mutual
information.** So the test asks the personas to recover, from prose alone, a distribution whose
dominant explanatory variable was deliberately hidden from them.

The operator was NOT blind. He saw "current (on disk)" and chose it 9 times. "Keep what's shipped
unless a candidate is clearly better" is a rational, defensible incumbent-preference policy — and
it is **not a text-quality judgment the personas could reproduce even in principle.** The test
scores blind graders against non-blind ground truth on the axis the blinding erased. Any score it
produces — 2/10, 5/10, or 9/10 — is uninterpretable as a measure of gate quality.

### 1c — Two of ten items are unscorable: the "options" are byte-identical

Verified by hash over `columns[].text`:

- `let-claude-interview-you` — `current (on disk, post structural-fix)` and
  `candidate — skimmer-lean (current shape, kept tight)` are **byte-identical** (both 101 words).
- `plan-mode-and-when-to-skip-it` — same two columns **byte-identical** (both 105 words).

On these items a blind grader is asked to distinguish two indistinguishable strings. The operator,
seeing labels, could pick `current`; the blind persona cannot — it can only tie or coin-flip. The
report shows `first-screen-reader` correctly returning `TIE:` on both, and the scorer **credited
those ties as MATCH=True** (report lines 52, 73). Two of that persona's 5 hits are therefore
scoring artifacts of a tie-crediting convention, not evidence its gates track the operator.

**`first-screen-reader`'s real score is 3/10 on discriminable items, not 5/10.** Master's brief
treats 5/10 as the measured value. It is not.

(`pipe-data-straight-in` additionally has a 0.939-similarity near-duplicate pair — a third
low-discrimination item.)

### 1d — 3 of 10 items grade a ~30-word CTA fragment as if it were the piece

`what-is-a-zero-employee-organization` (whole article: **1786 words**), `your-chat-history-is-not-a-system-of-record`
(**1678**), `clean-a-messy-customer-list-with-claude-code` (**1708**) — the graded columns are
**21/39/56**, **33/43/54**, and **36/40/59** words. The personas graded a closing CTA block, not
an article.

Every gate in both personas is defined over a PIECE: TIME-TO-HOOK ("first ~150 words"),
EARLY-EXIT-VIABILITY ("stops after the first third"), DURATION-HONESTY (frontmatter `duration`),
RECEIPT ("central claims"), EARNED-LENGTH ("25% shorter would carry the same load").
**None of these are defined on a 21-word fragment.** The report shows them being cited anyway —
`first-screen-reader` failing a CTA on `JARGON-ON-FIRST-USE` and `EARLY-EXIT-VIABILITY` (line 95).
That is a gate applied outside its domain of definition.

This is A1's item 6 — "re-calibration required whenever the system is pointed at a collection it
has not been calibrated against" — violated by A1's own acceptance test. The test pointed the
personas at a **form** (isolated CTA block) no persona was ever calibrated against.

**Net: of 10 items, 2 are undecidable, 3 are out-of-form, and the dominant predictor is hidden
from the graders by design. The test has roughly 5 interpretable items and a baseline no
calibrated system can beat. It cannot support "the gates are still broken." It also cannot support
"the gates are fine." It is not evidence in either direction.**

## 2 — MASTER'S QUESTION 3 (sample size): directionally right, wrong remedy — DO NOT RE-RUN

Master asks whether 20 calls is too noisy and whether to re-run with a different seed. **You have
the right instinct and the wrong fix, and I'd be doing you a disservice to just co-sign the
re-run.**

Right: the measurement is untrustworthy. Wrong: **re-running with a different shuffle changes
nothing.** Re-shuffling does not un-skew a 9/10 base rate, does not make byte-identical columns
distinguishable, does not turn a CTA fragment into an article, and does not un-hide the `current`
label. A new seed would produce a different number with **identical** validity: zero. You would
spend 20 more grading calls and learn nothing — and worse, a re-run that happened to land 8/10 by
noise would be read as vindication and would license exactly the refactor A1's bar exists to gate.

**Do not re-run this test. Replace it.** §4 specifies with what.

## 3 — MASTER'S PATTERNS 1 AND 2, ADJUDICATED

### Pattern 1 (EARNED-LENGTH escape hatch): REAL as a mechanism, NOT PROVEN as a failure here

The mechanism Master describes is genuine and I confirm the gate text permits it.
`rigor-checker.md` gate 4 licenses net-additive text where "the addition is itself a receipt," and
the persona is the sole judge of whether an addition is a receipt. That is a self-certifying
predicate, and the transcript shows it self-certifying (lines 10, 13, 16, 19).

**But three of Master's six cited cases do not survive the arithmetic**, and this is where I part
from the brief:

- `clean-a-messy-customer-list` (report line 6) is listed under "chose a longer candidate." The
  chosen column is **40 words vs the operator's 36** — a 4-word delta on a CTA, driven by NO-SELL,
  not by length. Calling that a length-bias instance is not supportable.
- `your-chat-history` (line 21): chosen 54w vs operator 33w — a CTA, driven by NO-SELL.
- `point-at-the-file` (line 78): `rigor-checker` chose the **94-word** option over the operator's
  **101-word** current — it chose the SHORTER text, and the report's own excerpt shows it
  explicitly REFUSING the longer one on form-contract grounds ("this persona's own form contract
  forbids proposing net-additive text on a light piece"). **The form contract demonstrably fired
  and worked.** This item is evidence FOR A1, and the report files it in a section framed as
  evidence against.

The genuine length-bias instances are **4 notes** — `let-claude-interview-you`,
`make-it-look-at-its-own-ui-work`, `pipe-data-straight-in`, `plan-mode-and-when-to-skip-it` — where
`rigor-checker` chose ~2.4x-longer candidates (249/247/188/229 words vs ~100-word currents) on
`pack: "light"` notes where the form contract forbids net-additive proposals outright.

**So: the form contract fired correctly on one note and failed on four.** That is a real,
non-zero defect worth fixing — but it is "a gate that works sometimes," not "the fix didn't work,"
and the four failures sit inside a test whose ground truth is invalid anyway. Note also the
contrast Master should weigh: on `hooks-beat-instructions`, the one item where the operator
actually flipped to a candidate, `rigor-checker` **matched him** and explicitly failed the longer
option on EARNED-LENGTH (line 37). On the single item carrying real discriminating signal, the
recalibrated gate got it right.

**Answer to Master's Q1 — neither of the two options offered.** A hard word-count ceiling is the
wrong instrument (it cannot tell a 40-word receipt from 40 words of throat-clearing, and it would
have blocked the operator's own 133-word `hooks` winner over a 99-word alternative on
`layered-instruction-files`, which the operator REJECTED in favor of his 140-word current — the
operator is not a length minimizer; he picked shortest only 6/10). The "smarter judgment gate"
(show the claim survives at current length) will relearn the hatch a third time, exactly as Master
suspects, because it is still the grader certifying its own predicate.

**The correct level of fix is neither: make it ARITHMETIC AND EXTERNAL, not a predicate the
persona evaluates about itself.** On `pack: "light"`, word count is a fact, not a judgment. A
persona should never be *asked* the question it keeps answering self-servingly. See §4.1.

### Pattern 2 (CTA / NO-SELL): Master's framing is WRONG — I withhold agreement here

Master asks me to check the gate text myself and say whether it invites the reading. I did. **It
does not, and the diagnosis should not be adopted.**

`rigor-checker.md` gate 3 reads in full: *"the piece explains rather than sells: no urgency
language, no unearned confidence, no claim stated more strongly than its evidence supports. FAIL
on any hype vocabulary or manufactured urgency."*

That is a **register** gate, entirely about HOW something is said. It contains no instruction to
prefer routing away from `/cohort`, and nothing in it rewards avoidance. Master's own brief
correctly cites `RULING-201`'s "explains rather than sells" — and the gate says exactly that. **The
gate text is fine. There is no defect in it to fix.**

What actually happened is §1d: the personas were handed three ~30-word CTA blocks *stripped of the
1700-word articles they close*, with the `current` label removed. A CTA divorced from its piece has
no argument to be judged against — all that remains is register. Given three options where one is
a bare offer statement, one routes to an article, and one is a softened pitch, a register-only read
selecting "the one not pointing at the paid offer" is **the predictable output of grading a
fragment**, not evidence of a corrupted gate.

**Pattern 2 is not a distinct defect in the NO-SELL gate. It is §1d wearing a costume.** It is a
real observation about the grading run and a wrong inference about the cause. Editing the NO-SELL
gate to say "do not reward avoidance of the CTA's routing job" would be **doctrine written to
explain away an instrument artifact** — it would add text to a correct gate, and the added text
would be load-bearing for nothing. Against the zero-growth bar, I withhold.

**Answer to Master's Q2: real observation, wrong diagnosis, minimal fix is to the TEST (grade whole
pieces), not to the gate. No change to `rigor-checker.md` gate 3.**

### One root cause or two?

**One, and it is neither of Master's two.** Both patterns are downstream of a single fault: **the
acceptance test grades the wrong unit against a degenerate control.** Pattern 1's real residue (4
notes) is a genuine secondary defect worth fixing on its own merits. Pattern 2 has no residue once
the instrument fault is removed.

## 4 — THE CONCRETE NEXT FIX

**Order matters: fix the instrument BEFORE touching a gate a third time.** A third gate rewrite
validated by the same broken test would be the third confounded-control cycle in this ruling's
history, and I would not co-sign it.

### 4.1 — Move the length dimension out of persona judgment entirely (engine-level, mechanical)

The form contract is currently PROSE INSIDE A PROMPT (`rigor-checker.md` §"THE FORM CONTRACT"),
asking an LLM to police its own word count. It failed on 4 of 5 in-form notes. Word count is
arithmetic. **Enforce it in code, in the engine, where the persona cannot argue with it.**

In the persona-review engine, after a finding is produced and before it is filed:

    // Engine-level, not persona-level. Applies to pack: "light" via collections.mjs.
    if (pack === "light" && wordCount(finding.proposedText) > wordCount(currentText)) {
      finding.status = "MALFORMED — form contract (RULING-212 A1 item 1)";
      // reject and re-run once; never file. The persona does not get a vote on this.
    }

This is not new doctrine — it is A1 item 1 and `rigor-checker.md`'s own output contract ("A finding
that proposes a net word-count increase on a `pack: light` piece is malformed... and must be
re-run, not filed") **relocated from a sentence the model may rationalize past into a branch it
cannot.** No gate text changes. No integer minted. Zero-growth clean.

Keep gate 4's judgment clause for `pack: "full"` exactly as A1 wrote it. On long-form the
judgment is real and the arithmetic is not decisive. **The blunt/smart dilemma dissolves once you
stop applying one rule to both forms:** mechanical where the answer is arithmetic (light),
judgment where the answer is judgment (full).

### 4.2 — Rebuild the acceptance test (this is the load-bearing change)

Replace A1 §3's ≥8/10 with a test that can actually fail and can actually pass:

1. **Grade whole pieces only.** Never an isolated CTA or fragment. If CTA register is worth
   grading, it needs its own calibrated profile and its own control set — a separate question, not
   this one.
2. **Drop undecidable items.** Items whose columns are byte-identical or >0.95 similar are
   excluded before scoring, not tie-credited. On this run that removes `let-claude-interview-you`
   and `plan-mode-and-when-to-skip-it`.
3. **Report against the baseline, never raw.** The headline number is
   `persona_accuracy − max(constant_strategy_accuracy)`. On the current set the constant baseline
   is 9/10; any bar must exceed it. A system that cannot beat "always pick current" has
   demonstrated nothing.
4. **Balance the control set.** The bar cannot be met honestly until the operator has cast votes
   where the winner is NOT the incumbent. A1 already identified the shape (`hooks-beat-instructions`
   is the only real flip, 1 of 10). **Concretely: collect ~10 more votes on pairs where `current`
   is withheld from the ballot entirely** — force a choice between two non-incumbent candidates.
   That is ~10 operator clicks, it is the only cheap step that adds real information, and it is a
   genuine operator-eyes escalation under s8 (only he can cast his own votes).
5. **Blind the operator too, or score only on discriminating items.** If ground truth is to be
   compared against blind graders, it must be produced blind. Otherwise you are scoring text
   judgment against label preference.

**Until 4.2(4) exists, no acceptance test on this corpus can pass honestly, and no persona finding
should be trusted to justify a refactor.** That fence is A1's §5 advisory-only fence, which is
holding and which I reinforce as-is.

## 5 — MASTER'S META-QUESTION, ANSWERED STRAIGHT

**Is the system worth continuing?** Yes for what it is; no for what it was just asked to do.

The honest ledger, and I want the operator to have it unvarnished:

- **What has actually shipped from two corpus-wide runs and ~110+ grading calls: one flip**
  (`hooks-beat-instructions`, `profrod-site@2700646`), which won by being **shorter** — and which
  a plain `content-lint` length check or the operator's own eye would plausibly have found. That is
  a thin return, and nobody should pretend otherwise.
- **What the system has genuinely proven:** the advisory-only fence works. A corpus-wide bias
  occurred, twice, and shipped **precisely nothing** without an operator's click. That is the
  design working exactly as `RULING-212` §5 intended, and it is worth more than the one flip. A
  system that fails loudly and harmlessly is a good system to have failing.

**Master's proposed simpler design is correct, and I endorse it — with one correction.** Master
frames it as "a mechanical word-count checker for the length dimension, personas reserved for
reading-experience judgment." That is right, and §4.1 is exactly that. The correction: this is
**not** a redesign or a new system. It is A1 item 1 enforced in code instead of prose. **Do not
mint a new ruling for it.** The zero-growth bar is not met for a redefinition; it is met for a
one-branch relocation.

**What I would tell the operator plainly:** the persona system's remaining value is the
disagreement-surfacing on long-form pieces where two readers genuinely want different things —
that tension is real, `RULING-212` exists to surface it, and no arithmetic check can do it. Its
value on **short-form notes is close to zero**: a 100-word note has one idea, and there is nothing
for three readers to disagree about. Six of ten items in this test were notes. **The cheapest real
improvement is not a third gate rewrite — it is to stop pointing the system at notes at all.**

Cut losses on persona-grading for the length dimension: **yes, and §4.1 does it.**
Cut losses on the persona system: **no** — but scope it to `pack: "full"`, where its one
irreplaceable function lives.

## 6 — VERDICT

**WITHHOLD co-sign** on:
- any third rewrite of `rigor-checker`'s EARNED-LENGTH gate text (§3, Pattern 1 — the gate text is
  not where this failed);
- any edit to the NO-SELL gate on Pattern 2 grounds (§3 — the gate text is correct; the finding is
  an instrument artifact, and adding text to a correct gate fails the zero-growth bar);
- any re-run of the acceptance test with a new seed (§2 — it would produce a number with zero
  validity and a real risk of false vindication);
- **any reading of "2/10 and 5/10" as a measurement of persona quality** (§1 — the test cannot
  support it; and `first-screen-reader`'s figure is 3/10 on discriminable items, not 5/10).

**CO-SIGN**, with the ground in §1 and §4:
- **A1's substance is not disproven by this run.** The form contract fired correctly on
  `point-at-the-file` and the recalibrated EARNED-LENGTH gate matched the operator on
  `hooks-beat-instructions` — the one item in the set carrying real discriminating signal.
- **§4.1** — relocate the `pack: "light"` word-count check from persona prose to an engine branch.
  A1 item 1 enforced, not amended. No new integer.
- **§4.2** — rebuild the acceptance test before any further gate work. A1 §3's ≥8/10 bar is
  **withdrawn as invalid** (it sits below its own no-information baseline of 9/10).
- **§5** — scope persona review to `pack: "full"`. Stop pointing it at notes.
- **REINFORCE AS-IS**: `RULING-212` §5's advisory-only fence, M1, M2, the three personas'
  identities and derivation sources. None are touched by this round.

**The one thing needing the operator's own hands** (s8 escalation, genuine): ~10 additional votes
on ballots where `current` is withheld (§4.2 item 4). No amount of agent work substitutes for it,
and without it this system cannot be honestly validated at all.

**Attestation limit, restated:** I verified arithmetic, bytes, gate text, and doctrine consistency.
I did **not** observe the 20 grading passes execute and cannot attest the transcript is a faithful
record of them. Half-doors honestly labeled.

— the profrodai Sparring, 2026-08-21, session 3. Filed per this seat's precedent; a co-sign given
in chat is not a co-sign.
