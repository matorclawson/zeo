---
sow: build
project: profrod-site
rev: m
n: 15
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: l
legacy_name: BUILD-SOW-13-the-polish-pass.md
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 984e732
last_head_work_repo: 7d4f8dd
issue_first: true
ledger:
  - claim: the-listing-hero-centres-its-heading-and-never-starves-it
    state: SHIPPED
    commit: profrod-site@25515da
    check: "none - operator render verdict, 2026-08-02 ~00:22 ('all looks better now'). MECHANISM: the pill and the heading share one `max-w-3xl mx-auto text-center` block, so the PILL WAS ALWAYS CENTRED; the heading's row was `flex items-center justify-center gap-6` with the 192px character, and justify-center centres the PAIR - putting the heading ~108px right of the container's centre. v1's `flex-1` flanks fixed the centring and STARVED the heading: 768px less 192 less 24 less a mirrored flank leaves ~360px, and 'From First Agent to Production Stack' wrapped to FOUR lines at text-7xl. v2 took the character OUT OF FLOW into the section's left margin, so the heading owns the full 768px and centres by default. Twelve routes use this component."
  - claim: the-character-stacks-below-xl-instead-of-disappearing
    state: SHIPPED
    commit: profrod-site@25515da
    check: "none - operator render verdict, same session. v2 bought the wrapping fix with `hidden xl:block` because the measured margin either side of the max-w-3xl block is ~232px at 1280 and ~292px at 1400 (container caps at 1400 per the preset's `screens: 2xl: 1400px`) but only ~104px at lg - no room for a 192px character. The operator ruled the disappearance unacceptable and named the remedy: the splash page's own composition. Both forms now ship, mutually exclusive by breakpoint - `hidden xl:flex` margin form at size xl, `xl:hidden` stacked form at size lg between the pill and the heading, mirroring HeroSection.tsx:43-46."
  - claim: the-prof-rod-favicon-set-is-installed-and-the-manifest-was-NOT-overwritten
    state: SHIPPED
    commit: profrod-site@59da966
    check: "Six images replaced from the operator's drop; `cmp -s` proved ALL SIX differ from what was there, including favicon.ico which is byte-identical in LENGTH (15086) and different in content - a size comparison would have called it unchanged. index.html's five references already matched the filenames, so no rename was needed; one pre-existing defect fixed: favicon.svg was declared `type=\"image/png\"` and is now `image/svg+xml`. THE MANIFEST WAS DELIBERATELY NOT COPIED: the drop's site.webmanifest reads `\"name\": \"MyWebSite\"`, `\"short_name\": \"MySite\"`, theme #ffffff - generator defaults. The existing one carries `\"Prof Rod\"`, background #FAF7F0, theme #2A2520 from step 2. Taking 'copy them wherever needed' literally would have replaced correct values with placeholder text."
  - claim: eleven-new-poses-end-the-repetition-across-fifteen-surfaces
    state: SHIPPED
    commit: profrod-site@49df357
    check: "Vendored from ducktyper@3dc12b94 (origin/feat/asset-additions), VERIFIED independently rather than taken from the filing: `cat-file -t` -> commit, 77 sprites at the pin, and `git grep -lE '<[a-z][a-z0-9]*:'` over those SVGs -> 0, confirming the C2PA strip (Canva exports carry namespaced <c2pa:manifest> XML that SVGR cannot parse). Registry 14 -> 25 keys, five-way assertion at 25 (svgs, poses, assets, alt-texts, plus tsc on a strict mapped type). check-vendor OK on 27 artifacts. MEASURED EFFECT: before, `teaching` 6 sites / `greeting` 6 / `confused` 6 / `celebrating` 4 each rendered ONE IDENTICAL FILE; after, no pose repeats more than twice. 33.3MB, assets-local 82MB -> 115MB."
  - claim: the-diagnosis-was-art-not-props
    state: FINDING
    commit: profrod-site@49df357
    check: "The operator reported 'too much repetition of prof rods throughout the site'. The obvious reading - lazy call sites passing no variant - is FALSE: 27 of the 50 sites pass a deliberate variant and only 6 pass none. The repetition is that 14 KEYS SHARED 12 DISTINCT SVGS. Six sites asking for `teaching` all rendered profrod-act-teaching.svg. The fix was therefore more ART, not different props - which is why it needed the DuckTyper Master's twelve new sprites rather than a repointing pass."
  - claim: the-contact-hero-reimplemented-the-listing-hero-and-needed-BOTH-forms
    state: SHIPPED
    commit: profrod-site@7d4f8dd
    check: "/contact does not use ListingPageHero - it reimplements the same shape (container mx-auto px-6 relative z-10 > max-w-3xl mx-auto text-center > pill, h1, subhead) with its own markup, which is why the hero work never reached it. Its character sat AFTER the subhead at any width. Fixed in two steps and the first was incomplete: d1ea8b2 moved him above the heading (stacked form only), and the operator correctly reported he still never moved to the side; 7d4f8dd added the margin form. A survey of the seven pages that place ProfRod outside ListingPageHero found /contact was the ONLY one needing this - StackBuilder already has the character above its h1, and Privacy/Terms/HostingProvider place him far from any heading, plausibly deliberate."
  - claim: a-ducktyper-SOW-filed-into-this-chain-collides-at-n-3
    state: FINDING
    commit: profrod-site@7d4f8dd
    check: "The DUCKTYPER/GOVERNANCE Master filed a document declaring `sow: build, project: profrod-site, n: 3, rev: c, supersedes: 2` into this stream's chain. `BUILD-SOW-3-lineage-ruled-and-page-disposition.md` already holds n: 3, and this chain runs to n: 13 with rev letters a..m - so the collision is on BOTH the integer and the rev letter. Its identity block also names `sow_worktree: .../profrodai/org` and `branch: main`, not this stream's worktree. Per `profrodai/RULING-008 s0`, a seat does NOT renumber its own landed SOWs and escalates instead; THIS SEAT HAS RENUMBERED NOTHING, its own or theirs. Disposition is the Master's."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-13 - the polish pass: hero composition, favicons, and the end of the repeating Prof Rod

