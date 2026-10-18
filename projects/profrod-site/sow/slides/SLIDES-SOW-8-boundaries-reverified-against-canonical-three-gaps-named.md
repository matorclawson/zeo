---
sow: slides
project: profrod-site
rev: h
n: 8
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: g
status: FINDING
lifecycle: RECON
incarnation: bb891ee3
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-slides
branch: feat/slides
last_host: matormini-01
last_head_sow_repo: f5a206a72586749ee9cd7b9acccd6435908a553d
last_head_work_repo: 3024aa513b22466493c4d7929cfb4a59691926d7
issue_first: true
done_when: "grep -rn '69' /Users/rodbot/code/profrodai/profrod-site-slides/content/courses/claude-code-for-business/ -> 0 matches (positive-control checked: same grep on 'min read' -> 7/7) AND cd /Users/rodbot/code/profrodai/profrod-site-slides && make verify -> ends '✓ verify complete — safe to deploy'"
restaufwand: 3
ledger:
  - claim: canonical-boundaries-reverified-macro-position-holds-content-completeness-does-not
    state: FINDING
    commit: self
    check: "grep -noE 'mins? [0-9]+(\\.[0-9]+)?–[0-9]+(\\.[0-9]+)?' slides.md (EN-DASH, positive-controlled against a hyphen probe that returns 0) -> 37 ranges, matching RULING-044 exactly. Cross-referenced against section headers (grep -noE '^# .*|_class: [a-z-]+|Practice 0[1-5]|Live demo'): the three demo markers are BYTE-IDENTICAL to slides_v1.md (18-28, 31-41, 48-57) and the two practice-title minutes are unchanged (13, 16) -> the six macro boundaries this stream fixed (10/18/31/48/59/71) still land on the same topic transitions, lesson count stays six. But the canonical is NOT merely a finer timing pass on the same slide set: three content blocks exist in the canonical deck with zero representation in the six lessons as written (named in the prose, §2)"
  - claim: no-69-to-71-correction-exists-to-make
    state: FINDING
    commit: self
    check: "grep -rn '69' content/courses/claude-code-for-business/ -> 0 matches (exit 1); positive control on the same directory, grep -rln 'min read' -> 7/7 files hit, confirming the probe works and the zero is real, not a broken grep. The taught-duration figure was never embedded in shipped content — course/lesson duration fields carry independently-derived reading-time estimates (word count / 200wpm), not the spoken-delivery minute count — so RULING-044's owed numeric correction has no target in this repo. No file changed."
  - claim: gate-still-green-no-new-commit-needed
    state: SHIPPED
    commit: profrod-site@3024aa5
    check: "cd profrod-site-slides && make verify -> re-run in full, 6/6 stages, ends '✓ verify complete — safe to deploy'; full-log grep for 'error|fail|✗|✘' -> 0 matches; git status --short -> clean, HEAD unchanged at 3024aa5 (no content edit was required, so no new commit exists for this rev)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - `slides` Rev h - boundaries reverified against canonical, three content gaps named, nothing to correct in-file

## 0. What `RULING-044` owed and what this rev does

`RULING-044` ruled the canonical `slides.md` (1618 lines) authoritative over the twin
`slides_v1.md` this stream built from, held `feat/slides` from merge, and owed this
stream four small acts: re-verify the six boundaries, correct `69`→`71` wherever the
taught duration appears, leave prose alone if the boundaries survive, and re-gate. This
rev does exactly those four, in order, and reports precisely rather than smoothing.

**Headline: the six boundaries survive AS POSITIONS. They do not survive as COMPLETE
COVERAGE.** The canonical deck is not merely a finer timing pass on the same slide
set — it contains genuinely new material at three specific points, none of it present
in the six lessons as written. Reported at §2, with citations. **Nothing in this rev
rewrites lesson prose** — per `RULING-044 §3`'s explicit instruction, the decision to
add that material is Master's, not this rev's.

## 1. Boundary re-verification, with the positive control `RULING-044 §1` paid for

