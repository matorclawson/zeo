---
sow: build
project: profrod-site
rev: e
n: 5
schema_rev: 16
created: 2026-07-27
updated: 2026-07-27
supersedes: d
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 3f3433e
last_head_work_repo: d690857
issue_first: true
ledger:
  - claim: step-2-identity-text-half-shipped
    state: SHIPPED
    commit: d690857
    check: "cd <work_worktree> && make verify -> MAKE-RC=0 at d690857. Residue verdict, bound to the construct: `grep -c 'sovereignagents\\.co'` across Makefile, package.json, index.html, public/robots.txt, public/sitemap.xml, public/site.webmanifest -> 0 in all six. 22 profrod.ai occurrences reconcile exactly as 15 sitemap URLs + 5 index.html + 1 robots + 1 Makefile. Line counts IDENTICAL before and after in all six files (377/123/47/16/18/21), so the change is pure in-place substitution - 30 insertions, 30 deletions, zero net lines, the truncation guard confirming rather than merely not firing."
  - claim: rod-md-as-read-this-session-is-superseded-in-its-home-repo
    state: FINDING
    commit: sovereignagents-brand@1b6cfdd
    check: "`git -C /Users/riverar/repos/profrodai/sovereignagents/brand log --oneline HEAD..origin/main -- ROD.md` -> `1b6cfdd adding new rod version`. The 791-line ROD.md read this session was at worktree HEAD 2fbe9c3, which is TWO commits behind origin/main, and 1b6cfdd touches that exact path. ROD.md was clean in the worktree (NOT among the four modified files), so the read was of a coherent file - just not the current one. Every register derivation below is therefore PROVISIONAL until origin/main:ROD.md is read, which needs no pull and no write: the ref is already fetched and `git show` is read-only."
  - claim: globals-ts-carries-the-other-brands-audience-numbers
    state: FINDING
    commit: d690857
    check: "src/brand-local/globals.ts (45 lines, read to EOF) exports brandGlobals with communityCount 2,400+, operatorCount 300+, workflowCount 80+, newsletterSubscribers 1,200+, plus localBreakevenTimeframe, cloudBreakevenDailyCalls, currentYear, hardwareSpec. Its own docstring names the Sovereign Agents Brand and Positioning Guide v3.1 s20 as their source. The four counts are the OTHER property's community measurements. index.html at d690857 still carries the 2,400+ claim in THREE meta strings (description, og:description, twitter:description). Migrating any of them would be the `sovereignagents/RULING-062 s3` conflation this repo exists to prevent."
  - claim: the-favicon-is-not-a-copied-character-svg-lean-falsified
    state: FINDING
    commit: d690857
    check: "Probe bound to EXACT byte size rather than an approximation: public/favicon.svg is 1314619 B (shasum 0164d3cbab85156b2253657c104615ad6f84ffe9); `/usr/bin/find src/assets-local -name '*.svg' -type f -exec stat -f '%z %N' {} + | grep '^1314619 '` returns NO match, and the grep's exit 1 correctly killed the rest of the block. The build log's default-BBlts4DK.svg at 1,314.17 kB is about 1314170 B - roughly 449 B different, near and NOT the same file. The prior lean that the favicon collapses into step 5's character swap is FALSIFIED. favicon.svg and og-image.png both remain operator-side design items."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 007"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-5 - the copy register, escalated with leans (ESCALATION)

> **Created:** 2026-07-27 - supersedes rev-d - **Status: RULING-REQUESTED**, raised at the
> operator's direction. rev-c's four rulings and its s5 build order stand unchanged; this rev
> settles nothing and proposes four forks. Cross-org citations qualified per
> `profrodai/RULING-003 s2`. ASCII-only.

## 0 - WHY THIS REV EXISTS

Step 2's identity work splits cleanly in two. The MECHANICAL half - domains, package name,
manifest name, author, handle - is landed and gated at `d690857`. The PROSE half is five strings in
`index.html` plus eight values in `globals.ts`, and writing them requires deciding whose voice
speaks the property's chrome. That is a positioning question, not an engineering one.

