---
sow: build
project: profrod-site
rev: j
n: 10
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: i
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 1f3770b
last_head_work_repo: 0102680
issue_first: true
ledger:
  - claim: the-charters-asset-path-does-not-exist-the-directory-is-rod-not-profrod
    state: FINDING
    commit: profrod-site@0102680
    check: "`BUILD-SOW-1 s2` step 4(b) names `packages/assets/src/assets/profrod/`. `ls` on that path -> `No such file or directory`. `ls -d .../assets/*/` returns exactly three: `mator/`, `quackster/`, `rod/`. The Prof Rod assets live at `rod/`. Same class as `RULING-004 s4`'s misnamed guide - a path cited by name in a charter and never opened. Monorepo located at `sovereignagents/ducktyper/`, NOT `ducktyper-ai/` (a different collection: ducktyper-cli, heist, quackslides, quackverse-*)."
  - claim: seventeen-svgs-exist-not-sixty-one-and-the-47-act-face-assets-are-absent
    state: FINDING
    commit: profrod-site@0102680
    check: "`ls .../assets/rod | wc -l` -> 17. Enumerated: default.svg, default-right.svg, rod-mouth-{closed,mid,wide}{,-right}.svg (6 lip-sync), rod-rope-jump-0{0..4}.svg (5 animation frames), rod-pointing.svg, rod-poking.svg, rod-thumbs-up.svg, rod-typing.svg. `BUILD-SOW-1 s2` step 4(b) states 61 exist including 47 `act-*`/`face-*` added 2026-07-24 at `ducktyper@dedd4810`. THEY ARE NOT AT THIS PATH. Either this checkout predates that commit or they live elsewhere - UNREAD, and it gates s2's fork."
  - claim: four-of-ten-mator-roles-in-use-have-NO-prof-rod-equivalent-on-disk
    state: FINDING
    commit: profrod-site@0102680
    check: "`grep -rhoE '<Mator[^>]*variant=\"[a-z-]+\"'` plus the multi-line and dynamic forms -> ten distinct variants in use: teaching 5, greeting 5, confused 5, working 3, celebrating 3, reading 2, building 2, studying 1, searching 1, default 1 (+16 propless sites taking the component default). Excluding lip-sync and rope-jump frames, `rod/` offers FIVE usable poses: default, pointing, poking, thumbs-up, typing. MAPPED: teaching->pointing, greeting->default, working->typing, celebrating->thumbs-up, building->typing, default->default. UNMAPPED: confused (5 sites), reading (2), studying (1), searching (1) - NINE SITES with no honest substitution."
  - claim: the-swap-surface-is-triple-the-JSX-count-because-poses-arrive-from-DATA
    state: FINDING
    commit: profrod-site@0102680
    check: "JSX: `grep -rc '<Mator' src --include='*.tsx'` summed -> 50 sites across 35 files, one construct. DATA: `grep -rln 'matorVariant' src` -> 18 files including `src/data/courses.ts`; `grep -rln 'matorVariant' content` -> 10 files; `grep -c 'matorVariant' content-collections.ts` -> 1 schema field. FEATURE: `matorRecommends`/`MatorRecommendsBadge` -> 7 occurrences, all in FeaturedCoursesSection.tsx. This is `BUILD-SOW-1 s2` step 4(d)'s warning arriving: the swap must reach content frontmatter and the collections schema, not only components."
  - claim: MatorVariant-carries-26-members-and-the-site-uses-ten
    state: FINDING
    commit: profrod-site@0102680
    check: "`src/assets-local/characters/MatorTypes.ts` declares 26 union members across five comment-grouped families (core personality, action, level-indicator, course-specific, lip-sync). Ten are referenced anywhere in src. `MatorProps.variant` defaults to `\"default\"`, so the 16 propless JSX sites render the default pose - they are real sites for the swap, not absences. `MATOR_POSES` does NOT exist (grep -> empty); Mator's type shape is a flat union, unlike ProfRod's `PROFROD_POSES = [\"default\"]` one-member const array plus mapped-type registry."
  - claim: the-stack-builder-invisibility-is-element-density-not-position-or-stacking
    state: FINDING
    commit: profrod-site@0102680
    check: "Operator screenshot 2026-08-01 00:39 shows /quiz rendering its ChalkAtom visibly at `top-20`, the SAME offset as /stack-builder's invisible ChalkOrbit, on a nav measured at `h-16 md:h-20` (64/80px) - so neither occlusion nor the edit-7 stacking fix explains it. ChalkAtom draws three orbits + nucleus + three electrons; ChalkOrbit draws ONE dashed ellipse. Same size, same 15% opacity, roughly a fifth of the marks. This is the operator's 'it reads thin' verdict in its most extreme form, and it is an argument about element RICHNESS - which is fenced pending the motion-elements merge (SOW-9 s3)."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 021"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-10 - the character swap is scoped and BLOCKED on assets that do not exist (RULING-REQUESTED)