Applied first: the same en-dash trap that cost Master an hour, checked before trusting
any count.

    grep -oE 'mins? [0-9]+(\.[0-9]+)?-[0-9]+(\.[0-9]+)?' slides.md   (hyphen)  -> 0
    grep -oE 'mins? [0-9]+(\.[0-9]+)?–[0-9]+(\.[0-9]+)?' slides.md   (en-dash) -> 37

37 matches `RULING-044 §1` exactly (36 distinct, one repeat at `13–15`). **Positive
control passed before the count was trusted** — the hyphen probe's zero is real (proven
by the en-dash probe finding the same markers), not a sign the markers are absent.

**The three live demos — the majority of each lesson's content-mass — are
byte-identical in timing to the twin:**

    demo 1 (line 976, "Live demo 1")   marker at 982:  mins 18–28   <- matches slides_v1.md exactly
    demo 2 (line 1083, "Live demo 2")  marker at 1089: mins 31–41   <- matches slides_v1.md exactly
    demo 3 (line 1307, "Live demo 3")  marker at 1313: mins 48–57   <- matches slides_v1.md exactly

**The two practice-title minute marks used to anchor lesson boundaries are also
unchanged:** Practice 01's title lands at min 13 (line 752, preceded by the `13–15`
marker at 714), Practice 02's title lands at min 16 (line 844, preceded by the `15–16`
marker at 839) — both match `SLIDES-SOW-6 §2`'s figures exactly.

**Conclusion on the literal question asked ("does the finer structure move any
boundary, is the lesson count still six"): no boundary moves, and the lesson count
stays six.** The six macro topic-transitions this stream fixed — reframe / practices
1+2 / demo 1 / demo 2+practices 4+5 / demo 3+recap / production-checks+EU+Monday — are
still where they were. What changed is what's packed inside them.

## 2. Three content blocks the canonical deck has and the lessons don't

Found by reading past the timing numbers into the section headers themselves
(`grep -noE '^# .*|_class: [a-z-]+'`), then reading the narration at each new header —
not assumed from the header text alone.

**(a) A new ~2.5-minute "P&L bottleneck" reframe, inside Lesson 01's range (0–10).**
Three new slides between the domain-expertise stat and the chatbot/coworker reframe —
"Your real limit was never your ideas" (line 382, `mins 8–8.75`), "The old ceiling"
(392, `8.75–9.7`), "What changed" (422, `9.7–10.5`). Argument: delegation was always
capped by how many *people* you could brief and trust, not by ideas; an agent moves
that ceiling because it's unlimited, cheap, and tireless, so the "not worth delegating"
pile becomes the first thing handed off. **Zero representation in `01-chatbot-to-coworker.md`.**

**(b) Cross-industry generalization + a named sub-rule + a brief template, inside
Lesson 02's range (10–18).** "What this looks like in your function" (line 620,
`mins 13–15`) generalizes the three finance-flavoured demos to six business functions
(Legal, Sales, Ops, HR, Management) with an explicit named omission — CV screening is
deliberately left off because it's EU AI Act high-risk territory. "02 · Split it —
never simplify it" (905, within `17–18`) states a named rule — when a bounded job turns
out too big, split it into two bounded jobs rather than shipping a watered-down "v1 for
now" of the whole thing — that gets **cross-referenced again** in the new Part Four
material (§2c). "The anatomy of a brief that works" (940) gives a reusable 5-part brief
template (inputs / output / rules / evidence / stop). **Zero representation in
`02-the-five-practices-framed.md`.**

**(c) A new fourth part, inside Lesson 06's range (59–71) — the direct cause of the
69→71 shift.** The canonical deck is structurally **four parts, not three**: "Part four
· going further — How the pros make it bulletproof" (line 1480–1483, `mins 67–70.5`)
reframes each of the five practices as its industrial-scale, machine-enforced
equivalent (practice 1 → an "ambiguity score" that blocks a vague brief; practice 2 →
"split, never simplify" hard-coded; practice 3 → an adversarial second-agent reviewer;
practice 4 → "all state in files"; practice 5 → a hard-coded human checkpoint), closing
on a pullquote (1526–1530, `mins 70.5–71`): *"The conversation is volatile. The files
are permanent."* This is a complete, well-developed section, not a re-timing artifact —
it is what pushes the taught portion from 69 to 71, not mere finer annotation of the
same close. **Zero representation in `06-demo-vs-production-the-five-checks-and-monday-morning.md`.**

