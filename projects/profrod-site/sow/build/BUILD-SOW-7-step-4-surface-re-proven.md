---
sow: build
project: profrod-site
rev: g
n: 7
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes: f
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 5eafa19
last_head_work_repo: 4e8c869
issue_first: true
ledger:
  - claim: step-4-denominator-re-proven-in-this-repo-and-it-is-47-not-49
    state: FINDING
    commit: 4e8c869
    check: "cd <work_worktree> && grep -rnE '<(Starburst|Boomerang|AtomicOrbital|AtomicDecoration)' src | wc -l -> 49, per-shape Starburst 33 / Boomerang 8 / AtomicOrbital 7 / AtomicDecoration 1, summing to 49. `grep -cE '/(Job|HostingProvider)\\.tsx:'` over that same set -> 2, both <Starburst, at HostingProvider.tsx:47 and Job.tsx:74. RULING-005 s1 DROPS both pages at step 6, so step 4's surface is 47 sites / 27 files. Node v22.23.1 printed in the same block. Measured at 4e8c869 in profrod-site-build, NOT inherited from sa-site@7ba13a1."
  - claim: the-49-and-the-30-are-two-constructs-not-one-measurement
    state: FINDING
    commit: 4e8c869
    check: "BUILD-SOW-3 claim 6 measured 49 with `<(Shape|...)` (opening tags) and 30 with the BARE name pattern (also matching imports, definitions, comments). Re-run here: opening-tag files -> 29; bare-name files -> 30; `comm -23` of the two sorted sets -> exactly one path, src/brand-local/index.ts. Both numbers are correct for their own construct: 29 files contain a usage site, 30 files mention a shape. The phrase '49 sites across 30 files' propagated verbatim into RULING-004 s5, BOOT-PROFROD-MASTER-v2 s8.3 and this stream's own orders."
  - claim: the-30th-file-is-the-local-barrel-and-it-is-the-AtomicOrbital-export-surface
    state: FINDING
    commit: 4e8c869
    check: "grep -nE 'Starburst|Boomerang|AtomicOrbital|AtomicDecoration' src/brand-local/index.ts -> line 4 `export { Starburst, Boomerang, AtomicOrbital } from './primitives/RetroShapes'` and line 5 `export type { StarburstProps, StarburstRing, AtomicOrbitalProps }`. RULING-004 s5 REMOVES AtomicOrbital rather than replacing it, so removal touches both lines including the type export. AtomicDecoration is absent from the barrel - imported directly from compositions/. NOTE for a later reader: this is the CARVED LOCAL barrel, engine-free and in scope; it is NOT @sa/brand's index.ts, the barrel HANDOVER-SOW-1 s3(B) flagged as dragging the engine in."
  - claim: gradient-clipped-text-is-29-sites-not-4-and-26-move-on-one-line
    state: FINDING
    commit: 4e8c869
    check: "src/index.css:181-183 defines `.gradient-text { @apply bg-clip-text text-transparent bg-gradient-to-r from-primary to-accent; }`. A `bg-clip-text` grep returns 4 (the definition plus 3 inline JSX sites) and by construction CANNOT see a consumer of the class. `grep -rn 'gradient-text' src` -> 27 lines = 1 definition + 26 consumers, across HeroSection:57, Navigation:9/47, Welcome x6, Community x4, Workshops x3, ContentTypes, FeaturedCourses, LatestNotes, LatestFromLab, ProfRodEpisodes, ListingPageHero, StackBuilder:179, Contact:50, About:111, TeachingTamagotchis:73. Total retirement surface 29. SOW-6 s3 RETIRES gradient-clipped text everywhere, so 26 of 29 retire via the single class body at index.css:182-183; only Terms:117, Privacy:134 and Privacy:548 need individual edits."
  - claim: the-retirement-surface-and-the-ruled-heading-system-are-the-same-sites
    state: FINDING
    commit: 4e8c869
    check: "The 26 .gradient-text consumers enumerated above are section headers and hero/nav headings. SOW-6 s3 ruled chalk underline as the everyday default and chalkboard field for section headers on show surfaces. The sites the retirement empties are the sites the heading system fills, so retirement and replacement are ONE pass over one set, not two passes over two sets. Sequencing consequence recorded in s3 of this rev."
  - claim: my-own-opacity-predicate-was-wrong-and-the-fork-it-implied-does-not-exist
    state: FINDING
    commit: 4e8c869
    check: "Block BUILD-S4RECON-08 split 28 `bg-gradient` lines with `(from|via|to)-[a-zA-Z-]+/[0-9]` -> 11 with stop-opacity, 17 without. Reading the 17 at BUILD-S4RECON-10 falsified the split: ContentTypesSection:31/39/47 carry `/[0.03]` and About:130 carries `/[0.02...]` - Tailwind ARBITRARY-VALUE opacity, where a bracket follows the slash and defeats a `[0-9]` predicate. True split 15/13. Of the 13: 4 are gradient-clipped text (retire), 4 are DYNAMIC template values, 1 is Footer:33's hardcoded Instagram brand gradient, 2 are SOW-6 claim 5's named field defects (QuizProgress:17, StackBuilder:234), 1 is AuthModal:154 (operator's per SOW-6 s6), 1 is CourseCurriculum:134. ZERO unclassified Prof Rod fields remain; the ten-site fork this seat was about to escalate does not exist."
  - claim: four-gradient-sites-are-data-driven-and-invisible-to-every-className-measurement
    state: FINDING
    commit: 4e8c869
    check: "QuizResult.tsx:74 `bg-gradient-to-br ${result.color}`, FeaturedCoursesSection.tsx:190 `bg-gradient-to-br ${course.gradient}`, CourseSidebar.tsx:114 `bg-gradient-to-br ${course.color}`, Courses.tsx:126 `bg-gradient-to-br ${course.color}`. The stops arrive from data, not from the class attribute, so no grep of src className strings - including all nine recon blocks in this rev - can state what these render. UNMEASURED SURFACE, named rather than smoothed. Their values live in content/ or a config object and are read before step 4 closes."
  - claim: the-demoted-family-palette-survives-as-a-course-surface-cluster
    state: FINDING
    commit: 4e8c869
    check: "grep -rn 'retro-orange\\|retro-teal' src | wc -l -> 17, across SIX files, every one under course/ or lesson/: QuizOption:19/20/34, CourseBottomCTA:15, CourseCurriculum:63/75/97/120/134, CourseDetails:51/54/59/62, CourseHero:30/34/77/78. visual-identity s2 DEMOTES Atomic Orange and Retro Teal to cross-brand pointer blocks only; a course page is a Prof Rod layout surface, not a pointer block. Invisible to the operator's cream eye-verdict at 10 percent opacity (CourseBottomCTA:15 sits inside the ratified wash group) and invisible to lint, tsc and build. Whether these resolve at the token definition or as 17 hand edits is UNREAD - s5 fork C."
  - claim: atomic-decoration-is-one-composition-rewrite-not-five-edits
    state: FINDING
    commit: 4e8c869
    check: "cut -d: -f1 over the usage set | sort | uniq -c -> src/brand-local/compositions/AtomicDecoration.tsx holds 5 of the 47 sites INTERNALLY. `grep -rl AtomicDecoration src` minus the composition itself -> exactly 1 importer, src/components/HeroSection.tsx. RULING-004 s5 maps the hero ornament role to a chalkboard field, so those five resolve as one composition rewrite behind one import. wc -l: AtomicDecoration.tsx 91 lines, RetroShapes.tsx 413 lines - the latter read IN FULL before any edit, since AtomicOrbital sits beside two primitives that survive (CLAUDE.md s4: no whole-file write without a full read)."
  - claim: n-7-is-free-by-enumeration-which-is-the-check-the-linter-cannot-make
    state: FINDING
    commit: 5eafa19
    check: "ls <sow_worktree>/projects/profrod-site/sow/build/ -> six files, BUILD-SOW-1 through BUILD-SOW-6. `grep -h '^n:' *.md | sort -n` -> n: 1,2,3,4,5,6 - contiguous, no duplicate, filenames and frontmatter reconciling 1:1. n: 7 is the fresh increment. profrodai/RULING-008 s4 measured sow-lint 0.11.0 as carrying NO cross-file uniqueness check for n: within a stream directory (two SOWs at n: 1 both linted clean), so a green lint is not evidence of a free integer and this enumeration is."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-7 - the step 4 surface re-proven, and three measurements that falsified their predecessors (RECON)

