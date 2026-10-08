---
sow: build
project: profrod-site
rev: i
n: 9
schema_rev: 16
created: 2026-07-31
updated: 2026-07-31
supersedes: h
done_when: "RULING-045 issued and triage execution order confirmed"
restaufwand: 0
status: RULING-REQUESTED
resolved_by: "ruling: RULING-045, ruling: 011"
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 0bf9888
last_head_work_repo: 9088c6d
issue_first: true
ledger:
  - claim: step-4-motif-substitution-complete-on-every-live-page
    state: SHIPPED
    commit: profrod-site@9088c6d
    check: "Three commits: 800d02d (6 decorative AtomicOrbital usages removed), 9302419 (chalk primitives + ClassroomDecoration, AtomicDecoration retired), 9088c6d (34-site substitution: 4 REMOVE, 8 CULL, 21 SWAP, 1 DIVIDER, asserted by `test` not by banner). Post-state measured with the CORRECTED predicate `<Starburst([ />]|$)`: Starburst 2, Boomerang 0, both survivors on Job.tsx and HostingProvider.tsx which RULING-005 s1 deletes at step 6. `make verify` RC=0 under node v22.23.1 printed in the same block for every commit, chained AHEAD of the commit so a red was unreachable."
  - claim: two-defect-classes-fixed-structurally-not-by-remembering
    state: SHIPPED
    commit: profrod-site@9088c6d
    check: "(a) INERT OPACITY: Starburst's `color = \"currentColor\"` is a DEFAULT that five sites overrode with an alpha-less literal, so their faded wrappers were inert and the shapes rendered full-strength - the operator's lab-page complaint. The chalk primitives have NO color prop, so `grep -rn 'color=\"hsl(var' src --include='*.tsx'` -> 0 and the bug is now unwritable, not merely repaired. (b) DEAD CLASS: CourseHero:77's text-retro-orange/20 became text-primary/15; dead retro-* occurrences 16 -> 15."
  - claim: the-heading-system-and-chalk-decoration-carry-operator-eye-verdicts
    state: SHIPPED
    commit: profrod-site@3c9f1ba
    check: "none - operator render verdict. Four-tier heading system approved 2026-07-29 ~02:52 ('much better'); ClassroomDecoration and the chalk atom approved 2026-07-31 ~01:22 ('all looks nice') and ~22:15 ('it is also very pretty'). RULING-004 s5's third fence puts perceptual acceptance in the operator's eyes and no gate exists for 'reads as drawn on a board'."
  - claim: THIS-STREAM-AUTHORED-ELEMENTS-IN-A-SCOPE-THAT-MOVED-THREE-DAYS-EARLIER
    state: FINDING
    commit: profrod-site@9302419
    check: "`profrodai/RULING-004 s5` fence 1 - cited verbatim in this stream's own edit-5 script header as authority - was SUPERSEDED by Amendment A1 on 2026-07-29, recording the operator's direction of 2026-07-28: 'your task is to create the motion elements'. `RULING-009 s4` records the motion-elements stream complied and shipped four ChalkDustPuff revisions. `RULING-009 s7` addresses THIS stream by name: 'build: s5's composition layer is shared ground; coordinate rather than duplicate.' This stream authored five primitives (ChalkShapes.tsx) and the composition layer (ClassroomDecoration.tsx) on 2026-07-31 without coordinating, citing the superseded fence."
  - claim: the-overlap-is-semantic-not-filesystem-and-both-branches-merge-clean
    state: FINDING
    commit: profrod-site@9088c6d
    check: "`git ls-tree -r --name-only origin/feat/motion-elements -- src/brand-local/` -> their elements live in src/brand-local/motion/ (ChalkDustPuff, ChalkLine, ChalkWriteOn, GoldStar, IndexCard, MarginRule, useLoopProgress.ts, vendor/{rng.ts,check-vendor.sh,vendor-sync.sh}). Mine live in primitives/ChalkShapes.tsx and compositions/ClassroomDecoration.tsx. ZERO shared filenames - a merge applies cleanly. The duplication is at the DESIGN layer: their ChalkLine overlaps my ChalkArc; their MarginRule is this stream's queued step-7 red margin rule; their IndexCard is the badge-role treatment SOW-7 Fork A leaned toward."
  - claim: decoration-layers-paint-OVER-content-on-pages-with-no-stacking-defence
    state: FINDING
    commit: profrod-site@9088c6d
    check: "Operator, 2026-07-31: 'under the text in the header/hero, once you scroll down it is above the text for the other elements below'. `grep -n 'relative z-10\\|z-10\\|isolate' src/pages/workflow/Workflow.tsx` -> EMPTY. The decoration wrapper is `fixed inset-0` with no z-index: positioned, so it paints in the positioned layer while <main>'s static content paints below it. The fix is NOT a bare -z-10 - the root div is `relative` with z-index auto, which does NOT create a stacking context, so a negative-z child would fall below its own opaque bg-background and vanish. It needs `isolate` on the root PLUS `-z-10` on the decoration, verified per page. UNFENCED and this stream's next act."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# PROFROD-SITE BUILD SOW-9 - step 4 shipped; and this stream built in a scope that had moved (RULING-REQUESTED)