> **Created:** 2026-08-01 - supersedes rev-i - **Status: RULING-REQUESTED**, **lifecycle: ESCALATION**.
> Date printed by `date` in block `BUILD-CHAR-70` BEFORE authoring (`RULING-010 s8(b)`).
> Cites `profrodai/RULING-004` incl. A1, `-005`, `-006`, `-007`, `-009`, `-010` incl. A1.
> ASCII-only. Cross-org citations qualified per `profrodai/RULING-003 s2`.

## 0 - THE OPERATOR'S SCOPE DIRECTION, RECORDED FIRST

**Operator, 2026-08-01:** *"your goal here is to first finish all the visual elements of the
website, including swapping the mators with the rod equivalent variants, and only once all the
visual parts are finished, another little claude should handle the copy."*

**Recorded as ruled.** This rev drops the copy escalation this seat was about to file and re-scopes
to visuals. The wordmark and the 28 "Sovereign Agents" literals (`SOW-8 s4`) stand as a named
standing item for the copy stream, NOT for this one. The operator also directed that Sovereign
Agents becomes Prof Rod throughout - **with one narrow flag raised once and dropped: 6 literals in
`Terms.tsx` and 1 in `Privacy.tsx` read as a LEGAL ENTITY in contract text**, which is a different
act from rebranding chrome. Held for the copy stream's ruling, not decided here.

**Also recorded:** the vocabulary fork of `SOW-9 s3` is ruled - *"once motion-elements claude is
finished, master must merge its work such that you can use it."* This stream consumes; it authors
nothing further in `src/brand-local/`. That closes SOW-9's request in substance.

## 1 - WHAT BLOCKS THE SWAP

**The charter's asset path does not exist and its inventory is wrong by 44 files.**

    charter says:  packages/assets/src/assets/profrod/   61 SVGs
    disk says:     packages/assets/src/assets/rod/       17 SVGs

Neither error is this seat's, and both would have been discovered by a script rather than a read
had this rev not gone looking first. `BUILD-SOW-1 s2` step 4(b)'s `profrod/` returns *No such file
or directory*; the siblings are `mator/`, `quackster/`, `rod/`. And the 47 `act-*`/`face-*` assets
that step names as added at `ducktyper@dedd4810` are absent from that directory.

**The consequence is not cosmetic.** Excluding six lip-sync frames and five rope-jump animation
frames, Prof Rod has **five usable poses**. The site uses **ten** Mator roles.

## 2 - THE POSE MAPPING, AND THE FORK IT CANNOT CLOSE

| Mator role | sites | Prof Rod asset | status |
|---|---|---|---|
| `teaching` | 5 | `rod-pointing.svg` | maps - and it is `visual-identity s5`'s at-the-board |
| `greeting` | 5 | `default.svg` | maps |
| `working` | 3 | `rod-typing.svg` | maps |
| `celebrating` | 3 | `rod-thumbs-up.svg` | maps - s5's small celebration |
| `building` | 2 | `rod-typing.svg` | maps, SHARED with working |
| `default` | 1 + 16 propless | `default.svg` | maps |
| **`confused`** | **5** | **NONE** | **unmapped** |
| **`reading`** | **2** | **NONE** | **unmapped** |
| **`studying`** | **1** | **NONE** | **unmapped** |
| **`searching`** | **1** | **NONE** | **unmapped** |