> **Created:** 2026-08-02 - supersedes rev-l - **Status: SHIPPED** (seven commits, gated,
> four operator eye-verdicts). **lifecycle: SELF-CORRECTION** - s3 carries seven corrections, one
> of which nearly destroyed a hero.
> Date printed by `date` in `BUILD-CONTACT-154` BEFORE authoring (`RULING-010 s8(b)`).
> Cites `profrodai/RULING-004` incl. A1, `-005`, `-006`, `-007`, `-008`, `-009`, `-010` incl. A1;
> `sovereignagents/RULING-091 s3a` qualified per `profrodai/RULING-003 s2`. ASCII-only.

## 0 - WHAT SHIPPED

    25515da  the listing hero: heading freed to full width, character stacks below xl
    59da966  the Prof Rod favicon set + the SVG MIME fix, manifest preserved
    49df357  eleven new poses at ducktyper@3dc12b94, fifteen surfaces repointed
    d1ea8b2  /contact: character moved above the heading
    7d4f8dd  /contact: the margin form added - the half d1ea8b2 missed

Plus `2efb3cc` and `59ae50b` from step 5's content work, recorded in this rev's predecessor's
carry-forward and completed here.

## 1 - THE HERO, AND WHY THE FIRST FIX WAS WORSE THAN THE DEFECT

The operator's report was precise: *"the pill 'fresh from the lab' does not center with regards to
rod and the header below."* **This seat's first diagnosis was backwards** - it proposed centring the
PILL on the heading, when reading the markup shows both share one `text-center` block and the pill
was already correct. The heading was the thing that had moved, pushed right by half the character's
width plus the gap.

**v1's `flex-1` flanks then traded a subtle misalignment for an unreadable one.** Perfect centring,
four-line headings. The operator's requirement had been stated in advance and this seat had agreed
to it - *"it must be something that is consistent regardless of the size of the headers and the
length"* - and a fix that starves the heading is not consistent, it is merely centred.

**v2 is the honest shape:** the character leaves the flow entirely. Nothing competes for the
heading's width, so nothing can narrow it, at any title from `"Video"` to `"From First Agent to"`.