> **Created:** 2026-07-31 - supersedes rev-h - **Status: RULING-REQUESTED**, **lifecycle: ESCALATION**.
> Date printed by `date` in block BUILD-COLLISION-54 BEFORE authoring, per `RULING-010 s8(b)`: a
> date a model writes is an ASSERTION; a date a machine writes is a MEASUREMENT.
> Cites `profrodai/RULING-004` **incl. Amendment A1**, `-005`, `-006`, `-007`, `-009`, `-010`.
> ASCII-only. Cross-org citations qualified per `profrodai/RULING-003 s2`.

## 0 - THE ESCALATION, STATED FIRST

**`RULING-009 s7` instructs this stream: "build: s5's composition layer is shared ground;
coordinate rather than duplicate." This stream did not coordinate, and the reason is not a
defensible one - it never re-read the ruling directory.**

`RULING-004 s5` fence 1 says a local primitives module in the site repo is site work and not the
motion-elements stream's job. **This stream quoted that fence verbatim in its own edit-5 script
header as its authority to author chalk primitives.** The fence had been superseded two days
earlier by `RULING-004` Amendment A1, recording the operator's direction of 2026-07-28 - *"your
task is to create the motion elements."*

**How the miss happened, measured rather than excused.** This stream's spawn orders named
RULING-004 through -008; 009 and 010 did not exist. Block `BUILD-READSTAGE-04` diffed the ruling
directories against `origin/main` at 2026-07-29 00:0x and returned only 006 and 008 as differing,
so A1 was genuinely not on main at that moment. **But this session then crossed two ~23-hour
boundaries and never re-enumerated `ruling/` again.** `CLAUDE.md s0`'s orient-in-the-decided-state
is a CONTINUING duty, not a boot-time one - and the longer a session runs, the more the corpus
moves underneath it. The rulings were found only because the operator's relay misrouted a Master
block naming RULING-009 and RULING-010 into this stream's terminal.

**Nothing is being reverted.** `RULING-008 s1(b)` kept a superseded artifact's bytes on disk so a
reader sees the incident rather than a clean slate; append-don't-revert governs at the record layer
and applies here. `9302419` and `9088c6d` stand. **Their disposition is the Master's, not this
seat's** - the same principle that made both motion-elements seats refuse to renumber their own
landed SOWs.

## 1 - WHAT SHIPPED (ledger claims 1-3)

Step 4 - the build order's largest item - is code-complete on every live page.

    800d02d   edit 4   six decorative AtomicOrbital usages removed
    9302419   edit 5   chalk primitives + ClassroomDecoration; AtomicDecoration retired
    9088c6d   edit 6   34-site substitution across 24 files