**NINE SITES have no honest substitution.** `rod-poking.svg` is unassigned and does not serve any
of the four.

**THE FORK, three options, filed with a lean:**

**(a) COLLAPSE.** Map the four unmapped roles onto `default`. Cheapest, ships today, and it flattens
four distinct editorial intents into one pose on nine surfaces. **A visible quality cost, not a
hidden one.**

**(b) LOCATE THE 47.** `ducktyper@dedd4810` is named in the charter; this seat has not searched the
monorepo's history and has no write authority there (`RULING-009 s4`). If `act-*`/`face-*` exist,
the mapping likely completes and `visual-identity s5`'s named vocabulary - lectern, book-stack,
seated-reading, thinking - becomes satisfiable. **THIS SEAT'S LEAN: check before collapsing.** One
`git log` in a lane this stream reads but does not touch.

**(c) COMMISSION.** New Prof Rod poses are asset creation in the ducktyper monorepo - outside this
stream's authority absolutely (`RULING-009 s4`), and a DuckTyper Master matter.

**A finding for Sparring either way:** `visual-identity s5` lists a pose vocabulary - at-the-board,
chalk-in-hand, lectern, book-stack, seated-reading, thinking, presenting-toward, small celebration -
of which **at most three exist on disk**. The spec describes assets that have not been drawn. Not
this seat's document to amend.

## 3 - THE SURFACE, MEASURED (ledger claim 4)

    JSX          50 <Mator sites across 35 files
    src data     18 files carrying matorVariant, incl. src/data/courses.ts
    content      10 files carrying matorVariant
    schema        1 field in content-collections.ts
    feature       7 matorRecommends / MatorRecommendsBadge occurrences

**Poses arrive from DATA, not only from JSX.** Ten sites read `variant={matorVariant}` or
`variant={course.matorVariant}`, so the values live in content frontmatter and `src/data/courses.ts`.
Any swap that edits components alone leaves the data naming the other brand's character.

**One sequencing interaction, flagged not resolved:** `BUILD-SOW-2` records that sa-site's 112
documents are the other brand's editorial and must be REMOVED at step 5. If that holds, the 10
content-side `matorVariant` fields disappear with them and the data surface shrinks to 18 + 1. The
order of step 4 and step 5 therefore changes the size of both. **The Master's sequencing call.**

## 4 - MATOR'S DISPOSITION - AN OPERATOR FORK THIS SEAT WILL NOT TAKE

`visual-identity s5`: *"Mator and Quackster appear as guests in the classroom - on-canon, Mator
earnest, Quackster's wink - never as co-hosts of the brand."*

Today Mator is **the nav logo** (`Navigation.tsx:46`, every page) and **half the footer's
co-signature** (`Footer.tsx:373`, "Built with love by Prof Rod & Mator"). Both are co-host
positions by any reading. `BUILD-SOW-1 s2` step 4(d) offers keep / reduce / remove and notes that
removal means deleting imports, registry, types, 36MB of SVGs and the `matorVariant` fields.

**Filed with no lean.** It is a brand decision about another property's character on this one, and
the three entities are `sovereignagents/RULING-062 s3`'s hard fence.

## 5 - SIZE, AND WHAT IS NOT MEASURED

`du -sh` -> **rod/ 38MB across 17 files; mator/ 36MB.** sa-site's whole tree is 46MB and
`BUILD-SOW-1 s3` caps the copy explicitly: *"Do not copy all 61 blindly - that is 201MB."*

**Per-file sizes are UNMEASURED.** A five-pose copy is viable at the aggregate average but the
average may not describe the files: rope-jump frames could dominate. **The successor measures
per-file before copying**, and copies only variants whose SVG exists on disk (step 4(c)).

## 6 - THE GUARD, AND THIS SEAT'S CORRECTIONS 24-27

**Analysis-paralysis guard invoked (CLAUDE.md s3).** Blocks `BUILD-IDENT-63` through
`BUILD-CHAR-70` are **eight consecutive read-only blocks**; the guard fires at three. The
one-sentence reason: each measurement falsified the previous one's construct. **This file is the
guard's required output.**

