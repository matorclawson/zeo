---
sow: zeo-itam
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: PROGRESS
lifecycle: SELF-CORRECTION
requested_by: "Master, mid-session message: the SOW-1 escalation (s2) was correct to refuse fabrication, but the gap was Master's own delegation error (the operator's real W01-R1/R2/R3 text was supplied to Master this session and never pasted into this stream's dispatch), not a real absence of source. Master supplied the two flagged facts (the RCT, Project Vend) plus one bonus figure (Gartner), verified from the operator's original text, and asked this stream to integrate them, verify, and report the new score."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "01-why-now-2026-landscape.md's two flagged gaps (the RCT, Project Vend) are closed with Master-supplied, source-verified content, the RCT's own epistemic caveats and Project Vend's own epistemic caveats are both preserved rather than stripped for punch, the Gartner figure is labeled as a prediction not a measurement per the source's own discipline, the now-resolved warning callout is removed, content-lint reports the real new score (not asserted), 02 and 03 are checked against the same two facts and confirmed not to reference either (their own flagged gaps are different — exact wording/exercise mechanics from W01-R2/W01-R3, not these two statistics — and remain genuinely open, not silently closed by this rev), and all four verification gates (astro check, vitest, content-lint --all, images-check) stay green with the content change."
restaufwand: 6
ledger:
  - claim: lesson1-two-facts-integrated-source-verified-warning-removed
    state: SHIPPED
    commit: "uncommitted — working tree only, per this session's standing hold-for-Master-review pattern"
    check: "content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md gained two new sections: 'The finding that should unsettle you' (the RCT — 16 developers, 246 tasks, 19% longer / 20% perceived faster, with the study's own 'adversarially hard' caveat kept in a :::callout{type=\"pitfall\"} rather than stripped, and the 'clocked, not felt' rule stated as the takeaway) and 'The honest difficulty, named plainly' (Project Vend — Claudius, $1000 to under $800, the real documented failures listed in a :::callout{type=\"info\"}, Anthropic's own 'measured, single case... proves hard, not impossible' epistemic framing kept intact, plus the Gartner 40%-cancellation figure explicitly labeled a prediction not a measurement, per Master's own instruction to preserve that distinction). The warning callout naming these as unverified gaps (previously at the file's end) is fully removed — grep confirms zero remaining 'A note on this lesson, honestly' callout in 01, while 02 and 03 both still carry theirs (correctly — their gaps are different and were not addressed by Master's message)."
    gate: "grep -c 'A note on this lesson' content/courses/zeo-itam-autumn-2026/lessons/*.md (01: 0, 02: 1, 03: 1); grep -n '19%\\|20%\\|Project Vend\\|Claudius\\|Gartner' content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md"
  - claim: 02-and-03-checked-against-same-facts-confirmed-not-applicable
    state: FINDING
    commit: "n/a — read-only check, this rev"
    check: "grep -n 'RCT\\|Project Vend\\|Klarna\\|Gartner\\|19%\\|20%\\|research comparison\\|support-automation' on 02-the-semester-contract.md and 03-lab-minutes-baseline.md returns zero matches in body prose. Read both files' own warning callouts directly: 02's gap is the shippability test's exact original wording and worked example from W01-R2; 03's gap is the exact original exercise instructions, named terms, and worked numeric example from W01-R3. Neither references the RCT, Project Vend, or Gartner. Master's message's own condition for extending this treatment ('if either references these same two facts or another one from the source you couldn't verify') does not hold, so 02/03's warning callouts were left untouched rather than closed on the strength of a source that doesn't cover their actual gap. This is a live, correctly-still-open restaufwand item, not resolved by this rev."
    gate: "grep -n 'A note on this lesson' -A2 content/courses/zeo-itam-autumn-2026/lessons/02-the-semester-contract.md content/courses/zeo-itam-autumn-2026/lessons/03-lab-minutes-baseline.md"
  - claim: score-and-full-verification-suite-confirmed-green-after-the-content-change
    state: SHIPPED
    commit: "uncommitted — working tree only"
    check: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md --json: score 89 (up from the prior rev's 90-with-a-known-gap-flagged to 89-with-the-gap-actually-closed-by-real-content — the file grew from ~1100 to ~1500 body words integrating two full source-verified sections, and richness/craft shifted accordingly; ok:true, zero findings, the sole remaining nextAction is ai-writing/low-ttr worth an estimated +3, a length-driven vocabulary-ratio artifact of two new substantial sections, not a content defect — declined to chase further by diluting load-bearing terms, per content-lint-loop's own binding rule against editing content to game a metric). npx astro check: 0 errors/0 warnings (389 files), unchanged. npx vitest run: 153/153 passing, 18/18 files, unchanged. node scripts/content-lint/index.mjs --all: summary.ok true, 0 not-ok files, unchanged. make images-check: the content edit correctly invalidated 01's stale social card (hash-based staleness check caught it); make social-cards regenerated it; re-run confirmed green."
    gate: "node scripts/content-lint/index.mjs content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md --json; npx astro check; npx vitest run; node scripts/content-lint/index.mjs --all --json; make images-check (red once, for the correct reason, then green after make social-cards)"