The operator raised the distinction this stream was about to blur: **`ROD.md` is the profile of Rod
Rivera the HUMAN. Prof Rod is the cartoon.** The split is canon inside the document itself - its s12
bans using Prof Rod in press materials AND using Rod Rivera in character comics. This stream had
`<meta name="author" content="Rod Rivera">` right for the wrong reason, and was one block from
writing homepage copy in the human's Professor Voice without ever asking whose voice the site chrome
speaks in.

**The request is addressed to the PROFROD Master for the ruling and to the profrodai Sparring for
the register review** (`SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md s8`; the Sparring boot doc
s4 points at that directive). Whether property copy register is ORG-scope (it binds every content
surface, not just this site) or PROJECT-scope (profrod-site only) is the Master's call and decides
whether a Sparring cosign is owed. This stream does not decide its own escalation's scope.

## 1 - THE OPERATOR'S LINE, RECORDED VERBATIM (the starting point, not this stream's invention)

    The classroom for the AI age
    Free lessons on the AI jobs of the future for executives, engineers, and everyone in between.

Recorded here because a line given in chat is not a line in the record. It reads clean against every
fence this stream can check mechanically: no hype vocabulary, no exclamation, no manufactured
urgency, and "free lessons" is honest and matches Delta 2's ungated rule exactly. What this stream
cannot settle is the three positioning tensions in s2.

## 2 - THE FOUR FORKS (each: the fork, its ground, this stream's lean, what it unblocks)

### FORK 1 - Whose voice speaks the site chrome?

**The fork.** A page title, a meta description and an og:image alt are read by search engines, by
social cards, and by an LSE-shaped reviewer. Are they spoken by Rod Rivera the human, by Prof Rod
the cartoon, or does the answer vary by surface?

**Ground.** `PROFROD-VISUAL-IDENTITY-v1.md s5`: the cartoon "never fronts the About page, never
holds the research position, never appears in press." `ROD.md s12`: do not "break character (use
Prof Rod in press materials, or use Rod Rivera in character comics)." A meta description sits closer
to press than to a comic panel. But `s6`'s page-register map already says show pages are
character-led and playful while teaching pages are the professor's sincere register - so a single
site-wide answer may be the wrong shape.

**LEAN.** The site's CHROME - `<title>`, meta descriptions, og/twitter strings, the homepage hero -
speaks as the PROPERTY in Rod-the-human's Professor Voice. Prof Rod the cartoon is the site's
inhabitant and the illustrator of its ideas; he is never the speaker of a meta description.
PER-SURFACE variance stays available to episode pages, where a playful og:title is on-canon.
**Escape condition:** if Sparring reads the homepage as a show surface rather than a property
surface, the hero line's register changes and this lean is wrong.

**Unblocks:** all five index.html strings; every future page's meta block; the register default a
later stream inherits without re-asking.

### FORK 2 - The tagline exists in two forms

**The fork.** The operator's public line is **"The classroom for the AI age."** The visual identity
spec's title is **"The Classroom of the Atomic Age."** They are one preposition and one noun apart,
which is exactly close enough for a later stream to "correct" one into the other.

**LEAN.** They are different objects and both stand. The operator's line is the PUBLIC tagline,
shipped as written. The spec's is the INTERNAL design-direction name - it labels a visual thesis
(the room metaphor), not a customer-facing promise. Neither is a correction of the other. Record the
distinction so nobody harmonises them by accident.
**Escape condition:** if the operator wants one line doing both jobs, say which one.

**Unblocks:** `<title>`, og:title, twitter:title, the homepage hero, and the sitemap-adjacent
naming later steps inherit.

### FORK 3 - The audience line names job titles

**The fork.** "for executives, engineers, and everyone in between" names roles. The flywheel
directive `s0` explicitly retires job-title framing: the property has ONE audience "defined by
transformation, not job title," and the role tracks are DOORS into it, not separate audiences. A
stream re-raising the multi-audience concern is pointed at that section - so this stream is
deliberately not re-raising it, only checking the homepage against it.