24. **The cull chose by document order.** Edit 6 kept the first ornament in each file and culled the
    second, with no criterion for WHICH to keep - and on `/quiz` and `/stack-builder` that removed
    the richer one. "Keep one per page" needed a rule and got an unstated proxy.
25. **A wrong occlusion diagnosis, asserted from an inference.** This seat told the operator the nav
    was ~96px, inferred from `main`'s `pt-24`, and built an occlusion theory on it. `Navigation.tsx`
    measures `h-16 md:h-20` - 64/80px - and the operator's `/quiz` screenshot then falsified the
    theory outright.
26. **Measured button variants and called them character poses.** `grep -rhoE 'variant="[a-z-]+"'`
    matched every `variant=` prop in the codebase; `outline` 43 and `hero` 27 are shadcn Button
    values. The construct was "any variant attribute", not "Mator's pose".
27. **A predicate that dropped 18 of 50 sites** by assuming the tag and its props share a line -
    the same multi-line false-negative class as correction 20, walked into again with a different
    element, after this seat had already named that class in SOW-9.

**The through-line, and it is now four instances from one session:** an unstated proxy standing in
for the property actually wanted - document order for visual importance, a character class for "is
a JSX tag", a `pt-` value for a rendered height, `variant=` for a pose. Each was defensible, each
was wrong, and none announced itself as a proxy. **Filed to `learnings/build/` as a
doctrine-candidate: a measurement states the construct it binds to, or it is an assertion.**

## 7 - CARRY-FORWARD

- **Ornament density and weight** remain the operator's open verdict (*"it now reads thin"*, three
  times). Two levers are page-level and available to this stream: restoring the 8 culled second
  ornaments, and raising the sparse ones toward the lab page's proven-visible parameters. **The
  third - richer primitives - is fenced** pending the motion-elements merge.
- **`src/index.css` remains fenced** (`RULING-010 s9`) until the operator approves a typeface. The
  Shantell Sans proposal was WITHDRAWN at A1; what stands is a search brief for an OFL face in the
  single-stroke technical-lettering tradition, run by the operator or Sparring.
- **The wordmark, the 2,400+ counts, the Rasa credential line and `PageMeta`'s `BASE_URL`** all
  carry to the copy stream (`SOW-8 s4`, `SOW-9 s7`).
- **Three dead classes** and the **`Footer` information architecture** (OpenClaw, Runners, Models,
  Jobs Board - the other brand's product taxonomy, one link pointing at a page `RULING-005 s1`
  deletes) also belong to that stream.

## 8 - THE INTEGER

**No total is claimed for this rev.** It produced eight read-only blocks and one filed artifact
across 01:05 to 01:48 BST - **about 43 minutes of recon**, none of it edits. The session's earlier
measured windows stand as filed in `SOW-9 s8` and `SOW-8 s8`.

## 9 - RESUME POINTER, AND A RECOMMENDATION

**State:** `profrod-site@0102680` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
five commits ahead of `origin/main`. `profrodai/org@1f3770b`, pushed. Step 4's motif work is
complete and eye-verdicted across edits 4-7.

**Next act:** s2's fork (b) - one read-only `git log` in `sovereignagents/ducktyper` for
`dedd4810` and the `act-*`/`face-*` assets. If they exist the mapping completes; if not, the
operator rules collapse-or-commission.

**A RECOMMENDATION, NOT A HALT.** The character swap spans ~80 edit points across JSX, data,
content and a schema, and it is the one item in the build order where an error breaks the type
system rather than merely looking wrong - `ProfRodRegistry` is a MAPPED TYPE and poses, assets and
alt-texts must agree exactly. This seat's correction count is 27, four of them from one repeating
class, and the last four blocks each found its own measurement wrong before a proposal could form.
**A fresh seat would execute this more reliably**, and this file exists so it inherits measurements
rather than re-deriving them. **Only the Master relieves a stream** (`CLAUDE.md s7`, and this seat's
correction 12); until then work continues.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's scope direction (s0), the vocabulary-fork resolution (s0) and the
`/quiz` render verdict (ledger claim 6) were given in conversation and are recorded HERE so a fresh
Claude finds them in the corpus rather than in a transcript.