> **Created:** 2026-07-29 - supersedes rev-f - **Status: FINDING**, a RESTING status per the
> CLAUDE.md s5 terminal-state rule; **lifecycle: RECON** because nothing landed in code this rev.
> Cites `profrodai/RULING-004`, `RULING-005`, `RULING-006` (incl. A1 and A2) and `RULING-007`.
> Cross-org citations qualified per `profrodai/RULING-003 s2`. ASCII-only.

## 0 - THE CITATIONS, AND WHAT READING THE BINDING FORM CHANGED

`RULING-004 s8`, `RULING-005 s6` and `RULING-006 s7` each address this stream by name; SOW-6 s0
records that SOW-4 and SOW-5 cited none of them. This rev cites all four, and the citation is the
receipt.

Reading the binding form rather than a record of it changed three things this rev, which is the
argument for the rule better than any restatement of it:

1. `RULING-005 s1` drops two pages that between them carry two motif sites. The 49-site denominator
   predates that ruling. Nobody would have found this by re-reading BUILD-SOW-3's build order.
2. `RULING-006 A2` - which did not exist when the predecessor read - hands this stream two binding
   block mechanisms (s2 below), and names this stream's own SOW-5 s4 as the second payer that
   cleared s12's recurrence bar.
3. `RULING-008 s4` - context, not binding on build - states the linter's blind spot that makes this
   rev's `n:` enumeration necessary rather than ceremonial.