**And v2's cost was a disappearance the operator would not accept**, correctly. The remedy was
already on the site: `HeroSection`'s pill-character-heading stack, which the operator had approved
weeks of work earlier. **The lesson is not about flexbox.** It is that when a proven composition
exists on the same property, mirroring it beats inventing a second arrangement - and this seat
invented twice before mirroring once.

## 2 - THE REPETITION WAS ART, NOT PROPS (ledger claim 5)

The obvious reading of *"too much repetition of prof rods"* is that call sites were lazy. **Measured,
they were not:** 27 of 50 pass a deliberate variant. The repetition was that **fourteen keys shared
twelve files** - every one of the six `teaching` sites rendered the same SVG.

That reframing is what made the fix tractable: it needed **more art**, which is the DuckTyper
Master's lane, not a repointing pass, which is this seat's. The twelve new sprites arrived, eleven
were vendored, and no pose now repeats more than twice.

**The mug's name differs from upstream, deliberately and visibly.** Upstream the file is
`profrod-act-coffee-mug-purple.svg`; the operator confirmed "purple" a typo, and the rename is the
DuckTyper Master's act because `RULING-009 s4` puts that monorepo outside this stream's authority
absolutely. Rather than block, the operator ruled: vendor now under the corrected LOCAL name with
the manifest naming the upstream file it came from. `vendor.manifest` already carries source_path
and local_path as separate columns and `check-vendor` compares BLOB SHAS, so a differing name cannot
defeat drift detection. **The mismatch is recorded, not hidden.**

**Not vendored: `profrod-act-pointing-at-50s-atom-chalkboard.svg`.** An atom drawn on a chalkboard is
arguably the classroom's own idiom - `visual-identity s1` names the *Our Friend the Atom* filmstrip
as the reference feeling - but `RULING-004 s5` fences atomic orbitals to cross-brand pointer blocks,
and this seat cannot settle that from a filename. **Open for the operator.**

## 3 - CORRECTIONS 37-43 (thirty-six stand in SOW-8, -9, -11 and -12)

37. **Surveyed which VALUES a field held, not which COLLECTION used which.** Block 108 found
    `image:` holding both emoji and URLs and this seat read that as "either works" - so the article
    placeholders got emoji. Articles render `image` into `<img src>`; COURSES render it as display
    TEXT. The browser requested `/[emoji]` and rendered nothing. One field name, two constructs.
38. **Escape sequences written as literal text.** `\u270f\ufe0f` inside a shell heredoc never
    reached Python's parser as an escape, so four content files carried the SOURCE of an emoji
    rather than an emoji. Fixed with `codecs.decode(..., 'unicode_escape')` INSIDE Python, so
    nothing depends on how the relay handles multibyte characters in transit.
39. **Called the course `image` correct when it had the same bug.** Its failure mode is ugly rather
    than broken - display text prints `\U0001f9ee` instead of 404-ing - so this seat's eye passed
    over it while fixing the three that broke visibly.
40. **A wrong first diagnosis of the hero, stated confidently** - "two centring axes", pill to be
    moved - when the markup shows one axis and the heading as the element that moved (s1).
41. **A precondition asserted without reading the tree.** Edit 10b required `<ProfRod` count 1; it
    was already 2. The guard held and nothing was written, but the assertion was written from
    memory of a state rather than a measurement of one.
42. **A LAZY MULTILINE REGEX THAT MATCHED 38 LINES WHERE 8 WERE MEANT.** Extracting /contact's
    character block, `(?:[^\n]*\n)*?` ran back through the pill and the heading. **Had the second
    anchor been unique, this seat would have deleted the entire hero and reinserted only the
    character.** The abort was luck, not design. **The rule earned: a block edit asserts its
    EXTENT - line count, what it must contain, and what it must NOT - before any write.** The
    replacement did exactly that and printed the block for the operator to see first.
43. **Mirrored half a pattern and called it fixed.** /contact got the stacked form at d1ea8b2 and
    this seat reported the composition matched the listing hero. It did not: the pattern has TWO
    forms and only one had been copied. The operator caught it in one look. **Mirroring a pattern
    means mirroring all of it, not the half visible in the screenshot in front of you.**