**Not counted as a fourth gap, recorded for completeness:** two smaller additions —
"Five practices — one mindset" (719, a framing slide before Practice 01) and
split-out extra depth slides on practices 3/4/5 ("03 · Make evidence part of the
deliverable" 1041, "The conversation is volatile. Files are permanent." 1193, "05 ·
Where a human always signs" 1267) — read by header and skimmed, not full-quoted here.
They read as depth-additions on topics the lessons already cover, not new topics, so
they're named but not treated as a fourth gap.

**A second instance of the exact authoring artifact `RULING-044 §1` found once**
(a stale sub-timing left over after a mid-deck insert): the "chatbot vs agent" slide's
own embedded marker still reads `mins 8–10` (line 495) even though it now follows the
new P&L section which already runs to `10.5` — and the "Monday morning" section's own
marker still reads `mins 67–69` (line 1572) even though it now follows the new Part
Four section which runs to `71`. Recorded, not chased further — it does not change the
macro picture, and `RULING-044 §5` scoped this rev to structure and provenance, not a
full internal-consistency audit of the deck's own annotations.

## 3. The `69`→`71` correction: nothing to change

`RULING-044`'s owed act #2 assumed the taught-duration figure appears in the shipped
files. It doesn't:

    grep -rn '69' content/courses/claude-code-for-business/  -> 0 matches (exit 1)

**Positive control, run first so the zero isn't mistaken for a broken probe:**
`grep -rln 'min read' content/courses/claude-code-for-business/` → 7/7 files hit. The
grep works; the zero is real. The course and lesson `duration:` fields carry
independently-derived **reading-time** estimates (word count ÷ 200 wpm, per
`SLIDES-SOW-7 §4`'s stated basis) — never the spoken-delivery minute count — so the
69→71 shift has no target to correct in this repo. **No file changed.**

## 4. Re-gate: green, unchanged, no new commit

`make verify` re-run in the worktree in full: 6/6 stages, ends `✓ verify complete —
safe to deploy`. Full-log grep for `error|fail|✗|✘` across the whole run: zero matches.
`git status --short`: clean. **`HEAD` is unchanged at `3024aa5`** — since §2's three
gaps are reported, not fixed, and §3 found nothing to correct, no content edit occurred
this rev, so there is nothing new to commit in `profrod-site`.

## 5. Resume pointer / what's owed next (`restaufwand: 3`, own unit = named content gaps)

1. The P&L-bottleneck reframe (§2a) — belongs in `01-chatbot-to-coworker.md`.
2. The cross-industry generalization + "split, never simplify" + brief-anatomy template
   (§2b) — belongs in `02-the-five-practices-framed.md`.
3. The Part Four "industrialised" section (§2c) — belongs in
   `06-demo-vs-production-the-five-checks-and-monday-morning.md`, and is the one with
   the clearest case for inclusion (it's a complete, self-contained, well-developed
   section the current lesson is simply missing, not a depth-add).

**This stream does not charter itself to write these** — `RULING-044 §3` reserved the
canonical-vs-twin call to Master and the operator's §8 checkpoint, and per the same
logic this stream is not unilaterally re-opening `feat/slides`'s content on its own
authority. `feat/slides` remains HELD per `RULING-044 §3` regardless of this finding —
this rev does not ask for the hold to lift. **If the operator's §8 answer comes back
"the twin was on screen,"** §2's three gaps become moot (the six lessons are already
correct as written) and this SOW's `restaufwand` collapses to 0 without further action
here — recorded so a reader knows which branch of the fork zeroes this out.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — the
three content gaps (§2) and the resulting `restaufwand` are recorded here, not in chat.
