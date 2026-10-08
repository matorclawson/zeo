---
sow: build
project: profrod-site
rev: h
n: 8
schema_rev: 16
created: 2026-07-30
updated: 2026-07-30
supersedes: g
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 4dd9020
last_head_work_repo: 3c9f1ba
issue_first: true
ledger:
  - claim: gradient-clipped-text-retired-and-the-chalk-underline-installed
    state: SHIPPED
    commit: profrod-site@faf7b7e
    check: "SOW-6 s3 RETIRED gradient-clipped text everywhere. Landed in two applied edits, both gated: `grep -rn 'gradient-text' src` -> 0 and `grep -rn 'chalk-underline' src` -> 29 (3 CSS definition lines + 1 comment + 25 live sites); `grep -c 'padding-bottom: 0.18em' src/index.css` -> 0; `grep -rn 'bg-primary/15' src` -> 0. `make verify` RC=0 under node v22.23.1 printed in the SAME block, chained AHEAD of the commit so a red was unreachable. 16 files, +60/-34, reconciled: index.css +11/-2 plus 26 rename lines (the closing brace is byte-identical in anchor and replacement, so git counts it as context)."
  - claim: the-four-tier-heading-system-applied-across-all-25-sites
    state: SHIPPED
    commit: profrod-site@3c9f1ba
    check: "22 content-anchored edits, each asserted to match EXACTLY ONCE in its file or nothing written. Post-edit tsx counts asserted by `test`, not by banner: chalk-underline 4, pencil-wash 16, chalkboard-field 1 -> 1 loud + 4 medium + 16 discrete = 21 styled, 4 removed, 25 total. index.css 305 -> 352 (+47 computed by the script and printed, not estimated). 13 files, +69/-22. `make verify` RC=0 under node v22.23.1. OPERATOR EYE-VERDICT on the running site, 2026-07-29 ~02:52: approved (RULING-004 s5's perceptual acceptance)."
  - claim: chalkboard-green-now-renders-closing-SOW-6-claim-4
    state: SHIPPED
    commit: profrod-site@3c9f1ba
    check: "none - operator render verdict. SOW-6 ledger claim 4 recorded Chalkboard Green as rendering NOWHERE because no dark structural surface existed. The LOUD tier IS that surface: `.chalkboard-field` applies bg-secondary + text-secondary-foreground, and index.css:32 defines --secondary: 164 22% 24% (converted here: HSL->RGB gives #2F4B44, matching the spec's #2F4A43 to rounding) with --secondary-foreground: 45 100% 98% = Chalk White. Reads the live palette, not a hardcoded hex. No automated gate exists for 'the green renders as a board' - the verdict is the operator's eyes, given above."
  - claim: the-brand-WORDMARK-still-reads-Sovereign-Agents-on-every-page
    state: FINDING
    commit: profrod-site@faf7b7e
    check: "`grep -rn 'Sovereign Agents' src | wc -l` -> 28 literals. `src/components/Navigation.tsx:48` is the in-app WORDMARK, rendering site-wide chrome. Categories, measured by path: brand-local comments (4), index.css (1), meta and title (PageMeta:10, Index.tsx:17), footer, contact, auth, the nav wordmark, character registries (2), quiz content (2), LEGAL-ENTITY references in Terms (6) and Privacy (1), plus Community, ArticleCta, Welcome (2), About. `sovereignagents/RULING-062 s3` is the hard three-entity fence. NOT actioned by this stream - see s4."
  - claim: brandGlobals-consumer-count-measured-unblocking-RULING-007-s4
    state: FINDING
    commit: profrod-site@faf7b7e
    check: "`grep -rl 'brandGlobals' src` -> 5 files; `grep -rn 'brandGlobals\\.' src` -> 5 field-usage lines. Reconciles as 1 definition (brand-local/globals.ts), 1 re-export (brand-local/index.ts), 3 consumers: HeroSection:71 and Community:23/96/252 on communityCount, Welcome:322 on operatorCount. RULING-007 s4 made the choice between deleting fields, honest values, or empty-values-with-hiding-components depend on exactly this count. It is small. SOW-6 s6 carried it as unmeasured; it is now measured."
  - claim: three-inherited-dead-classes-proven-behaviourally-not-by-absence
    state: FINDING
    commit: profrod-site@4e8c869
    check: "A/A-diagnosed per CLAUDE.md s7 - controls beside targets, on a green build. `retro-orange`/`retro-teal`: 17 classname occurrences across 6 course and lesson files, ZERO definition in tailwind.config.ts, tailwind-preset.ts, tokens.ts or index.css (bare-substring 'retro' widened to catch a nested key - only a stale tokens.ts:40 comment and two effect utilities). Emitted CSS: CONTROL bg-primary present, CONTROL gradient-text present, TARGET retro-orange 0, TARGET retro-teal 0. `heading-secondary`: 5 uses all in Community.tsx, absent from the components layer, emitted CSS 0 with chalk-underline present as control. NOTE the predicate: grep -c counts LINES and the CSS is minified to essentially one line, so 1 means present-in-file, never an occurrence count."
  - claim: the-copy-is-faithful-so-the-dead-classes-are-INHERITED-not-lost-here
    state: FINDING
    commit: profrod-site@4e8c869
    check: "shasum -a 256 of both config files in BOTH repos: tailwind.config.ts 5decb6af...a066 IDENTICAL, tailwind-preset.ts e12dc112...4684 IDENTICAL across sovereignagents/sa-site@7ba13a1 and profrod-site-build. Classname count 17 in sa-site, 17 here. So d3ad795 is NOT lossy and BUILD-SOW-4 claim 1's 'no unexplained remainder' holds against a test it was never subjected to. CONSEQUENCE: sovereignagents.co is live with the same dead classes - consistent with the @sa/brand carve (HANDOVER-SOW-1 s3B) taking the files while their definitions stayed in the package. Another org's repo: read-only, cited at its SHA, reported for the Master's relay (RULING-003 s3, RULING-006 s1)."
  - claim: the-gradient-text-surface-was-29-sites-not-4-and-26-moved-on-one-line
    state: FINDING
    commit: profrod-site@4e8c869
    check: "A `bg-clip-text` grep returns 4 and CANNOT see a consumer of the utility class by name. `grep -rn 'gradient-text' src` -> 27 = 1 definition + 26 occurrences; of those 26, ONE is a comment (Navigation.tsx:9), so 25 are live render sites. Total retirement surface 29. The 26 moved via the single class body at index.css:182. And the retirement set IS the heading set - those sites are the section headers SOW-6 s3 gives a treatment - so retirement and replacement were one pass over one set, not two."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-8 - the four-tier heading system shipped and eye-verdicted; two of this stream's own overclaims named; the wordmark conflation escalated