**The through-line, unchanged across forty-three:** a proxy standing in for the property actually
wanted, unstated. 37 measured values for constructs; 41 measured memory for state; 42 measured
existence for extent; 43 measured one form for a two-form pattern.

## 4 - THE `n: 3` COLLISION (ledger claim 7)

The DuckTyper Master's asset filing declares `sow: build, project: profrod-site, n: 3, rev: c` into
this chain. **Both the integer and the rev letter are taken** - `BUILD-SOW-3` since 2026-07-27, and
this chain now runs a..m. Its identity block also names the primary checkout and `branch: main`
rather than this stream's worktree, which may be the whole explanation.

**This seat has renumbered nothing.** `RULING-008 s0` is explicit that both motion-elements seats
were RIGHT to refuse renumbering their own landed SOWs and to escalate instead; the same restraint
applies to another seat's filing. **The Master's disposition.** The document's CONTENT is excellent
and is cited throughout this rev - it is the identity that collides, not the work.

## 5 - CARRY-FORWARD

- **The atom-chalkboard sprite** (s2), open on the `RULING-004 s5` fence.
- **The favicon at 16px.** The installed `favicon.svg` is 1000x1000 with full illustration detail
  and 2.0MB. The files are correct - metadata, blob shas and `dist/` all verified - and the operator
  reported the tab still showing the old icon, which is almost certainly browser cache, since
  favicons survive normal reloads. **But whether a detailed character reads at 16px is a genuine
  question**, and if it reads as a smudge the answer is a simplified mark, which is a design act.
- **115MB of assets** against sa-site's 46MB baseline. Recorded rather than optimised: SVGO on 25
  sprites is its own verification burden and these are UI ornaments at 128-192px.
- **/courses' copy.** The operator: *"the headline is so bad and generic, /courses is our most
  important page and we have something so basic."* It is sa-site's copy end to end - badge *"The
  Practitioner's Path"*, title, accent, and a subhead selling *"sovereign agent architectures"* to
  practitioners. **It should lead the copy stream's queue**, ahead of the wordmark.
- **The copy stream's queue otherwise unchanged:** the wordmark and 28 "Sovereign Agents" literals
  (7 of them LEGAL-ENTITY references in Terms/Privacy), the 2,400+ counts, the Rasa credential line,
  `PageMeta`'s BASE_URL, the footer's information architecture, and the workshops prices with the
  operator's LSE/LBS replacement direction.
- **Step 6** - `Job.tsx` and `HostingProvider.tsx` drop per `RULING-005 s1`, taking the `jobs`
  collection and its 5 remaining dummy documents. The ruling requires verifying HostingProvider's
  collection dependency BEFORE deleting.
- **Mator's lip-sync frames** (9.4MB), the motion-elements merge, and the typeface search brief.

## 6 - THE INTEGER

**No total is claimed.** The measured edit-and-gate windows run 2026-08-02 00:15-01:13 and
17:22-18:21 BST - roughly **two hours of edits and gates** across the polish pass. The recon and the
operator's four verdict rounds either side are not separable from relay latency and are not claimed.
Earlier spans stand as filed.

## 7 - RESUME POINTER

**State:** `profrod-site@7d4f8dd` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
sixteen commits ahead of `origin/main`. `profrodai/org@984e732`, pushed. `make verify` green;
`scripts/check-vendor.sh` green on 27 artifacts.

**Next act:** step 6's page disposition, which is the last item in `BUILD-SOW-3 s5`'s build order
before Gate 1.

**Do not re-pay:** a field's construct is per-COLLECTION, not per-corpus (37); escape sequences
decode INSIDE python, never in a heredoc (38); a bug whose failure mode is ugly rather than broken
still needs fixing (39); read the tree before asserting a precondition (41); **assert a block's
EXTENT before editing it** (42); and **mirror all of a pattern, not the half you can see** (43).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's four eye-verdicts, the mug-rename ruling, and the /courses copy verdict
were given in conversation and are recorded HERE so a fresh Claude finds them in the corpus. The
ducktyper monorepo was read ONLY, at a pinned SHA, per `RULING-009 s4`. The `n: 3` collision is
escalated at s4 and NOT resolved by this stream.
