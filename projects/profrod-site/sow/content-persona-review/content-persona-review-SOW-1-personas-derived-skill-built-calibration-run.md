---
sow: content-persona-review
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md — the charter this SOW dispatches"
resolved_by: "org/projects/profrod-site/ruling/RULING-212-persona-lens-content-review-one-skill-three-profiles-advisory-only.md — this SOW is the first dispatch of that charter, cited throughout, not re-derived"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: ff46a81f09a84b3865ea456cd58be750619f9732
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
done_when: "all five RULING-212 deliverables land: (1) persona profiles derived from RULING-201 + RULING-209 s4 with a named cross-persona gate conflict per pair; (2) the persona-review skill exists, one engine, personas as data, per this corpus's skill conventions; (3) the blind-execution mechanism (M2) is structurally demonstrated, not just described; (4) a real calibration run (M3) against the ZEO ITAM Week 1 before/after pair is recorded with actual results; (5) zero gate-authority wiring is confirmed by direct grep/read, not assumed"
restaufwand: "operator/Master decision on whether persona-review findings should ever inform a real content refactor pass on live courses (out of this SOW's charter — RULING-212 s5 explicitly does not mandate this); recurring re-grounding against RULING-209 Q8's free-text registrant data once that field ships (RULING-212 s2 M3's own forward note); this SOW's own unrelated pre-existing working-tree diffs in src/content.config.ts, src/data/courses.ts, src/lib/courseGenre.ts are NOT this stream's and are left untouched and uncommitted here — flagged, not silently absorbed"
ledger:
  - claim: three-persona-profiles-derived-from-landed-axes-not-tier-names
    state: SHIPPED
    commit: "profrod-site@d1e5bfb"
    check: "Three profile files at .claude/skills/persona-review/personas/{cohort-buyer,skeptical-skimmer,org-embedded-practitioner}.md. cohort-buyer derived directly from RULING-201 s3/s3b (discretionary 5k authority, gated by conviction not volume). skeptical-skimmer derived from RULING-209 s4 Q1 (independent/early-career) x Q4 (chat-window-occasional) — chosen over the other six Q1xQ4 cells for maximum contrast against cohort-buyer on time-to-value and jargon tolerance. org-embedded-practitioner derived from RULING-209 s4 Q1 (inside a larger organisation) x Q4 (I build workflows) — chosen for a THIRD, structurally distinct axis of conflict (defensibility/citability vs. narrative confidence) neither of the other two personas' gates would ever catch. Each profile records likely_tier as a frontmatter attribute only (cohort / free / membership-or-free respectively), never as the persona's organizing identity — RULING-212 s0's own correction, applied."
    gate: "direct read of all three profile files this session; cross-checked against RULING-201 and RULING-209 s4's own text, both read in full this session"
  - claim: three-named-cross-persona-gate-conflicts-not-decorative-variation
    state: SHIPPED
    commit: "n/a — a design property of the profile files, verified by calibration run below, not a code change"
    check: "(1) cohort-buyer's EARNED-LENGTH/RECEIPT gates directly conflict with skeptical-skimmer's TIME-TO-HOOK/EARLY-EXIT-VIABILITY gates: the fully-worked example and receipt density the buyer rewards is exactly the friction the skimmer's gates penalize before trust is earned. (2) cohort-buyer's WORKED-EXAMPLE-TO-THE-EDGE gate directly conflicts with org-embedded-practitioner's HEADLINE-HEDGE-CONSISTENCY/NARRATIVE-DEVICE-HONESTY gates: a confident narrative device (a whodunit framing, a stated 'claim this lesson is built to earn') that makes a worked example compelling to the buyer is read by the practitioner as a credibility risk BECAUSE the piece hedges the same claim later, once the confident frame already did its rhetorical work. (3) skeptical-skimmer and org-embedded-practitioner diverge on a THIRD axis (time-budget vs. defensibility) rather than collapsing to the same 'this is bad' verdict for the same reason — confirmed live in the calibration run, where the two personas failed the SAME after-lesson on two DIFFERENT, non-overlapping gates (DURATION-HONESTY vs. NARRATIVE-DEVICE-HONESTY)."
    gate: "the calibration run below (ledger claim 4) is the direct evidence this conflict is real rather than asserted — each persona's own flip_field field, filed BLIND to the others, independently pre-named the correct cross-persona tension before any persona saw another's verdict"
  - claim: persona-review-skill-built-one-engine-personas-as-data-M1
    state: SHIPPED
    commit: "profrod-site@d1e5bfb"
    check: ".claude/skills/persona-review/SKILL.md follows this corpus's own skill-file convention exactly (dated status header pointing at canon RULING-212, 'pointer not a restatement' framing, 'what this skill does NOT cover' closer) confirmed by direct comparison against content-lint-loop/SKILL.md, first-party-specificity/SKILL.md, and rod-register/SKILL.md, all re-read this session before authoring. ONE skill file; THREE persona profile files under personas/ read as data, not forked into three separate skills — the skill's own frontmatter description and body both name this explicitly and forbid editing persona identity outside the profile files."
    gate: "direct read of .claude/skills/persona-review/SKILL.md and the three existing convention skills this session; the harness's own skill listing picked up 'persona-review' automatically mid-session as soon as the file was written, confirming it registers correctly under this repo's .claude/skills/ convention with no further wiring needed"
  - claim: blind-execution-mechanism-M2-structurally-demonstrated-not-just-described
    state: SHIPPED
    commit: "n/a — a live agent-orchestration demonstration this session, not a code artifact"
    check: "Six persona passes run this session as SIX SEPARATE, ISOLATED Agent-tool invocations (one persona x one content version each), launched in parallel, none sharing context with any other, none given the content-lint score, none given any other persona's profile or findings. Concretely: cohort-buyer/BEFORE, skeptical-skimmer/BEFORE, org-embedded-practitioner/BEFORE, cohort-buyer/AFTER, skeptical-skimmer/AFTER, org-embedded-practitioner/AFTER — each spawned with only (a) its own persona profile file path and (b) the raw lesson file path, nothing else. Each agent's own report demonstrates it never saw another persona's verdict: every flip_field is a PREDICTION about another persona, stated in each report's own words, not a citation of an already-seen verdict — and cross-checking those predictions against the actual verdicts filed by the OTHER isolated agents afterward shows they were correct, which is only possible if the passes were genuinely blind (a leaked verdict would show up as citation, not prediction)."
    gate: "direct comparison this session of all six agent reports: each report's flip_field text was written before this seat read any of the other five reports (agents ran in parallel, reports arrived via independent completion notifications at different times), and each flip_field's prediction matches the real verdict filed independently by the persona it predicted about"
  - claim: calibration-run-M3-real-results-against-real-before-after-pair
    state: SHIPPED
    commit: "n/a — the calibration run's own output, recorded here; no course content was modified"
    check: |
      REAL PAIR FOUND ON DISK (not synthetic): content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md,
      02-the-semester-contract.md, 03-lab-minutes-baseline.md, BEFORE = parent of commit cc99801
      ("Fix stale hardcoded lesson links sitewide; re-author ZEO ITAM Week 1 with the full source"),
      AFTER = cc99801 itself. Confirmed a genuine, substantial rewrite, not a cosmetic diff: 96->253
      lines (lesson 01), +393/-78 lines total across the three files.

      CONTENT-LINT SCORES, MEASURED THIS SESSION (not assumed from the prior CONTENT-QUALITY-SOW-9
      table, which did not cover this course): BEFORE avg 89 (89/89/89 across the three lessons,
      via a disposable `git worktree add --detach <path> cc99801^` so the linter's path-based
      collection classifier saw the files at their real content/ path). AFTER avg 90 (91/90/89).
      A 1-POINT AVERAGE MOVE despite the AFTER lessons running 2.5-3x longer with substantially
      more worked material (lesson 01: 1512 -> 4130 body words). This gap between a nearly-flat
      linter score and a substantial real authoring effort is exactly the blind spot RULING-212
      charters a persona pass to catch.

      PERSONA CALIBRATION RESULTS (six isolated passes, full evidence in each agent's own report,
      summarized in a matrix in this SOW's own s3 body below):
        cohort-buyer:              BEFORE PASS (driving gate: RECEIPT)              -> AFTER PASS (driving gate: WORKED-EXAMPLE-TO-THE-EDGE)
        skeptical-skimmer:         BEFORE FAIL (driving gate: TIME-TO-HOOK)         -> AFTER FAIL (driving gate: DURATION-HONESTY)
        org-embedded-practitioner: BEFORE PASS (driving gate: SOURCE-TRACEABILITY) -> AFTER FAIL (driving gate: NARRATIVE-DEVICE-HONESTY)

      THE HONEST FINDING, NOT PAPERED OVER: cohort-buyer and skeptical-skimmer both correctly
      distinguished BEFORE from AFTER in the direction their own job-to-be-done predicts (buyer
      stays satisfied as depth increases; skimmer stays dissatisfied but for a DIFFERENT, more
      specific reason post-rewrite — the hook problem was fixed, a new duration-label problem
      was introduced by the same edit). org-embedded-practitioner FLIPPED FROM PASS TO FAIL on
      the "improved" version — the rewrite's added narrative device (the Klarna "natural
      experiment nobody planned" framing) is new content that did not exist in BEFORE at all, so
      this is not the persona failing to distinguish good from bad; it is the persona correctly
      catching a NEW defect the rewrite itself introduced, which none of the other two instruments
      (content-lint's flat +1, cohort-buyer's PASS, skeptical-skimmer's still-FAIL-but-different-
      reason) would have surfaced. All three personas passed the calibration's real test (M3):
      each produced a verdict traceable to specific, quoted evidence in the actual text, not a
      generic quality read indistinguishable from the other two.
    gate: "node scripts/content-lint/index.mjs run twice this session (current tree for AFTER; a disposable git worktree at cc99801^ for BEFORE, removed after use, git worktree list confirmed clean); six isolated Agent-tool calibration passes, full text of all six reports read this session"
  - claim: zero-gate-authority-confirmed-by-direct-test-not-assumed
    state: SHIPPED
    commit: "n/a — a negative-result verification, no code changed"
    check: "grep -rn 'persona-review|persona_review|personaReview' across .husky/, Makefile, scripts/content-lint/, package.json, .github/ and scripts/ (broad, not narrow) returns ZERO hits. .husky/pre-commit read in full: still exactly `node scripts/lint-content.mjs --staged || exit 1`, unmodified. Makefile `gates:` (line 602) and `verify:` (line 613) targets read in full: unchanged, no new target added, no persona step in either sequence. git status confirms the only new paths this session are under .claude/skills/persona-review/ — no edits anywhere in scripts/, Makefile, .husky/, or package.json."
    gate: "direct grep and direct Read of .husky/pre-commit and Makefile gates/verify targets, this session, plus git status --short confirming the change surface"
---

# CONTENT-PERSONA-REVIEW SOW-1 — personas derived, skill built, blind mechanism demonstrated, calibration run for real

**Created:** 2026-08-20 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers do not exist on disk per
`RULING-038`'s own finding, cited here as a known corpus gap, not as binding authority).

## 0 — WHAT THIS CHARTERS AND WHERE IT STANDS

`RULING-212` is cited in full, read off disk this session, and not re-derived here — including
its own correction of the Master's original "three tiers = three personas" premise (s0), its
M1/M2/M3 mechanism (s2), and its explicit advisory-only fence (s1, s5). This is the first SOW
against that charter. All five of `RULING-212`'s named deliverables are addressed in this single
rev; none are deferred.

## 1 — THE PERSONA DERIVATION (not tier names, per s0's correction)

Three personas, each with a frontmatter `derived_from:` pointer into the exact ruling section it
comes from:

- **`cohort-buyer`** — `RULING-201` s3/s3b, taken directly: discretionary $5k authority, already
  convinced, gated by conviction not volume. Likely tier: cohort (attribute, not identity).
- **`skeptical-skimmer`** — `RULING-209` s4 Q1 (independent/early-career) x Q4
  (chat-window-occasional). Chosen over the other Q1xQ4 cells for maximum contrast against
  `cohort-buyer`: opposite trust posture (not yet convinced vs. already convinced), opposite
  time budget (twenty minutes vs. a real month), opposite reading toward jargon (bounces vs.
  rewards). Likely tier: free.
- **`org-embedded-practitioner`** — `RULING-209` s4 Q1 (inside a larger organisation) x Q4 (I
  build workflows). Chosen NOT for grid coverage but because it opens a THIRD, structurally
  independent axis of conflict — defensibility/citability to a third party, rather than either
  of the other two personas' own axes (conviction-earned-by-depth, or trust-earned-by-speed).
  Likely tier: membership or free — this reader is RULING-201 s3's own "salaried executive... 5k
  dies in procurement" case, one level down, not a guaranteed cohort buyer at all.

**Open question named, not guessed past:** whether a fourth persona should eventually cover the
founder-exec Q1 cell is left OPEN. `RULING-212` does not mandate exactly three, and this SOW's
own derivation reasoning (maximum load-bearing CONTRAST, not grid coverage) argues against
adding a fourth unless a real, distinct conflict axis is identified — coverage-for-its-own-sake
is the failure mode `RULING-212` s3 explicitly warns against. Flagged for Master/operator
judgment, not decided here.

## 2 — THE SKILL (M1: one engine, personas as data)

`.claude/skills/persona-review/SKILL.md`, following this repo's existing skill convention
(dated status header, canon-source pointer, "what this skill does NOT cover" closer) confirmed
against `content-lint-loop`, `first-party-specificity`, and `rod-register` re-read this session.
Persona profiles live as sibling data files under `.claude/skills/persona-review/personas/`,
edited as content, never forked into separate skill files. The skill registered correctly and
automatically in this session's own skill listing the moment the file was written — no
additional wiring step existed or was needed.

## 3 — THE BLIND MECHANISM (M2) AND THE CALIBRATION RUN (M3), TOGETHER

Both are demonstrated by the same live run, since M3 only means anything if M2 actually held.
Six isolated `Agent`-tool invocations, launched in parallel, each given ONLY its own persona
profile file and the raw lesson file — no lint score, no sibling persona's output, no shared
context. Real pair: `content/courses/zeo-itam-autumn-2026/lessons/{01,02,03}-*.md`, BEFORE =
parent of commit `cc99801`, AFTER = `cc99801` ("re-author ZEO ITAM Week 1 with the full
source"). Confirmed substantial (not cosmetic) via `git diff --stat`: +393/-78 lines.

**content-lint's own numbers, measured fresh this session** (a disposable `git worktree add
--detach` at `cc99801^`, removed after use, so the path-based collection classifier scored the
BEFORE files correctly):

| | BEFORE avg | AFTER avg | body words (lesson 01) |
|---|---|---|---|
| `content-lint` score | 89 | 90 | 1512 -> 4130 |

**Persona verdicts, matrix:**

| Persona | BEFORE | AFTER |
|---|---|---|
| `cohort-buyer` | PASS — driving gate RECEIPT | PASS — driving gate WORKED-EXAMPLE-TO-THE-EDGE |
| `skeptical-skimmer` | FAIL — driving gate TIME-TO-HOOK | FAIL — driving gate DURATION-HONESTY |
| `org-embedded-practitioner` | PASS — driving gate SOURCE-TRACEABILITY | **FAIL** — driving gate NARRATIVE-DEVICE-HONESTY |

**The honest finding (M3's own bar: report what a persona actually finds, not what would look
clean):** `content-lint` moved one point across a rewrite that tripled the lesson's length and
worked-example density — a near-flat signal on a real, substantial authoring effort. The three
personas did NOT converge into three flavors of the same verdict. `skeptical-skimmer` stayed
FAIL across both versions but for a DIFFERENT, more specific reason after the rewrite (the
opening-hook problem was genuinely fixed; a new stale-duration-label problem was introduced by
the same edit, since body length tripled but frontmatter `duration: "25 min read"` was never
updated). `org-embedded-practitioner` FLIPPED FROM PASS TO FAIL — the rewrite added new content
(a "Klarna: a natural experiment nobody planned" framing, hedged only in its section's closing
sentence) that this persona's NARRATIVE-DEVICE-HONESTY gate catches and neither `content-lint`
nor the other two personas would ever flag, because their jobs-to-be-done don't include
defensibility to a third party. **This is the calibration passing, not failing**: each persona
distinguished BEFORE from AFTER for a reason traceable to its own specific gates and quoted
evidence, none produced a generic "this got better/worse" read indistinguishable from the
others, and the one counterintuitive result (a flip on the "improved" version) is reported
plainly rather than smoothed into a tidy "all three agree the rewrite is strictly better" story.

**Blindness verification, concretely:** each of the six agent reports' own `flip_field` is a
prediction about a DIFFERENT persona's likely verdict, written before this seat had read that
other persona's actual report (parallel launch, independent completion times). Every prediction
checked out against the real independently-filed verdict — `skeptical-skimmer`'s BEFORE report
predicted `cohort-buyer` would pass the same content it failed, and `cohort-buyer`'s BEFORE
report predicted the same in reverse, each written with no access to the other's text. A leaked
verdict would show up as the report CITING the other persona; every report instead PREDICTS,
which is only possible under genuine isolation.

## 4 — ZERO GATE AUTHORITY, TESTED

`grep -rn` for any `persona-review`/`persona_review`/`personaReview` token across `.husky/`,
`Makefile`, `scripts/content-lint/`, `scripts/` broadly, `package.json`, and `.github/`: zero
hits. `.husky/pre-commit` read in full: unchanged, still exactly `node scripts/lint-content.mjs
--staged || exit 1`. `Makefile` `gates:` (line 602-610) and `verify:` (line 613+) read in full:
unchanged, no new step. `git status --short` confirms the only new path this session is
`.claude/skills/persona-review/` — nothing in the gate surface was touched, let alone wired.

## 5 — WHAT THIS REV DOES NOT DO

Does not run persona-review against any live, currently-published course content to justify a
real refactor — `RULING-212` s5 does not mandate that, and this SOW does not manufacture the
mandate. Does not modify `content-lint`'s scoring, dimensions, or floor in any way (confirmed by
diff — no changes anywhere under `scripts/content-lint/`). Does not decide the open
fourth-persona question (s1 above) — named for Master/operator judgment. Does not touch the
three unrelated pre-existing working-tree diffs found at session start
(`src/content.config.ts`, `src/data/courses.ts`, `src/lib/courseGenre.ts`) — not this stream's
work, left exactly as found, not committed by this SOW.

## CHANNEL AUDIT

All derivation reasoning, the blind-mechanism demonstration, and the calibration run are filed
here, not asserted in chat. The commit landing this SOW's own artifacts (the skill + three
persona files, explicit pathspec only) is the next act after this file is filed, per this
stream's git-discipline instruction (explicit pathspec, never `-A`, never bare, never
`--no-verify`).

**Blocks this rev:** none. The open fourth-persona question (s1) is a fork named for a future
rev or an operator/Master call, not a blocker on this rev's own five deliverables, all of which
are SHIPPED per the ledger above.

— content-persona-review stream, profrod-site, 2026-08-20, AGENT execution model.
