---
sow: build
project: profrod-site
rev: k
n: 11
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: j
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: f1bb4f2
last_head_work_repo: 24f40f2
issue_first: true
ledger:
  - claim: fourteen-prof-rod-poses-vendored-at-a-pinned-branch-sha-under-a-drift-gate
    state: SHIPPED
    commit: profrod-site@f2877fa
    check: "Vendored from ducktyper@be004a6d per `sovereignagents/org` ASSET-ADDITIONS-SOW-4 sB and `RULING-091 s3a` - a SHA is a SHA, and nothing in that ruling requires it be an ancestor of main. `git cat-file -t be004a6d` -> commit, on origin/feat/asset-additions. `scripts/check-vendor.sh` re-reads every artifact's blob at the recorded sha and exits 0 on 14/14. Five independent assertions agree at 14: SVGs on disk, vendor.manifest data rows, PROFROD_POSES members, PROFROD_ASSETS keys, PROFROD_ALT_TEXTS keys - the registry is a MAPPED TYPE so any divergence fails tsc. `default.svg` blob-identical to the pin at 886ba6e3, proving sa-site's carve came from this lineage."
  - claim: provenance-lives-in-a-manifest-because-an-in-file-header-would-break-the-gate
    state: SHIPPED
    commit: profrod-site@c003896
    check: "`RULING-009 A1(b).1` requires a provenance header on every vendored file. An SVG is XML: injecting a comment CHANGES ITS BYTES, so a drift gate comparing local to source would fire on drift the vendor act itself created. `src/assets-local/assets/profrod/vendor.manifest` carries one row per artifact - pose key, blob sha, source path, local path - leaving every SVG byte-identical to the pin. This is `RULING-010 s4`'s artifact-pinning shape applied to the same class of problem. Freeze-time neutrality (A1(d)) is recorded as vacuously satisfied: static SVGs have no import graph. Visibility gate discharged at A1(c) - profrod-site PRIVATE."
  - claim: mator-replaced-by-prof-rod-at-every-rendering-site
    state: SHIPPED
    commit: profrod-site@ab538f3
    check: "49 JSX tags swapped across 36 files; 31 imports replaced, 4 DELETED where the file already imported ProfRod (a blind replace would have produced duplicate imports and failed --max-warnings=0); 19 MatorVariant type references retyped to ProfRodVariant across 7 CONSUMER files. Post-state: `<Mator` 0, `import Mator from` 0, `<ProfRod([ />]|$)` 53, zero files with two ProfRod imports. `make verify` RC=0 under node v22.23.1 in the same block. Mator.tsx, MatorTypes.ts and MatorRegistry.ts deliberately untouched - they OWN MatorVariant."
  - claim: prof-rod-no-longer-clips-when-a-long-heading-squeezes-the-flex-row
    state: SHIPPED
    commit: profrod-site@24f40f2
    check: "none - operator render verdict, 2026-08-01 ~03:36, on /workshops, /community and /courses ('now they look good'). MECHANISM, measured: ProfRod's outer div is `relative inline-flex ... overflow-hidden` with NO width of its own while the inner motion.div carries a fixed w-48 h-48. As a flex item it defaults to shrink:1, so a long heading-display compressed the outer box below 192px and overflow-hidden CLIPPED rather than scaled. Fix: `shrink-0` on the component wrapper - not the one usage, because ProfRod renders in flex rows at 53 sites of which three had been seen. overflow-hidden deliberately retained (may be load-bearing for removeWhiteBackground, unread)."
  - claim: SOW-10-claims-1-and-2-were-TRUE-OF-MAIN-and-stated-without-naming-the-ref
    state: FINDING
    commit: profrod-site@24f40f2
    check: "SOW-10 claim 1 named the charter's asset path non-existent; claim 2 counted 17 SVGs and called the 47 act/face variants absent. Both measured a WORKING TREE whose ref this seat never stated. At ducktyper `main`: profrod/ 0 files, rod/ 17 - so both claims hold THERE, and ASSET-ADDITIONS-SOW-4's own ledger claim 1 says the same thing. At `be004a6d`: profrod/ 65, rod/ 0. The claims are QUALIFIED, not retracted; claim 3's collapse-or-commission fork is MOOT. `SOW-4 sC` attributes the charter's wrong path and '61' count upstream and assigns the amendment to the PROFROD Master, not to this stream."
  - claim: mator-is-unreachable-code-carrying-44-percent-of-the-asset-weight
    state: FINDING
    commit: profrod-site@24f40f2
    check: "`grep -rln 'characters/Mator\\|MATOR_ASSETS\\|MATOR_ALT_TEXTS' src` returns exactly TWO files - Mator.tsx and MatorRegistry.ts - both of which are his own. No page or component imports either. `du -sh`: mator 36M, profrod 42M, assets-local 82M against sa-site's 46MB whole-repo baseline. Quackster: 4 SVGs, 4.0M, 1 rendering tag. Bundle cost is ZERO (Vite tree-shakes an unimported registry); the cost is repo weight and clone time."
  - claim: the-workshops-page-renders-prices-a-ruling-forbids
    state: FINDING
    commit: profrod-site@24f40f2
    check: "Operator screenshot 2026-08-01 03:26 shows /workshops rendering 2,000 and 5,000 GBP. `RULING-005 s1` rules that page KEEP - NO PRICES, and s4: 'no checkout, no pricing, no paid-product mechanic on any profrod.ai surface during Rasa employment.' A ruled prohibition currently rendering, not a copy preference. OPERATOR DIRECTION, same session: the page shows what is available for LSE, LBS and others instead - which also resolves s3's distinction, making it an INFORMATION surface rather than a CONVERSION one."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-11 - Prof Rod inhabits the site: 14 poses vendored under a drift gate, 49 sites swapped, and SOW-10 qualified