## 1 - THE CORRECTED DENOMINATOR (ledger claims 1, 2, 3, 9)

**Step 4's surface is 47 sites across 27 files**, not 49 across 30, and the two figures in the
charter were never one measurement:

    opening-tag sites in src                 49   (Starburst 33, Boomerang 8, AtomicOrbital 7, AtomicDecoration 1)
    less RULING-005 drop pages               -2   (HostingProvider.tsx:47, Job.tsx:74 - both <Starburst)
    ------------------------------------------------
    step 4 denominator                       47

    files with a usage site                  29
    files mentioning a shape                 30   (the extra one is src/brand-local/index.ts, the barrel)

Both file counts are right for their own construct. `BUILD-SOW-3 s7` filed exactly this lesson -
bind a count to the construct you mean - about four other counts in the same session; the headline
figure it filed alongside them carried the defect it named. **Corrected at the source rather than
worked around**: `RULING-004 s5`, `BOOT-PROFROD-MASTER-v2 s8.3` and this stream's spawn orders all
carry the phrase and all read as one measurement.

**AtomicDecoration.tsx holds 5 of the 47 internally, behind ONE importer** (`HeroSection.tsx`), so
the largest single item in the build order is materially smaller than its headline: five of the
sites resolve as one composition rewrite. `RetroShapes.tsx` is 413 lines and gets targeted surgery,
not replacement - `AtomicOrbital` dies there and in the barrel's lines 4 and 5, beside two
primitives that survive.

## 2 - THE BLOCK MECHANISMS RULING-006 A2 BINDS ON THIS STREAM

A2's payments 1 and 2 modify how every block in this rev is written, and are in force from
`BUILD-S4RECON-05` on: **a pass-condition written as an unconditional echo is not a verdict** (the
guard is a `test` that kills the chain), and **print, then gate** (diagnostics on `;`, the assertion
on `&&`, so the operator sees the evidence whether or not the gate passes). Payments 3 and 4 bind
the Master, not this seat.

Every work block this rev opened with a `test`-gated anchor asserting `feat/build@{u}` reads
`origin/feat/build` and HEAD reads `4e8c869`, so a moved HEAD or a wrong upstream produced no
measurements at all rather than measurements of the wrong tree.

**This seat then reproduced payment 1's defect anyway - see s4 item 6.**

## 3 - THE SEQUENCING CONSEQUENCE (ledger claims 4 and 5)

The `.gradient-text` class at `src/index.css:181-183` carries **26 of the 29** gradient-clipped-text
sites. SOW-6 s3 retires the device everywhere. And the 26 consumers ARE the section headers and hero
headings that the same ruling gives a chalk underline or a chalkboard field.

**So retirement and replacement are one pass over one set.** The edit order that follows from the
bytes, rather than from the step list's grain:

1. `index.css:181-183` - the class body becomes the ruled everyday treatment. 26 sites move at once,
   and the diff stays readable.
2. Three inline clip sites by hand: `Terms:117`, `Privacy:134`, `Privacy:548`.
3. Show-surface section headers promoted from the everyday treatment to the chalkboard field - a
   per-site classification against the `visual-identity s6` register map, and the first place
   Chalkboard Green renders at all (SOW-6 claim 4: the green is absent because no dark structural
   surface exists; these headers are that surface).
4. `AtomicOrbital` removed at 7 sites plus barrel lines 4-5.
5. `AtomicDecoration` - one composition rewrite behind `HeroSection`.
6. `Starburst` 31 and `Boomerang` 8 by role, per `RULING-004 s5`'s table and s5 fork A below.
7. The two named field retints: `QuizProgress:17`, `StackBuilder:234`.