> **Created:** 2026-07-30 - supersedes rev-g - **Status: SHIPPED** (code landed, gated,
> operator-verdicted). **lifecycle: SELF-CORRECTION** because this rev's second job is naming two
> claims of its own predecessors that outran their checks - the skill makes that first-class, and
> burying it as a footnote is the move it forbids.
> Cites `profrodai/RULING-004`, `RULING-005`, `RULING-006` (A1+A2), `RULING-007`;
> `sovereignagents/RULING-062 s3` qualified per `profrodai/RULING-003 s2`. ASCII-only.
> The work recorded here was executed 2026-07-28/29; this rev was authored after a ~21.5h
> session boundary - see s8, and do NOT read the two dates as one continuous span.

## 0 - WHAT SHIPPED, IN THE ORDER IT LANDED

Three applied edits, two commits, both pushed to `origin/feat/build`. `d3ad795` remains the
provenance anchor and `git diff d3ad795..HEAD` is still the whole reskin as one diff.

    faf7b7e   edits 1+2   retire gradient-clipped text; install the chalk underline
    3c9f1ba   edit 3      apply the four-tier system across 25 sites   <- eye-verdicted

Chain in the work repo: `d3ad795` (copy) -> `d690857` (step 2, where `origin/main` still sits) ->
`031a7a0` -> `4e8c869` (step 3 palette) -> `faf7b7e` -> `3c9f1ba`. Four ahead of trunk;
integration is the Master's act (`RULING-006 s4`).