> **Created:** 2026-08-01 - supersedes rev-j - **Status: SHIPPED** (four commits landed, gated,
> operator-verdicted). **lifecycle: SELF-CORRECTION** because this rev's second job is qualifying
> two of its predecessor's own ledger claims.
> Date printed by `date` in block `BUILD-TRIM-94` BEFORE authoring (`RULING-010 s8(b)`).
> Cites `profrodai/RULING-004` incl. A1, `-005`, `-006`, `-007`, `-009` incl. A1/A2, `-010` incl.
> A1; `sovereignagents/RULING-091 s3a` and `sovereignagents/org` ASSET-ADDITIONS-SOW-4, qualified
> per `profrodai/RULING-003 s2`. ASCII-only.

## 0 - WHAT SHIPPED

    c003896   8a      ten poses vendored at be004a6d + vendor.manifest + check-vendor.sh
    f2877fa   8a-bis  three level-indicator poses; registry to 13
    ab538f3   8b      49 tags / 36 files swapped; 19 type refs retyped; watching pose -> 14
    24f40f2   8d      shrink-0 on the ProfRod wrapper; the clip fixed

**Prof Rod now renders at 53 sites and Mator at none.** `BUILD-SOW-1 s2` step 4 called this "the
biggest code change"; it became mechanical only because the pose keys are MATOR'S OWN VARIANT NAMES,
so `variant="teaching"` and `variant={course.matorVariant}` kept working untouched and the swap
reduced to an element rename plus a type swap.

## 1 - THE UNBLOCK THAT MADE IT POSSIBLE (ledger claims 1-2, 5)

This stream reported the character swap BLOCKED at SOW-10: the charter's asset path returned *No
such file or directory* and the adjacent `rod/` held 17 sprites against the charter's stated 61.

**The operator relayed the correction: the variants live at `ducktyper@be004a6d` on
`origin/feat/asset-additions`, not on main.** `ASSET-ADDITIONS-SOW-4` sB then supplied the
mechanism - `RULING-091 s3a` pins to a SHA, and **nothing in it requires that SHA be an ancestor of
main**, so a pushed branch commit is exactly as durable a pin as a trunk commit. No merge required.

**At the pin: 65 SVGs, 47 of them `profrod-(act|face)-*`, 201.0 MB total.** The charter's size
warning was right even though its count and its ref were not.

**This stream vendored 14** - every Mator role in use plus `watching` - for **~36MB**. `SOW-4 sB`
is explicit: *"Do not copy all 65."*

## 2 - THE POSE MAPPING AS BUILT

| Mator role | sites | Prof Rod asset |
|---|---|---|
| default | 17 | `default.svg` |
| teaching | 5 | `profrod-act-teaching` |
| greeting | 5 | `profrod-waving-hello` |
| confused | 5 | `profrod-act-puzzled` |
| working | 3 | `profrod-act-ready-to-work` |
| celebrating | 3 | `profrod-act-celebrating` |
| reading | 2 | `profrod-act-reading-midcentury` |
| building | 2 | `profrod-act-building-midcentury-tools` |
| studying | 1 | `profrod-act-studying-notebook` |
| searching | 1 | `profrod-act-analyzing-data-midcentury-wo-background` |
| seedling | 3 | `profrod-act-nurturing-seedling` |
| rocket | 1 | `profrod-act-jetpack-leap` |
| trophy | 2 | `profrod-act-lifting-trophy` |
| watching | 1 | `profrod-act-watching-video-retrofuturistic` |