The SA motif surface is gone from every live page; the only survivors are on the two pages
`RULING-005 s1` deletes at step 6. `AtomicOrbital`'s definition and barrel export were deliberately
KEPT: `RULING-004 s5` grants a PERMISSION - orbitals in cross-brand pointer blocks - and a
permission cannot be exercised for a component that does not exist. Keeping it costs zero bundle
bytes because nothing imports it and rollup tree-shakes it out.

**Two things a name-only removal would have missed**, both handled at edit 5: `AtomicDecoration`
hand-rolled an SVG ellipse (rx=180 ry=60, dasharray 8 8, rotated -15) that is an atom's orbital
path by any reading - removing the component while leaving that would be removing the NAME and
keeping the MOTIF; and `KidneyShape`, a fifth SA primitive no count in this chain ever measured,
because every measurement matched a four-name list rather than the module's exports.

## 2 - THE OVERLAP, MEASURED (ledger claim 5)

`origin/feat/motion-elements` carries six shipped elements plus vendored machinery:

    src/brand-local/motion/   ChalkDustPuff  ChalkLine  ChalkWriteOn
                              GoldStar  IndexCard  MarginRule
                              useLoopProgress.ts
                     vendor/  rng.ts  check-vendor.sh  vendor-sync.sh

That is **six of the nine spec motifs**, built under `RULING-010 s3`'s ratified
`feTurbulence`/`feDisplacementMap` technique, with `RULING-009` A1's vendor pattern implemented.
`ChalkDustPuff` v5 carries an **operator render verdict PASS** (`c48f9d7`).

This stream's five primitives are hand-authored irregularity - **the edit-5 script header states
plainly that it declined feTurbulence** on a React-version dependency this seat had not verified.
**That is the ruled technique, declined without knowing it was ruled.**

**And it bears directly on the operator's verdict of 2026-07-31: "it now reads thin, the visual
vocabulary was richer in sovereign agents."** Two causes, and this rev claims only the first as
measured: the second-ornament cull removed 12 ornaments (this seat's lean, flagged as the most
aggressive line and approved); and richness in SA lived INSIDE single shapes - `Starburst` took
`rings`, `innerRadius`, and four ray-geometry props - where `ChalkOrbit` is one dashed ellipse and
`ChalkArc` one dashed curve. Hence *"in stack builder we only have an ellipse"* and *"in /contact
there is only an arc"*, while the atom - three orbits, nucleus, three electrons - reads as *"very
pretty"*. **Composition, not count.** The motion-elements vocabulary is richer on both axes.

## 3 - THE FORK, WITH LEANS (this is the ruling requested)

**Which element vocabulary does profrod.ai's page decoration use, and who authors it?**

**(a) KEEP BOTH, split by kind.** This stream's primitives are STATIC page ornaments; theirs are
PROGRESS-DRIVEN motion elements (`useLoopProgress`). Different in kind, both in `brand-local/`.
Cheapest, and it leaves two chalk vocabularies in one repo for a later reader to reconcile.

**(b) CONVERGE on the motion-elements vocabulary where it overlaps.** `ChalkArc` yields to
`ChalkLine`; step 7's margin rule uses `MarginRule`; the badge role uses `IndexCard`; `GoldStar`
serves spec s4.6's earned marks. This stream KEEPS `ChalkAtom` and `ChalkOrbit`, which have no
counterpart and which the operator verdicted as pretty. **THIS SEAT'S LEAN**, on three grounds:
motion-elements holds the scope by `RULING-004` A1; their elements are further along (ruled
technique, vendored RNG, operator-verdicted); and convergence is the direct answer to the thinness
verdict rather than a second attempt at it.

**(c) HAND OVER entirely.** Element authoring returns wholly to motion-elements; `build` consumes
what that stream publishes and authors nothing in `brand-local/`. Cleanest scope line, slowest -
and it strands the ornaments already shipped and verdicted across 21 sites.

**`RULING-009 s6` already holds the adjacent question open** - *"whether the element work should
continue at all versus the build stream's step 4 - a sequencing question for the operator, not a
rule."* This fork is that question arriving with its collision measured.