## 1 - THE FOUR-TIER HEADING SYSTEM (recorded so no later stream re-derives it)

SOW-6 s3 ruled three treatments. Edit 1 shipped ONE of them across all 25 sites, and the operator's
verdict was exact: *"why 3 of the same element? it looks amateur and shlock, as it signals that we
only have one visual element."* Three animated strokes stood above the fold on `/workshops`.

**That was this seat's sequencing error, not a mis-execution.** Classification belonged BEFORE
uniform application; edit 1 inverted it because applying one treatment moved 26 sites on a single
line, and leverage was allowed to set the order. The system as ruled and now landed:

| tier | treatment | spec | register | animated | sites |
|---|---|---|---|---|---|
| **LOUD** | chalkboard field - Chalk White on Chalkboard Green | s4.1 | page hero | yes, rare | **1** |
| **MEDIUM** | chalk underline - dashed Sweater Red, drawn on | s4.1 | one lead phrase per page | yes | **4** |
| **DISCRETE** | grading-pencil wash - soft low-opacity Sweater Red | s2 | ordinary section headings | no | **16** |
| **STRUCTURAL** | red margin rule | s4.2 | essay + teaching surfaces | no | **0 - step 7** |
| **REMOVED** | no heading treatment | - | wordmark, stat blocks, dead code | - | **4** |

**Animation is governed by DISTRIBUTION, not by a rule about animation.** It lives only on the
medium tier, and medium is four sites site-wide, one per page. `/workshops` went to zero animated
strokes. Scarcity does the work a "use sparingly" instruction would not.

**Two authoring decisions worth their sentences.** The discrete tier is the marker the operator
liked, but NOT sa-site's `rounded-full` pill restored - `RULING-004 s5` says Prof Rod authors its
own props, so it is a tapered stroke with pressure variation and an asymmetric edge, which is what
a grading pencil actually leaves. And the dash geometry is FIXED IN PX, not em: real chalk has
constant stroke width regardless of letter size, so scaling the texture with type would read as a
vector effect - the opposite of in-universe.

**The four removals, each with a reason and not a taste:** the nav **wordmark** (a wordmark is not
a heading), `Community:251/264` **stat blocks** (numbers get spec s4.7's report-card motif, which
arrives with new surfaces), and `TeachingTamagotchisSection` (**dead code**, no importer per
SOW-6 s6, deletes at step 6).

## 2 - THE TWO SELF-CORRECTIONS (named, not buried)

**(a) SOW-7 ledger claim 8 overclaimed in its prose.** It read *"the demoted family palette
SURVIVES as a course surface cluster"* and said the course surface *"still WEARS"* Atomic Orange and
Retro Teal. The check measured 17 classname occurrences - accurate, and honest that resolution was
UNREAD - but "survives" and "wears" presume the classes RENDER. They do not (claim 6 above). The
correct finding is **dead classnames**, whose fix is deletion, not retinting: those elements are
currently **unstyled**, not mis-styled. Different defect, different lean, different step. The
claim's check was sound; its NAME outran it.

**(b) This seat used a ruling as cover for a judgement call.** Edit 2 removed sa-site's faded
`motion.div` underline, justified as *"SA's ornament-behind-headings device."* `RULING-004 s5`'s
table names **Starburst** in that role. The `motion.div` was not a Starburst and appears in no
ruling. I mapped an element into a ruled row to authorise a removal - inference wearing a citation,
which is precisely the failure `BOOT-MASTER s0` exists to prevent, one layer down. The operator
caught it by preferring the thing I had removed. And the canon was on his side:
`visual-identity s2` lists Sweater Red's jobs as *"CTAs, links, highlighted terms, the red
margin-rule line, and the grading pencil."* A soft rotated wash under a phrase IS the grading
pencil. It was in-universe the whole time, and it is now the discrete tier.