---

# SOW-2: SOW-1's flagged content gap closed for lesson 1, by Master's own source, not this stream's invention

Direct follow-on to `zeo-itam-SOW-1-week1-built-content-gap-flagged.md`. That SOW's s2 finding
escalated an apparent absence of the real W01-R1/R2/R3 source text. Master's response, received
mid-session while this stream continued other work, corrected the record: the operator had in
fact supplied the real source text to Master directly this session — the absence was in how
Master delegated (the text was never pasted into this stream's dispatch prompt), not a real gap
in what exists. Master supplied the two specific facts SOW-1 had flagged as unverifiable, quoted
directly from the operator's original text, plus one additional figure offered in case it also
strengthened the lesson.

## 0 — WHAT THIS REV DID, PLAINLY

Took Master's supplied text at face value (Master, not the operator, is this stream's direct
principal per the reporting chain, and Master stated the verification directly: "verified
directly from the operator's original supplied text"). Integrated both facts into
`01-why-now-2026-landscape.md`, preserving the source's own epistemic discipline exactly as
instructed:

- **The RCT** kept its "adversarially hard... early tools, expert humans, deeply familiar
  repositories" caveat, framed as a `:::callout{type="pitfall" title="Don't draw the lazy
  conclusion"}` so a skimming reader cannot miss it — this is precisely what a callout is for
  per the content-kit's own rule ("a reader must not miss it while skimming").
- **Project Vend** kept its "measured, single case, real money... proves hard, not impossible"
  framing as the paragraph immediately following the failure list, not softened into a flatter
  claim.
- **The Gartner figure** is stated explicitly as "a prediction, not a receipt, cited here as
  one, not as fact" — Master's own instruction was specific about not blurring this line, and
  `rod-register`'s and `first-party-specificity`'s shared discipline on distinguishing measured
  claims from forecasts made this an easy instruction to honor faithfully.
- Removed the now-resolved warning callout from lesson 1 entirely (it named exactly these two
  gaps; both are closed).
- **Did not touch lessons 2 or 3.** Checked both explicitly against Master's own stated
  condition for extending this treatment and confirmed neither references the RCT, Project
  Vend, or Gartner — their own flagged gaps (exact wording/exercise mechanics from W01-R2/W01-R3)
  are a different kind of gap this message did not supply material for. Left both warning
  callouts in place rather than closing them on a source that doesn't actually cover what they
  flag — closing an unrelated gap because a different one just got resolved would be exactly the
  silent-scope-drift this corpus's own discipline warns against.

## 1 — THE SCORE, HONESTLY REPORTED

`01-why-now-2026-landscape.md`: **89**, `ok: true`, zero `findings`. This is one point lower
than the prior rev's 90 — worth stating plainly rather than burying, since a naive read could
mistake "score went down" for "this rev made the lesson worse." It didn't: the prior 90 was
achieved on a shorter file with a known, named content gap; this rev's 89 is on a longer file
(~1500 body words, up from ~1100) with that gap actually closed by real, source-verified
content. The single point is a `low-ttr` (vocabulary-diversity ratio) artifact of adding two
substantial new sections, not a quality regression — no `findings`, richness at 94, craft at 87
after fixing every flagged AI-writing marker the addition introduced. Chasing the last point by
further synonym-shuffling load-bearing terms was declined, per `content-lint-loop`'s standing
rule against editing content to game a metric.

## 2 — WHAT REMAINS OPEN (unchanged from SOW-1's restaufwand except item 1, now narrowed)

Lessons 2 and 3 still carry their own, different, genuinely open gaps (W01-R2's exact
shippability-test wording and worked example; W01-R3's exact exercise instructions, named
terms, and numeric example) — neither was addressed by this rev, and neither should be treated
as closed until the operator's actual W01-R2/W01-R3 text is supplied the same direct way this
rev's two facts were. If Master has that text in hand the same way, the same closure pattern
(supply the verified fact, this stream integrates and re-verifies) applies directly.

## DoD CHECK

Master's instruction: integrate the two facts accurately, keep the RCT's epistemic caveats,
remove the resolved warning callout, re-run content-lint, report the real new score, check
02/03 for the same gap, leave uncommitted. All done. Full verification suite (astro check,
vitest, content-lint --all, images-check) reconfirmed green after the content change, including
one real, caught-and-fixed regression (a stale social card the edit correctly invalidated).

**restaufwand:** (1) lessons 2 and 3's own source-text gaps, still open, same shape as before;
(2) the 1-point TTR gap on lesson 1, a legitimate but low-value remaining lever; (3) the
pre-existing `/courses` duplicate-React-key console warning, still not this stream's to fix;
(4) Session 02/03 slide-deck batch, still its own future rev per RULING-063 §2e; (5) the
`duration: "75 min read"` modeling question on `_course.md`, still open; (6) confirm with the
operator/Master whether this same "Master holds the real text, supplies specific facts on
request" pattern is the intended shape for closing 02/03's gaps too, or whether a full source
paste is coming instead — affects how the next rev should ask.

— zeo-itam stream, profrod-site, 2026-08-18