**The red margin rule has zero sites in step 4.** `RULING-004 s5` and SOW-6 s3 both put it on essay
and teaching surfaces - `/episodes/<slug>` and `/teaching/<track>` - which are build-order step 7.
The primitive is authored now and step 7 inherits it; its wiring count in this diff is honestly
zero, stated here so it does not read as an omission at the eye-verdict.

## 4 - THIS SEAT'S CORRECTIONS (an uncorrected instrument lies twice)

1. **Predicted 30 usage files, measured 29.** The prediction inherited the charter's construct
   mismatch instead of deriving it. Graded because a prediction graded only when it lands is not a
   prediction (SOW-4 s4.2's standard).
2. **Named `RetroShapes.tsx` as the 30th file; it is `brand-local/index.ts`.** The reasoning shape
   held - a file that names the shapes without rendering one - and the specific was wrong. Second
   time this session the general held and the particular missed.
3. **Counted gradient-clipped text as 4 when it is 29.** The predicate matched the utility class's
   BODY and could not see a single consumer of it by name. Same disease as claim 2, in this seat's
   own instrument, one block after flagging the risk in the charter's.
4. **Invented a `sow-lint --version` flag.** `sow-lint: path does not exist: --version`. The tool
   takes a path and NO flags, exactly as `BOOT-LITTLE-CLAUDE s1` states. Consequence: the v0.11.0
   figure in SOW-5 s6 is not re-verified here and is not repeated as fact.
5. **An unquoted glob.** `grep --include=*.tsx` - zsh expanded it before grep saw it and the step
   produced nothing.
6. **The DONE sentinel printed above a step that never ran.** `S4-RECON-10-DONE` sits behind `&&`
   and announced completion of a block whose last step had failed. **This is RULING-006 A2 payment
   1's exact defect class, reproduced by this seat one block after citing that amendment as
   binding.** Standing correction, this rev's own: a terminal sentinel proves completion only if
   every preceding step is gated; otherwise it is an echo wearing a verdict's clothes.
7. **The opacity predicate missed Tailwind arbitrary-value syntax** and produced a fork that does not
   exist (ledger claim 6). `(from|via|to)-[a-zA-Z-]+/[0-9]` cannot match `/[0.03]`. Four washes were
   misfiled as full-opacity defects, and this seat was one block from escalating ten sites of which
   zero qualified.

**The rate is worth naming.** Seven corrections across ten blocks is above SOW-6 s8's tell
threshold. What differs from SOW-6's case: every one was caught by the NEXT measurement, none
reached code, and four of them were caught by a check this seat wrote specifically to catch itself.
The recon is closing on a filed artifact rather than continuing - see s6.

## 5 - FORKS, FILED WITH LEANS (none resolved unilaterally)

**FORK A - the index-card/pennant contradiction in the charter.** `BUILD-SOW-3 s4`'s table maps
Boomerang's 8 badge sites to "index-card tab or pennant." Its scope paragraph, three lines later,
says index cards and pennants "arrive with the NEW surfaces - not with the reskin of inherited
ones. Nobody budgets for nine." Both cannot hold. **LEAN:** the scope paragraph governs motifs with
no inherited ROLE; Boomerang has one, so the index-card tab enters now as one of the four budgeted
primitives, and pennants defer to the teaching tracks at step 7 where a track marker has a surface.
This keeps the primitive count at four and honours substitution-by-role.

**FORK B - the red margin rule's zero wiring count** (s3 above). **LEAN:** author the primitive,
wire nothing, let step 7 inherit. Stated rather than silently omitted.

**FORK C - the demoted-palette cluster** (ledger claim 8). Seventeen lines across six course and
lesson files still name Atomic Orange and Retro Teal. **LEAN:** this is a bounded act of its own,
not step 4's tail - it is palette work (step 3's domain) surfacing late, and smuggling it into a
motif commit would make the diff unattributable, which is the property `d3ad795` was bought to
preserve. Whether it resolves at the token definition (one edit) or as 17 hand edits is UNREAD and
is the first measurement of the next block.

**FORK D - the four data-driven gradient sites** (ledger claim 7). **LEAN:** read the data surface
before step 4 closes. Do not classify what no instrument in this chain can see.

Rev-c s8's four standing forks are unchanged and unresolved: Projector Blue keep-or-drop; the
annotation typeface; the chalkboard motif's reach into HUD-card templates; the lab page's home
(canon stands - pointed-to, not hosted).

## 6 - THE ANALYSIS-PARALYSIS GUARD, INVOKED BY THIS SEAT ON ITSELF

CLAUDE.md s3: three consecutive read-only blocks with no design, decision, diff or escalation
produced is a hard stop. **Blocks `BUILD-S4RECON-05` through `BUILD-S4RECON-10` are six.**