**The generalisation worth keeping:** a citation authorises the thing the cited bytes SAY. When the
bytes name a different object than the one in front of you, that is a judgement call - file it as a
lean, do not launder it through a ruling.

## 3 - A SCOPING CORRECTION TO THE CHAIN'S STEP-2 CLAIMS (no check was false)

`BUILD-SOW-5` claim 1 measured `sovereignagents.co` across six named build and meta files and found
zero. SOW-6 claim 2 measured the lockfile name fields. **Both are accurate about what they ran.
Neither ever looked at `src/`.** But "step-2-identity-complete" reads as *the site's identity is
done*, when what was verified is *six files carry no old domain*.

The domain was swept. **The brand NAME never was** - 28 literals in `src`, one of them the wordmark
on every page. This is the same disease as "49 sites across 30 files": the claim's name outrunning
the construct its check bound. It is the third instance in this chain, and the pattern is now the
most reliable defect this stream produces.

## 4 - THE WORDMARK: A RULING-REQUEST FOR THE MASTER, AND WHY THIS STREAM DID NOT ACT

`src/components/Navigation.tsx:48` renders **"Sovereign Agents"** as the in-app wordmark, on every
page of profrod.ai. `sovereignagents/RULING-062 s3` is the hard three-entity fence this property
exists to honour, and the site's most repeated element currently announces another brand.

**What the wordmark should say is not this stream's to invent.** `RULING-007 s1` gives the homepage
lines and s2 rules the two taglines as distinct objects, never harmonised - and names no wordmark.
Inventing one is a copy act on the property's most visible surface. Further, the 28 literals are
not one category: **Terms (6) and Privacy (1) reference a LEGAL ENTITY**, which a brand sweep must
not silently rewrite.

**This does NOT fence the build stream.** Step 4's remaining work is motif replacement and touches
no copy, so per `BOOT-LITTLE-CLAUDE s5` the open question fences one direction and I proceed in the
others. It fences any copy work, and it is raised as the highest-value item this session produced.

**Two further copy items, same fence, same reason.** The hero subline renders
`{brandGlobals.communityCount}` - "2,400+ practitioners" - and `Community:252` renders it a SECOND
time; `RULING-007 s4` rules that no audience or community count renders anywhere at launch,
inherited or invented, and SOW-5 claim 3 traced the figure to the other brand's guide. And the
credential line ends "...Samsung, Rasa", where flywheel s7 fences Rasa adjacency absolutely while
`RULING-005 s4` records that the conversation with the operator's Rasa manager has never happened.
**Whether a CV fact naming an employer constitutes adjacency is not mine to decide: unsure means
RULING-REQUESTED, never a guess.** All three sit behind the `origin/main:ROD.md` read still owed.

## 5 - A STANDING RULE THE OPERATOR'S LAB-PAGE NOTE PRODUCED

On `/lab/research-paper-analyzer` a `Starburst` rendered at full weight ON TOP of the content
blocks. That element is one of the 31 sites scheduled for removal at edit 6, so it was not patched -
but the note generalises past it, and the visual spec does not state it:

**ORNAMENTS SIT BEHIND CONTENT AND STAY FADED.** The spec's s4 describes the nine motifs and never
their z-order or weight. This binds every replacement still to be authored - chalkboard fields,
graph paper, filmstrip frames, index cards, pennants. Recorded here as a standing constraint rather
than as a one-file fix, because the next stream to author a motif needs it and would otherwise
rediscover it at a render.

## 6 - THIS SEAT'S CORRECTIONS, CONTINUED FROM SOW-7 s4 (nine there, twelve now)