**LEAN.** Ship the operator's line as written. It is not segmentation: it names the DOORS, which is
precisely the shape `s0` prescribes, and "everyone in between" is the clause that prevents it
reading as three audiences. Recording the reconciliation here means a later stream citing `s0`
against the homepage finds the answer instead of filing a defect.
**Escape condition:** if Sparring reads the roles-first phrasing as leading with the door rather
than the transformation, the alternative is a variant naming the transformation first - a genuine
register call, and Sparring's to make, not this stream's.

**Unblocks:** meta description, og:description, twitter:description, homepage subline.

### FORK 4 - The other property's numbers

**The fork.** `globals.ts` ships four SA community counts and `index.html` repeats 2,400+ in three
meta strings. None may migrate (`sovereignagents/RULING-062 s3`). What replaces them?

**LEAN.** Nothing. No audience or community numbers on this property at launch. Ground: the flywheel
directive `s5` cadence law - never claim before measuring, and the climb is narrated rather than
pre-claimed. The property's honest integer is operator-minutes (Delta 9), and its home is the
receipts surface, not a meta description. A launch page with no audience number is honest; a launch
page with an inherited one is the conflation.

**Mechanics NOT yet grounded, and said plainly:** the right disposition depends on what CONSUMES
`brandGlobals`, and this stream has not yet grepped that. Three routes exist - delete the fields and
their consumers, keep the interface with honest ProfRod values, or keep the interface with empty
values and let components hide - and choosing between them before the consumer count is measured
would be exactly the guess this corpus keeps paying for. The recon runs while this request is open
(reading is never fenced) and the measured count lands in the next rev.

## 3 - WHAT IS FENCED AND WHAT IS NOT (this stream is NOT halted)

An open question fences one direction; it does not stop the stream (CLAUDE.md s7; BOOT-LITTLE-CLAUDE
s5). Stated explicitly so nobody reads this escalation as a stall:

**FENCED until the ruling lands** - the five `index.html` prose strings; `globals.ts` VALUES; any
homepage or hero copy; any new page's meta block. The sitemap's ROUTE list is separately deferred to
steps 6-7, where the pages actually change, and is not part of this fence.

**NOT FENCED, proceeding now** - `tokens.ts` and `tailwind-preset.ts` against visual identity `s2`
and `s3`. `rev-c s1` states it directly: "the palette is no longer fenced. Token authoring proceeds
against `brand/PROFROD-VISUAL-IDENTITY-v1.md` s2/s3 immediately." Also proceeding: the
`origin/main:ROD.md` read (ledger claim 2), the `brandGlobals` consumer recon (FORK 4), and the step
4 motif inventory.

**One measurement this stream will make before proposing any colour edit:** `index.html` carries
`theme-color #E8621A` and `site.webmanifest` carries `#FAF7F0` and `#2A2520`. Those manifest values
are NOT the visual spec `s2` foundation values Warm Cream `#F6EFE1` and Soft Charcoal `#2E2A26`,
which the spec calls "identical across brands - the universe DNA." Either sa-site drifted or the
manifest was never wired to the token system. `tokens.ts` is the ground and is read in the same
block as `tailwind-preset.ts`, so every hex is checked against the spec together rather than one
file at a time where a drifted value looks plausible alone.

## 4 - THIS STREAM'S OWN CORRECTION (an instrument that lied, caught by reading past it)

`BUILD-READ-18` section A ended with the literal banner `A-END-empty-means-ROD.md-is-current`,
printed UNCONDITIONALLY, directly beneath a NON-empty result naming the commit that supersedes
`ROD.md`. The label asserted the opposite of the output it labelled.

This is the same defect class as a green-looking log tail above a nonzero return code: **a
pass-condition written as an unconditional echo is not a verdict.** It was caught because the output
was read rather than the banner - but a later reader skimming for banners would have taken the
wrong fact, and the whole point of a banner is to be skimmable. The correct shape is a `test` whose
failure kills the chain, or a banner that states what was printed rather than what it means. Filed
to `learnings/build/` separately.

## 5 - THE ASSET GAP (operator checkpoint, CLAUDE.md s8 type 1/3)