**What this stream will NOT do while the fork is open:** author any further element or composition
in `src/brand-local/`. Per `BOOT-LITTLE-CLAUDE s5` an open question fences ONE direction and does
not halt the stream - s4 is the unfenced work.

## 4 - ALSO NOW FENCED: `src/index.css`

`RULING-010 s9`: *"STILL FENCED until the operator approves s2: choosing the face, editing
`src/index.css`, adding any font binary."*

This stream edited `index.css` three times - the chalk-underline retirement and the four-tier
heading system, at `faf7b7e` and `3c9f1ba`, both on 2026-07-29. **RULING-010 was filed 2026-07-31.
Those edits precede the fence and are not violations.** From here `index.css` is closed to this
stream, and it is worth naming that the enrichment work this seat was about to propose would have
gone straight through it.

**A scope question for the Master, asked rather than assumed:** s9's three fenced items are all
font-adoption acts, so the natural reading is that *"editing src/index.css"* means editing it to
add `@font-face`/`font-family`. Read literally it fences ALL edits to a file that also holds the
entire palette and every chalk class. **This seat reads it narrowly and is not acting on that
reading.** Confirmation or correction requested.

## 5 - THE Z-INDEX DEFECT (ledger claim 6) - UNFENCED, AND THE NEXT ACT

The operator's observation is diagnostic: *"under the text in the header/hero, once you scroll down
it is above the text for the other elements below."* `Workflow.tsx` contains no `z-10`, no
`relative`, no `isolate` - the decoration is `fixed inset-0` and positioned, so it paints above
static in-flow content regardless of DOM order.

**The fix needs both halves or neither works**, which is why this seat deferred it rather than
shipping a bare `-z-10`: the root div is `relative` with z-index `auto`, which does NOT create a
stacking context, so a negative-z child falls into the ROOT context's negative layer - below the
root div's opaque `bg-background` - and disappears. `isolate` makes the div a stacking context;
`-z-10` then paints above its own background and below all in-flow content.

This is orthogonal to s3's fork: ornaments must sit behind content whichever vocabulary wins. It
touches page components only - not `brand-local/`, not `index.css`. **It is this stream's next act.**

## 6 - CORRECTIONS 19-23 (twelve stand in SOW-8 s6)

19. **An assertion contradicting the same script's own authoring.** Edit 5 asserted
    `AtomicDecoration` mentions -> 0, then wrote *"Replaces sa-site's AtomicDecoration"* into the
    new file's provenance comment. All writes had completed; the post-condition was wrong.
20. **A tightened predicate that created a worse error than it fixed.** `<Starburst[ />]` was
    introduced to kill the `StarburstRing` false positive - and silently dropped SIX multi-line
    sites, **including `workflow/Workflow.tsx:57`, the exact lab-page atom the operator had
    complained about.** A false negative is worse than the false positive it replaces, because
    nothing looks wrong. Correct construct: `<Starburst([ />]|$)`.
21. **An assertion that contradicted this seat's own table.** Edit 6 asserted `Starburst == 1`
    ("expect 1 - Job.tsx") when the table said UNTOUCHED **2**; the line printed directly above it
    read `drop-page survivors: 2`.
22. **The block-id was never where s15 says it goes.** Every block this session printed an internal
    sentinel (`S4-RECON-05-DONE`) and put the real id in prose AFTER the fence - two identifiers for
    one block, and the addressable one never reached the operator's terminal. Corrected from
    `BUILD-S4DIAG-49`: the id is the LAST echo, and there is no second sentinel.
23. **THE SCOPE MISS (s0).** Cited a superseded fence as authority for three days of element work,
    because the ruling directory was read once at boot and never again across two session
    boundaries. **The most consequential of the session**, and the one a gate could catch: a
    session-resumption check that re-enumerates `ruling/` against a recorded count would have fired
    on the first block after each boundary. Filed to `learnings/build/` as a doctrine-candidate.