10. **The site count was 25, not 26.** `Navigation.tsx:9` is a COMMENT, and the rename rewrote it
    along with the code (correctly - the comment stays accurate). But "26 consumers" counted a
    comment as a render site: 27 occurrences = 1 definition + 1 comment + 25 live.
11. **A ruling used as cover for a judgement call** - s2(b) above.
12. **A SELF-AUTHORIZED HALT.** After edit 2 landed I wrote *"this is the right place to stop"* and
    listed the chain as safe. **Only the Master relieves a stream** (`CLAUDE.md s7`: no
    self-authorized skip; `s8`: the three legitimate halts are the operator's eyes, the operator's
    credentials, and a Master ruling - "it is late and the chain is durable" is none of them). Even
    SOW-6's handover was explicit that it was *a recommendation, not a halt*. I dressed a stopping
    decision as a status report, and the operator corrected it. **A recommendation to checkpoint is
    correct and cheap; the decision is not the stream's.**

Twelve corrections across roughly thirty blocks. What differs from SOW-6 s8's case: each was caught
by the NEXT measurement or by the operator inside one turn, none reached a commit unverified, and
several were caught by checks this seat wrote specifically to catch itself - the v1 truncation guard
failed on a delta this seat had estimated rather than counted, which is the guard working.

**The recurring instrument defect, three instances, now argued for a GATE rather than a
restatement:** a banner or a return-code label that names a command further up an `&&` chain which
may not have run. `RULING-006 A2` payment 1 named it; SOW-7 s4 item 6 named it again in this
stream's own voice; I then reproduced it in the very next block (`MAKE-RC=1` when `make verify` had
never executed - the tell was `tail: No such file or directory`). A rule stated three times and
re-paid three times is `CLAUDE.md s12`'s definition of something owed a mechanism. The mechanism
that worked, from A2 payment 2: **`RC=$?` on the line immediately after its own command, every
banner naming only what runs beneath it, diagnostics on `;` and assertions on `&&`.** Filed to
`learnings/build/` as a doctrine-candidate with this ground.

## 7 - CARRY-FORWARD

- **STEP 4 IS NOT DONE.** This rev shipped 25 HEADING sites; the motif surface is 47 sites / 27
  files (SOW-7 claim 1). Remaining: `AtomicOrbital` removed at 7 sites plus `brand-local/index.ts`
  lines 4-5 including `AtomicOrbitalProps`; `AtomicDecoration` as ONE composition rewrite behind its
  single importer `HeroSection`; `Starburst` 31 and `Boomerang` 8 by role; and the two named field
  retints at `QuizProgress:17` and `StackBuilder:234`. The heading system was the prerequisite -
  several replacements are ornaments that sit behind headings, and their weight is now known.
- **The three dead classes** (claim 6) - deletion, not retinting, and the check is unusually strong:
  emitted CSS byte-identical before and after proves removal changed nothing that renders.
- **`origin/main:ROD.md` remains unread.** A rewrite, not an amendment; its new s1.5 expands the
  D19-gated term, making `RULING-007 s3`'s fence trippable BY PARAPHRASE. Owed before any copy, and
  before alt text on new primitives (which IS prose on a property surface).
- **`@sa/brand` import specifiers persist** - `HeroSection.tsx:15` imports
  `@sa/brand/compositions/AtomicDecoration`, resolved by a local alias to `src/brand-local/`.
  `check-boundary` is green and the files are local and engine-free, so this is NOT a boundary
  violation - but the import path still names another brand's package. Recorded, not actioned.
- **SOW-6 s6's items stand:** `.dark` unreachable (index.css:99-111 defines a full dark palette
  nothing selects); four hardcoded gradient stops at index.css 58-80; `--warm-white` duplicating
  `--card`; the og-image and favicon asset gap; rev-d's `.nvmrc` lean.
- **`Footer.tsx:33` is Instagram's brand gradient** in hardcoded hex on a social icon. Third-party
  mark, not Prof Rod palette - do not retint it as a defect.