**Style choices, made by this seat at the operator's direction** (*"the choice is yours, not mine,
that's your role"*): `-midcentury` where it exists and costs nothing extra, per
`visual-identity s1`'s reference to *Our Friend the Atom* and the school science poster;
`-wo-background` for analyzing-data, both on-brand AND 1.45MB cheaper - **the delta between
`-midcentury` (4.70MB) and `-wo-background` (3.25MB) IS the baked background, measured**; plain
`studying-notebook` over `-midcentury`, which cost 2.77MB more for a role with ONE site.

**`jetpack-leap` over `atomic-jetpack-leap`, reversing this seat's own stated lean.** `RULING-004
s5` makes atomic orbitals SA's BADGE, permitted only in cross-brand pointer blocks, and whether
"atomic" in these filenames means atomic-age STYLING or that BADGE is not determinable from a name.
The risk is asymmetric; swapping later is one manifest line.

**`watching` vendored rather than substituted.** `ContentTypesSection:241` passes it live. Mapping
it to `reading` would have cost nothing, but the operator's standing verdict is that the site reads
THIN, and flattening a pose to save 5.48MB while 8c is about to reclaim ~35MB optimises the wrong
number.

## 3 - THE DEFECT `make verify` FOUND THAT NO GREP COULD (correction 30)

Edit 8b v1 aborted at `tsc`: `ListingPageHero(131,15): Type 'MatorVariant' is not assignable ...
Type '"watching"' is not assignable`.

**The prop is TYPED `MatorVariant`, so all 26 union members flow in regardless of what any datum
contains.** This stream's earlier coverage check compared `matorVariant: "..."` VALUES by
set-difference and proved every value had a pose key - correct, and structurally incapable of
seeing a TYPE reference. The mapped type caught what the measurement could not, which is why the
gate runs before the commit and not after.

**v2's three fixes**, all earned by that abort: `<Mator\b` in BOTH the substitution and the guard
(v1 substituted with `\b` and checked with a substring, so `<MatorRecommendsBadge` tripped a check
the edit had correctly skipped); the type surface retyped across 7 consumer files; and **every file
held in memory until all pass**, so an abort leaves the tree untouched instead of five files deep.
v1 required `git checkout -- src` to recover.

## 4 - THE CLIP, AND WHY THE SWAP EXPOSED A BUG IT DID NOT CREATE (ledger claim 4)

Operator, on /workshops, /community and /courses: *"profrod is truncated ... it happens when the
header has too much text and then it bleeds over the svg of profrod."*

The outer wrapper declares no width and clips; the inner box is fixed at `w-48 h-48`; as a flex
item the wrapper shrinks under a long `heading-display`. **Mator never showed it because at that
size he is a compact robot with margin inside his frame - a modest clip took empty pixels. Prof
Rod's poses fill the frame, so the same clip took his head.** The bug predates the swap; the swap
made it visible. Fixed at the COMPONENT, since 50 of the 53 sites had not been looked at.

## 5 - MATOR IS UNREACHABLE CODE (ledger claim 6) - 8c's SCOPE

Nothing imports `characters/Mator`, `MATOR_ASSETS` or `MATOR_ALT_TEXTS` except Mator's own two
files. He is 27 SVGs and **36MB - 44% of the asset weight** - rendering nowhere.

**LEAN for 8c, not executed:** keep `default.svg` only (~1.3MB) and shrink `MatorVariant` to
`"default"`, mirroring exactly what sa-site did to ProfRod's carve. That preserves
`visual-identity s5`'s guest capability - *"Mator and Quackster appear as guests in the classroom
... never as co-hosts"* - at 4% of the weight, and re-vendoring more is now a proven one-script
act. Quackster (4 SVGs, 4.0M, 1 tag) is the same question at a tenth the size and should be ruled
in the same pass.

**Bundle cost of doing nothing is ZERO** - Vite tree-shakes an unimported registry. The cost is
repo weight and clone time, against sa-site's 46MB baseline and a current 82MB.

## 6 - CORRECTIONS 28-34 (twenty-seven stand in SOW-8 s6 and SOW-9 s6)

28. **"On disk" is not a construct.** SOW-10's claims 1-2 measured a working tree whose REF this
    seat never named, then generalised. Qualified at ledger claim 5. The irony is exact: it was
    committed inside the rev that filed *"a measurement states the construct it binds to"* as a
    doctrine-candidate.
29. **Pasted control flow, twice** (blocks 75-76), re-justified as "read-only diagnostic" after it
    worked once. `CLAUDE.md s2` bans it outright, not conditionally. A banned construct that
    succeeds becomes permitted by habit.
30. **A guard using a different construct than its edit** - `<Mator` substring versus `<Mator\b` -
    which aborted 8b v1 mid-write. Then **repeated in the same script's post-conditions**: asserted
    `<ProfRod` 55 when the correct figure is 53, because the tag count and the assertion pattern
    excluded different things.
31. **"Prof Rod has no equivalent among the 65"** for seedling/trophy/rocket - proposed collapsing
    all three onto `celebrating`. **The assets existed and their names were in this seat's OWN
    block-73 output.** A claim outran its check against a list already printed.
32. **A wrong occlusion diagnosis** for /stack-builder, inferring a ~96px nav from `main`'s `pt-24`
    when `Navigation.tsx` measures `h-16 md:h-20`. The operator's /quiz screenshot falsified it.
33. **The wrong repo, twice**, then the wrong directory: `ducktyper-ai/` (a different collection
    entirely) before `sovereignagents/ducktyper/`, and `assets/profrod/` before discovering `rod/`
    on main. Each time by inferring a path from a name rather than listing the directory.
34. **A greedy sed ate a column.** `ls -lS | awk '{printf "%6.2f MB %s", $5/1048576, $9}' | sed
    's#.*/##'` - the pattern is greedy to the LAST slash, so it stripped the size along with the
    path prefix. 27 filenames printed, zero sizes. Only the 36MB aggregate is measured; per-file
    sizes remain UNKNOWN and the 1.33MB average is an average, not a measurement of any file.

**The through-line is unchanged and now has seven grounds from one session:** an unstated proxy
standing in for the property actually wanted. Filed to `learnings/build/` as a doctrine-candidate.

## 7 - CARRY-FORWARD

- **8c**, scoped at s5 and not executed.
- **`matorVariant` as a FIELD name** - the collections schema, 10 content files, 18 src files.
  Deliberately deferred: `BUILD-SOW-2` slates those 112 content documents for removal at STEP 5,
  after which the rename is a fraction of the surface and cannot break content-collections.
  `MatorRecommendsBadge` (1 tag, 3 identifiers) rides with it. Both are lying names whose RENDERED
  output is already correct.
- **The workshops prices** (ledger claim 7) - a ruled prohibition currently rendering, with the
  operator's replacement direction recorded: what is available for LSE, LBS and others.
- **The copy stream's queue**, per the operator's scope direction: the wordmark and 28 "Sovereign
  Agents" literals (7 of them LEGAL-ENTITY references in Terms/Privacy that a brand sweep must not
  silently rewrite), the 2,400+ counts, the Rasa credential line, `PageMeta`'s `BASE_URL`, and the
  footer's information architecture.
- **Ornament density**, the typeface search brief, and the motion-elements merge - all as filed in
  SOW-9 and SOW-10, none of them this stream's to close.

## 8 - THE INTEGER

**No total is claimed.** The measured edit-and-gate windows for 8a through 8d run 02:36 to 03:42
BST - **about 66 minutes** for a vendor act, 49 site swaps, a registry rewrite and a layout fix.
The recon either side is not separable from relay latency and is not claimed. SOW-9 s8's and
SOW-8 s8's figures stand unrevised for their own spans.

## 9 - RESUME POINTER

**State:** `profrod-site@24f40f2` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
nine commits ahead of `origin/main`. `profrodai/org@f1bb4f2`, pushed. `make verify` green;
`scripts/check-vendor.sh` green on 14 artifacts.

**Next act:** 8c per s5 - delete 26 Mator SVGs, shrink `MatorVariant` to `"default"`, rule
Quackster in the same pass, and MEASURE the resulting footprint rather than predicting it.

**Do not re-pay:** name the REF, not "on disk" (28); no control flow in a paste, ever (29); a guard
uses the SAME construct as its edit (30); read your own prior output before claiming absence (31);
measure a rendered height, never infer it from a padding class (32); list a directory rather than
inferring its name (33); a greedy `.*/` eats columns (34).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's style delegation, the four eye-verdicts, and the workshops LSE/LBS
direction were given in conversation and are recorded HERE so a fresh Claude finds them in the
corpus. The `ducktyper` monorepo was read ONLY - `git show`/`ls-tree` at a pinned SHA, never a
write - per `RULING-009 s4`, which puts it outside this stream's authority absolutely.
