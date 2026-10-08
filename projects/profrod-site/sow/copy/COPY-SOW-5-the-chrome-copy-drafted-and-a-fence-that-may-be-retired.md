---
sow: copy
project: profrod-site
rev: e
n: 5
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: d
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 3dc1ad8
last_head_work_repo: 9209817
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: eighteen-literals-is-a-count-not-a-work-item
    state: FINDING
    commit: "profrod-site@9209817"
    check: "COPY-RECON-14 read all 18 'Sovereign Agents' occurrences IN CONTEXT rather than counting them. Disposition: 7 legal (Terms.tsx x6, Privacy.tsx x1 - charter s3, not this seat's); 3 code comments (tokens.ts:3, globals.ts:4, ChalkShapes.tsx:4 - not user-visible copy); 5 deliberate cross-property forwarding in Community.tsx (its own header states 'forwarding to Sovereign Agents'; ChalkShapes.tsx:4 cites RULING-004 s5 shared-universe canon - CORRECT AS WRITTEN, replacing them would break a ruled relationship); 3 GENUINELY STALE and user-visible (quiz.ts:441, quiz.ts:493, MatorRegistry.ts:83). The charter's '28 literals' and this stream's own '18' both counted occurrences and called the count work - BUILD-SOW-10 s6's measurement law, paid a fifth time."
  - claim: footer-has-no-dead-links-the-defect-is-omission
    state: FINDING
    commit: "profrod-site@9209817"
    check: "COPY-RECON-15 diffed Footer.tsx's 16 hrefs against App.tsx's 26 declared routes. EVERY footer href resolves, including /stack/openclaw via the /stack/:slug dynamic route. The charter s4 claim that 'one link points at a page RULING-005 s1 deletes' does NOT hold at this sha. What IS true: /school (App.tsx:72) and /notes (App.tsx:78) are live routes absent from the footer entirely - and /school is the surface RULING-027 s4 ranks FIRST."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# SOW - copy - Rev e - the chrome copy, drafted; and a fence that may already be retired

## 0 - What this is