The one-sentence reason nothing was produced: each measurement falsified the construct of the one
before it, which is real work and is not an artifact. **This file is the guard's required output.**
The next act is a diff, not a read.

## 7 - CARRY-FORWARD

- **Fork C's token question** is the next block, and it decides whether the demoted palette is one
  edit or seventeen.
- **`origin/main:ROD.md` remains unread** (SOW-6 s5). It is a rewrite, not an amendment, and its new
  s1.5 expands the D19-gated term, making `RULING-007 s3`'s fence trippable by PARAPHRASE. Step 4 is
  motif work and writes no copy, so this rev does not trip it - but the alt text on new primitives
  IS prose on a property surface, and the read is owed before that text is authored.
- **There is exactly ONE RULING-007**, the 128-line file on disk, confirmed by this seat's own
  `wc -l` at staging. The Master's correction stands: the relay text SOW-6 s5 compared against was
  an unfiled draft, never a version, and is never cited.
- **SOW-6 s6's items stand unchanged:** the `brandGlobals` consumer count still unmeasured;
  `TeachingTamagotchisSection.tsx` importerless (it appears in this rev's gradient-text consumer
  list, which is a property of dead code, not a live site); `AuthModal` live and the operator's;
  `.dark` unreachable; four hardcoded gradient stops at `index.css` 58-80; the og-image and favicon
  asset gap; rev-d's `.nvmrc` lean and `doctor` threshold.
- **`Footer.tsx:33` is Instagram's brand gradient** in hardcoded hex on a social icon hover. Third-
  party brand mark, not Prof Rod palette. Recorded so a later sweep does not retint it as a defect.

## 8 - THE INTEGER (Delta 9)

**66 operator-minutes**, 23:04:41 to 00:10:29, measured from per-block `date` stamps.

The session crossed midnight into 2026-07-29, and unlike SOW-6 s7 this crossing is **continuous**:
the largest inter-block gap is 27 minutes and every gap is consistent with relay latency, with no
sleep discontinuity to launder. The clock SOW-6 could not honestly compute is re-established.

Composition, because the number without it would mislead: boot and sync 18 minutes, the 15-file
2496-line read 26 minutes, six recon blocks 22 minutes. Almost all of it is relay and reading;
**zero minutes of it are step 4 edits**, which have not begun. Recorded as a running measurement,
not as the build's integer - that one belongs to Gate 1 and to the golden page.

## 9 - RESUME POINTER

**State:** steps 1, 2 and 3 DONE and gated at `profrod-site@4e8c869`, pushed to
`origin/feat/build`. `d3ad795` is the provenance anchor and `git diff d3ad795..HEAD` remains the
whole reskin as one diff - keep it that way. Records at `org-build`, `feat/build`, upstream
`origin/feat/build`. **The records branch has DIVERGED from `origin/main`** - one commit of mine
absent from main, five of main's absent from mine (`merge-base b3dad50`), proven by
`merge-base --is-ancestor 5eafa19 origin/main -> rc=1`. This stream did NOT rebase: `5eafa19` is
published, and replaying it needs a force-push, which `BOOT-LITTLE-CLAUDE s4` and `RULING-006 s4`
give to the Master alone. **The main-only rulings were read via `git show origin/main:<path>`** -
read-only, no rewrite, and it serves the purpose the sync order had. Integration is the Master's
act, raised rather than assumed.

**Next act:** Fork C's token measurement, then the s3 edit order beginning at
`src/index.css:181-183`. `make verify` after every step (~25s; attributability is what the baseline
bought), with `node --version` printed in the SAME block - Node 22 required, nvm is per-shell.

**Do not re-pay:** BSD `sed -i ''` with the space; `cmd | head || echo NONE` is a dead guard;
`grep -c` returning 0 exits 1; tokens.ts hex values are stale COMMENTS and `colorTokens` is unwired
- the live palette is `src/index.css` `:root`; a section label states what was RUN, never what the
result MEANS; and now: a DONE sentinel is not a completion proof (s4 item 6), and a Tailwind opacity
predicate must match arbitrary-value bracket syntax (s4 item 7).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** Nine recon blocks produced findings that lived only in the relay until this filing;
the guard in s6 fired on that gap rather than a closeout confessing it later. Four forks are filed
with leans in s5 and none was resolved unilaterally. `sow-lint` is not runnable in the authoring
environment; the self-lint gate (CLAUDE.md s5, binding) runs in the drop block BEFORE the commit,
chained with `&&`, and this SOW is not filed if it fails.