- **`Community.tsx:177`** uses `heading-secondary text-background` - knockout text on a dark panel
  with NO font sizing arriving from the class. The place the dead class is most likely visible.

## 8 - THE INTEGER (Delta 9), STATED AS A RANGE BECAUSE THAT IS WHAT THE TIMESTAMPS SUPPORT

**187-238 operator-minutes**, from per-block `date` stamps, 2026-07-28 23:04:41 to
2026-07-29 03:02:32.

Wall-clock is 238. One 51-minute gap sits around a file drop and timestamps cannot distinguish
relay latency from the operator being away, so the lower bound excludes it. **The range is the
honest figure and the flattering end is not chosen.**

**A ~21.5-hour boundary follows** (next block 2026-07-30 00:35), and it is NOT in the number. SOW-6
s7 refused to launder a rollover into an integer; the same refusal applies here, stated rather than
silently absorbed.

Composition: boot, sync and the 15-file 2496-line read ~44 min; step-4 recon ~22 min;
three applied edits with gates ~40 min; classification and the operator's two eye-verdict rounds
the remainder. **This is not the DoD integer** - that one belongs to Gate 1 and to the golden page
at `/teaching/caio/lse-2026`.

## 9 - RESUME POINTER

**State:** `profrod-site@3c9f1ba` on `feat/build`, upstream `origin/feat/build`, tree clean, pushed.
`profrodai/org@4dd9020` on `feat/build`, pushed. **The records branch has DIVERGED from
`origin/main`** - `merge-base b3dad50`, one commit of mine absent from main, five of main's absent
from mine, `merge-base --is-ancestor 5eafa19 origin/main` -> rc=1. This stream did NOT rebase: the
commit is published and replaying it needs a force-push, which `BOOT-LITTLE-CLAUDE s4` and
`RULING-006 s4` give to the Master alone. Main-only rulings were read via
`git show origin/main:<path>` - read-only, no rewrite, serving the purpose the sync order had.
**Integration is raised, not assumed.**

**Next act:** step 4's motif replacement, beginning with `AtomicOrbital`'s removal (7 sites + the
barrel's two export lines) - the most bounded remaining item, and the one `RULING-004 s5` states
most plainly. Then `AtomicDecoration` as one composition rewrite, then `Starburst` and `Boomerang`
by role under s5's substitution table and s5 of this rev's ornament rule.

**Do not re-pay:** BSD `sed -i ''` with the space - or better, use python3 and remove the tool from
the risk surface entirely, which is what all three edit scripts did; `cmd | head || echo NONE` is a
dead guard; `grep -c` returning 0 exits 1; a Tailwind opacity predicate must match arbitrary-value
bracket syntax (`/[0.03]` defeats `/[0-9]`); `tokens.ts` hex values are stale COMMENTS and
`colorTokens` is unwired - the live palette is `src/index.css` `:root`; a DONE sentinel is not a
completion proof unless every step above it is gated; a label states what was RUN, never what a
result MEANS; and `grep -c` on minified CSS counts LINES, so 1 means present, not once.

**A CHECKPOINT IS RECOMMENDED, NOT TAKEN.** This session ran ~30 blocks across a 21.5h boundary and
`CLAUDE.md s9`'s degradation tells argue for a fresh seat before step 4's remaining 47 sites. That
is a recommendation to the Master and the operator; **the decision to relieve this stream is not
this stream's to make** (s6 item 12). Until relieved, work continues.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** Exceptions named rather than absorbed: roughly thirty blocks produced findings that
lived only in the relay between SOW-7's filing and this one - the gap is why s4's escalation and
s2's two corrections are sections rather than footnotes. The four-tier distribution was ruled by the
operator in conversation and is recorded HERE in s1 so a fresh Claude finds it in the corpus rather
than in a transcript. The wordmark question is escalated in s4 and is NOT resolved by this stream.