Drafted replacement strings for `build` to apply under `RULING-027 s1` ("when content needs code,
this seat ASKS; it does not edit... the finding is the useful half and it stays this seat's to
make"). **No `src/` file is touched by this stream.** Every string below is quoted with its
`file:line` at `profrod-site@9209817` so `build` can apply by exact match rather than by search.

`RULING-035` and Master's relay closed rev d's three forks. This rev opens one new one at s4.

## 1 - THE THREE STALE STRINGS, DRAFTED

**`src/data/quiz.ts:441`** - a quiz result telling a profrod.ai visitor that the OTHER property is
built for them.
> CURRENT (tail): *"...not follow hype. Sovereign Agents is built for exactly this mindset."*
> DRAFTED: *"...not follow hype. This is the mindset the whole classroom is built around."*

**`src/data/quiz.ts:493`**
> CURRENT (tail): *"...lead generation, customer communication, logistics, monitoring. This is
> exactly what Sovereign Agents is built for."*
> DRAFTED: *"...lead generation, customer communication, logistics, monitoring. That is exactly
> what this classroom teaches you to build."*

Both keep the sentence shape, the register (`RULING-007 s3`: verbs over adjectives, no hype, no
boast), and the result's diagnostic meaning. Neither introduces the ZEO term - `RULING-017` A2
guardrail 1 makes first mention expensive, and a quiz result is the wrong surface to spend it on.

**`src/assets-local/characters/MatorRegistry.ts:83`** - alt text.
> CURRENT: *"Mator the robot, your Sovereign Agents guide"*
> DRAFTED: *"Mator the robot, your guide through the stack"*
Mator stays - `RULING-004 s5` and `BUILD-SOW-12` keep him as cast under the shared-universe canon.
Only the property attribution in the alt text is wrong.

## 2 - THE FOOTER: TWO ADDITIONS, NOTHING REMOVED

Nothing in the footer is broken. Two live surfaces are missing, and one of them is the priority
surface:

- **`/school`** - live at `App.tsx:72`, ranked FIRST by `RULING-027 s4`, named THE ZEO CHARTER by
  `RULING-026 s0`. **Absent from the footer.** Suggested placement: `learn`, first entry.
  Suggested label: **The ZEO Charter** (`RULING-026 s0`'s working name, operator-overridable).
- **`/notes`** - live at `App.tsx:78`, the surface `RULING-032` A2 names **Thoughts**. Absent.
  Suggested placement: `learn`, after Articles. Suggested label: **Thoughts**.

**Deliberately NOT proposed:** any removal. `RULING-034 s4`'s "lists only things that EXIST" is
satisfied by every current entry. The `stack` group's four entries all resolve; whether they should
survive the property's repositioning is a different question and not a copy defect.

**`build` owns the ordering decision** - this is a labels-and-inclusion finding, and
`RULING-033` A1(a) item 3 already has navigation as one pass.

## 3 - THE LEGAL LITERALS, PRINTED AND NOT DRAFTED (charter s3)

Seven occurrences read as legal-entity text in contract context. **This seat does not rewrite
these** and offers no drafted replacement. Printed for the operator's decision:

    src/pages/Terms.tsx:84    description="Terms of service for the Sovereign Agents website and educational resources."
    src/pages/Terms.tsx:136   Welcome to Sovereign Agents. These terms outline how we work
    src/pages/Terms.tsx:210   By accessing or using the Sovereign Agents website and
    src/pages/Terms.tsx:351   Sovereign Agents / Rod Rivera
    src/pages/Terms.tsx:522   {/* Sovereign Agents & Self-Hosted Models */}   [code comment]
    src/pages/Terms.tsx:533   8. Sovereign Agents & Self-Hosted Infrastructure
    src/pages/Privacy.tsx:97  description="How Sovereign Agents handles your data. Minimal collection, no tracking, your control."

**Note for the operator:** `:84` and `:97` are META DESCRIPTIONS, not contract text - they are
chrome that happens to live in a legal file, and `RULING-007 s2` FORK 1 rules meta strings as
property voice. This seat's read is that those two are copy and the other five are legal. **That
distinction is the operator's to confirm**, and nothing is drafted for either group until it is.

## 4 - RULING REQUESTED: does the Rasa credential survive `RULING-025`?

**The conflict, both sides read off disk this session:**
- `MASTER-CHARTER-PROFROD-COPY s3` (2026-08-01) fences **"ZERO Rasa/Maestro content"** and `s4`
  lists **"the Rasa credential line"** as inherited work to clear.
- **`RULING-025`, quoted verbatim inside `RULING-027 s2`: *"the Rasa Compatibility Constraint is
  RETIRED, everywhere, as of this ruling."*** `RULING-025` postdates the charter.

**The three live occurrences are biography, not product content:**

    src/components/HeroSection.tsx:108   Professor at ITAM - 15+ years in ML - Alibaba Cloud, Huawei, Samsung, Rasa
    src/pages/Workshops.tsx:105          { name: "Rasa", context: "Developer Relations and education" }
    src/pages/Workshops.tsx:163          ...across Alibaba Cloud, Huawei, Samsung, and Rasa...

**MY LEAN: the credential STAYS, and the charter's `s3` fence reads as superseded by `RULING-025`.**
Three grounds. (1) The retirement is later and says "everywhere." (2) These are true employment
facts in a credibility list beside Alibaba Cloud, Huawei and Samsung - removing one name from four
makes the list *less* true, and `RULING-007 s3`'s register is built on crediting lineage by name.
(3) A "Rasa/Maestro content" fence most naturally reads as *product* content - a competitor's
framing, its terminology - not as erasing where Rod worked.

**What I will not do is delete a true credential on a fence I cannot confirm is live.** If Master
rules the fence stands, the drafted replacement is a one-word deletion in three places and I will
file it same session.

## 5 - WHAT IS NOT DRAFTED, AND WHY

**The wordmark** (charter s4, first item). `RULING-007 s2` FORK 2 rules the public tagline verbatim
and fences the internal design name from every public surface, but **nothing ruled names what the
site's own wordmark says.** `Navigation.tsx` was not read this session. This is the next recon, not
a gap in the charter.

**The 2,400+ community counts** (charter s4). `RULING-007 s2` FORK 4 already rules the invariant -
**no fabricated or inherited number renders on any surface** - and explicitly leaves the
implementation (delete fields, honest values, or hiding components) to `build`'s measured consumer
count. **That is mechanism, not copy.** This seat has nothing to draft; the ruling is already
sufficient for `build` to act.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes.

## 6 - RESUME POINTER

**State:** `org@3dc1ad8` (SOW-4 committed, unpushed - trunk push is Master's).
`profrod-site@9209817`. Chrome drafting done for the three stale strings and the footer omissions.

**Fenced, not halting:** s4's Rasa question. Everything else in this SOW is ready for `build`.

**Next act:** recon `Navigation.tsx` and the wordmark surfaces (s5), which no ruling currently
specifies - likely a second ruling-request rather than a draft.

- COPY, 2026-08-07