**A relay observation, not a diagnosis:** two of six file deliveries failed this session
(`profrod-heading-tiers-v1`, `profrod-motif-substitution-v1`), both the largest scripts, both
arriving on retry. Two instances is a pattern worth naming, not enough to claim a cause.

## 7 - CARRY-FORWARD

- **The wordmark escalation (SOW-8 s4) is UNANSWERED** - 28 "Sovereign Agents" literals, one the
  site-wide nav wordmark, against `sovereignagents/RULING-062 s3`. Terms (6) and Privacy (1) are
  LEGAL-ENTITY references a brand sweep must not silently rewrite.
- **`PageMeta.tsx:11` sets `BASE_URL = "https://sovereignagents.co"`** - the canonical and og:url
  base for every page - and `Footer.tsx:24` the displayed domain. A functional step-2 gap.
- **The two field retints** at `QuizProgress:17` and `StackBuilder:234`, and the **ten ratified
  low-opacity washes**, still unenumerated byte-for-byte in the record.
- **Three dead classes** - `retro-orange`, `retro-teal` (15 occurrences), `heading-secondary` (5,
  all in Community.tsx) - all proven behaviourally against the emitted CSS with controls beside
  them, all INHERITED (both config files byte-identical to `sovereignagents/sa-site@7ba13a1`), so
  **sovereignagents.co is live with the same dead classes** - reported for the Master's relay to
  that lane.
- **`origin/main:ROD.md` remains unread**, and it gates all copy work.
- **The charter's headline figure is off by one at its source:** `<Starburst` matched
  `StarburstRing`, so 49/47 was always 48/46. An amendment for the Master; it changes no decision.

## 8 - THE INTEGER (Delta 9)

**This rev does not compute a session total, and that is the honest outcome.** The span from
BUILD-SOW-8's filing (2026-07-30 01:05 CEST) to now (2026-07-31 23:19 BST) contains a ~15h gap, a
~5h39m gap, **and a timezone change from CEST to BST** - so a naive clock subtraction across it is
wrong by an hour in the operator's favour. Converting to UTC is possible per-gap but the result
would be wall-clock, not work.

**What is measurable and is claimed:** the three step-4 edits and their gates ran between
2026-07-31 01:16 and 02:12 CEST (~56 min) and 21:47 to 22:12 BST (~25 min) - **about 81 minutes of
edit-and-gate work** for 40 sites across 30 files. The recon and classification either side of
those windows is not separable from relay latency and is not claimed. `SOW-8 s8`'s 187-238 range
stands unrevised for its own span.

## 9 - RESUME POINTER

**State:** `profrod-site@9088c6d` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
four commits ahead of `origin/main`. `profrodai/org@0bf9888` on `feat/build`, pushed; **the records
branch has diverged from `origin/main`, which now carries RULING-009, -010 and MOTION-ELEMENTS
SOW-2..8.** This stream did NOT rebase: its commits are published and replaying them needs a
force-push, which `RULING-006 s4` gives the Master alone. Main-only artifacts are read via
`git show origin/main:<path>` - read-only, no rewrite.

**Next act:** the s5 z-index fix - `isolate` on each affected page root plus `-z-10` on its
decoration wrapper, verified per page, page components only.

**Do not re-pay:** a tightened regex needs a false-NEGATIVE test as well as a false-positive one
(correction 20); a post-condition must not forbid a string the same script writes (19); assertions
must agree with the table they implement (21); the block-id is the LAST echo (22); **and the ruling
directory is re-enumerated after every session boundary, not once at boot (23)**.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** Two exceptions named rather than absorbed: the operator's three eye-verdicts and the
four-tier distribution were ruled in conversation and are recorded here and in SOW-8 s1 so a fresh
Claude finds them in the corpus; and a Master block (`PM-VERIFY-48`, ending in `git push origin
main`) was misrouted into this stream's terminal and **was not run** - trunk pushes are the
Master's alone (`RULING-006 s4`), and it is recorded here so the Master knows it did not execute.