`public/` holds seven Sovereign Agents images: `favicon.svg` (1.3MB), `favicon.ico`,
`favicon-96x96.png`, `apple-touch-icon.png`, both `web-app-manifest` PNGs, and `og-image.png`. Ledger
claim 4 falsified this stream's hope that the favicon was a character SVG that step 5 would supply
anyway.

`og-image.png` is a COMPOSED 1200x630 social card - the first thing an LSE-shaped reviewer sees when
a track page is shared. That is design work against the visual spec's register, not a file copy, and
it is not this stream's to invent. **Raised now rather than discovered at step 9's eye-verdict**,
because that verdict cannot honestly pass while the tab icon is Mator.

## 6 - CARRY-FORWARD

- **`origin/main:ROD.md` is unread** and supersedes what this session read. Every register claim
  above is provisional on it. Next block, no pull required.
- **`sovereignagents/brand` also carries `3a01949 adding zeo`.** The ZEO term is D19-gated
  (flywheel `s7`); it appears nowhere this stream writes, and is named here only so the commit is
  not mistaken for something else later.
- **`sow-lint` reports v0.11.0**; `BOOT-LITTLE-CLAUDE s1` and `BOOT-MASTER s3` both state v0.5.0.
  Not this stream's files; recorded for whoever next touches the boot docs.
- **rev-d's open items stand:** the `.nvmrc` lean, the `doctor` threshold of 20 against `engines`
  22, the 7 inherited npm vulnerabilities left alone, the `.husky` ignore mechanism still
  `[INFERRED]`, and rev-c `s8`'s four unresolved design forks.
- **Both repos remain trunk-unpushed:** profrod-site at `d690857`, corpus at `3f3433e` plus this
  file's commit. Trunk pushes are Master's (`sovereignagents/RULING-007`).

## 7 - THE INTEGER (Delta 9)

Measured to `BUILD-GATE-12` (08:24:43 from an 08:00:44 start): **24 operator-minutes** for boot, the
full charter read, the copy, the anchor and the green baseline. Blocks 14 through 18 ran WITHOUT
timestamps, so the increment since is **UNMEASURED and is not estimated here** - CLAUDE.md s12 says
measure deltas, never estimate them. The clock is re-established at the next timestamped block.

## 8 - THE TERMINAL-STATE OBLIGATION THIS REV CREATES (CLAUDE.md s5, Rev 16)

`RULING-REQUESTED` is a WORKING status, and it is the correct machine-readable signal that a
question is open and closable only by a ruling. The Rev 16 rule binds the chain's LAST SOW at a
committed pause to a RESTING status, and names the form directly: a session pausing on an open
request files HELD-on-ruling.

**So: this file must not be the tail when the session pauses.** The closing act is BUILD-SOW-6
(rev f, n 6, supersedes e) carrying `HELD` if the request is still open, or `CLOSEOUT` citing the
ruling if it has landed. Stated here so the obligation survives a crash rather than living in one
Claude's intent.

## 9 - RESUME POINTER

Read rev-c (the four operator rulings and the s5 build order govern), then rev-d (what landed and
the green baseline at `d3ad795`), then this file. Design authority is lineage B: visual identity v1,
the v0.5 DELTA, the flywheel directive, ROD.md - **and read `origin/main:ROD.md`, not the worktree
copy.**

**State of the work:** s5 steps 1 and 2-mechanical are DONE and gated. `d3ad795` is the provenance
anchor and `git diff d3ad795..HEAD` is the whole reskin. Node 22 must be active before any block.
Copy is FENCED pending this request; colour and type are NOT, and step 3's token work is the next
act. `make verify` costs 24 seconds - run it after every step, because attributability is what the
baseline bought.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes, as of this file.** The
operator's tagline and audience line (s1) were given in chat and are recorded here verbatim in the
same session they were given - the channel rule applied at the moment it was cheapest, rather than
confessed at closeout. `sow-lint` is not runnable in the authoring environment; the self-lint gate
(CLAUDE.md s5, binding) runs in the drop block BEFORE the commit, and this SOW is not filed if it
fails.
