---
sow: build
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-07-27
updated: 2026-07-27
supersedes: b
status: HELD
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 30bcf2c
last_head_work_repo: f18ef08
issue_first: true
ledger:
  - claim: lineage-fork-closed-B-governs-A-is-legacy
    state: FINDING
    commit: 30bcf2c
    check: "none - operator decision, 2026-07-27. Two lineages both claiming v0.5 were put to the operator with a lean. RULED: the LANDED profrodai corpus governs (flywheel directive 560afaf, PROFROD-BRAND-GUIDE-v0.5-DELTA, PROFROD-VISUAL-IDENTITY-v1, all 2026-07-23). The full Prof Rod Guide v0.5 + Site Specification v1.1 are LEGACY for site shape, palette, typography and sequencing. Operator's ground: the B site map is right, the colours are differentiated, the type is right, LSE is in it."
  - claim: lse-2026-is-a-caio-track-page
    state: FINDING
    commit: 30bcf2c
    check: "none - operator decision, 2026-07-27, answering rev-a's unstated sequencing gap. LSE content is CAIO. The golden page is /teaching/caio/lse-2026, shipping INSIDE its track per Delta 2's LSE-first law, carrying Delta 6's triple duty: the artefact, the MOLD the other two tracks inherit, and its minutes-per-track-page integer."
  - claim: prof-rod-authors-its-own-universe-elements
    state: FINDING
    commit: 30bcf2c
    check: "none - operator decision, 2026-07-27. profrod-site does not reuse Sovereign Agents' brand elements; it develops its own in-brand universe props. Visual similarity is unavoidable and accepted - both brands live in the atomic-optimistic mid-century-modern universe - but the two sites must read as DISTINCT while legibly same-universe. Reference register: 1950s-60s educational material (the 'Our Friend the Atom' filmstrip idiom, per visual-identity spec s1). Acceptance is PERCEPTUAL: the operator's eyes, side by side with sovereignagents.co."
  - claim: page-disposition-ruled-only-job-and-hostingprovider-drop
    state: FINDING
    commit: 30bcf2c
    check: "none - operator decision, 2026-07-27, OVERRIDING this seat's proposed deletion list. KEEP: Quiz (part of the courses/content line), Workshops (as a services/speaking surface, NO PRICES - the property must state what Rod offers so an LSE-shaped inviter can decide), StackTool + StackBuilder + StackCategories (tools presented and located in the ZEO world - the property needs a place to reference them). DROP: Job.tsx (job board), HostingProvider.tsx. Everything else stands pending design."
  - claim: vercel-linkage-copies-silently-and-must-be-excluded
    state: FINDING
    commit: 30bcf2c
    check: "/bin/cat /Users/riverar/repos/profrodai/sovereignagents/sa-site/.vercel/project.json -> {\"projectId\":\"prj_VFHiY7dv4nKGptwlEhS9JcAMAwTt\",\"orgId\":\"team_u1WRwh4S30ghhmOwY6aTVI1L\",\"projectName\":\"sa-site\"}. It is gitignored (.gitignore:9) but rsync -a does NOT read .gitignore, so rev-a s2 step-1 exclude list (.git, node_modules, dist, .content-collections) copies it. A copied linkage makes `make deploy-prod` from profrod-site deploy over sovereignagents.co's LIVE project. --exclude .vercel is MANDATORY."
  - claim: motif-surface-is-49-jsx-sites-across-30-files
    state: FINDING
    commit: 30bcf2c
    check: "cd sa-site && grep -rnE '<(Starburst|Boomerang|AtomicOrbital|AtomicDecoration)' src | wc -l -> 49; grep -rlE 'Starburst|Boomerang|AtomicOrbital|AtomicDecoration' src | sort -u | wc -l -> 30. Per shape: Starburst 33, Boomerang 8, AtomicOrbital 7, AtomicDecoration 1. Import lines: 27."
  - claim: prof-rod-guide-v0.4.md-on-disk-contains-v0.5-not-v0.4
    state: FINDING
    commit: 30bcf2c
    check: "cd /Users/riverar/repos/profrodai/sovereignagents/brand && grep -c 'Version 0.4' prof-rod-guide-v0.4.md -> 0; grep -n 'stale-based July guide is WITHDRAWN' prof-rod-guide-v0.4.md -> line 28 (that sentence is v0.5 s0 change #10). The filename says v0.4; the bytes are v0.5. The JUNE v0.4 is NOT on disk under that path and `git log --follow` on it returns ONE commit (91ad00f)."
  - claim: copy-source-is-a-working-tree-not-clean-7ba13a1
    state: FINDING
    commit: 30bcf2c
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/sa-site status --short -> ' M package-lock.json'; git diff --stat package-lock.json -> 1 file changed, 2 insertions(+), 2 deletions(-). HEAD is 7ba13a1 but the tree is not clean, so a provenance claim of 'copied from sa-site@7ba13a1' would be FALSE. verify-full's clean install resolves it functionally; the ledger still records what was actually copied."
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 004, ruling: 005, ruling: 006"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# PROFROD-SITE BUILD SOW-3 — the operator's rulings: lineage closed, LSE seated in CAIO, own-universe elements, page disposition (DECISION-RECORD)

> **Created:** 2026-07-27 · supersedes rev-b · **Status: HELD** — a chosen wait on sequencing
> (the executing stream is not yet spawned), NOT blocked: nothing external obstructs, and every
> question rev-a and rev-b left open is now answered. rev-a's charter and rev-b's two decisions
> stand except where s3 below overrides. Cross-org citations qualified per `profrodai/RULING-003 §2`.
> ASCII-only.

## 0 — WHY THIS REV EXISTS

Four operator decisions were taken across a relay session and existed only in chat. A decision in
chat is not a decision (CLAUDE.md §CHANNEL-DISCIPLINE); a resuming Claude reads the chain, not the
transcript. This rev makes them durable. It adds no new work beyond s3's disposition; it removes
the last blocking questions and corrects two claims this seat got wrong.

**On the status field, stated rather than hidden:** Rev 16's terminal-state rule requires a chain
tail to carry a RESTING status. `FINDING` fits every ledger entry here but the schema scopes it to
`lifecycle: RECON`. `HELD` is the conformant resting choice and is honest: the chain waits on the
stream spawn, by choice. rev-b's `status: DESIGN` tail predates nobody's attention to this rule and
is left as filed (append-don't-revert).

## 1 — THE LINEAGE FORK, CLOSED (ledger claim 1)

Two document sets both present as current Prof Rod authority:

- **A (LEGACY):** Prof Rod Guide v0.5 (full) + profrod.ai Site Specification v1.1. Site map
  `/comics /why-agents-fail /explainers /ledger /characters /about`; palette Warm Cream + **Atomic
  Orange** CTAs + Retro Teal; type Space Grotesk + Source Serif 4; "blends both worlds"; no LSE.
- **B (GOVERNS):** the landed profrodai corpus — `ruling/SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md`
  (560afaf), `brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`, `brand/PROFROD-VISUAL-IDENTITY-v1.md`.
  Adds `/episodes/<slug>` and `/teaching/<track>`; palette **Sweater Red** primary + **Chalkboard
  Green** structural with Atomic Orange and Retro Teal DEMOTED to cross-brand blocks only; adds
  **Fraunces** exclusive to teaching surfaces; LSE-first.

**RULED (operator, 2026-07-27): B governs. A is legacy and is not consulted for site shape,
palette, typography or sequencing.** Corroborating byte-ground, recorded so the ruling is
checkable rather than merely obeyed: visual-identity v1 states it supersedes v0.4 §12's
"blends both worlds" note with a dated valid-to of 2026-07-23, and Site Spec v1.1 §6 still recites
that retired clause as current — a document reciting a clause a later dated act retired is the
earlier document. B is also committed to disk; A's two files are not, under their own names.

**Consequence:** the palette is no longer fenced. Token authoring proceeds against
`brand/PROFROD-VISUAL-IDENTITY-v1.md` §2/§3 immediately.

## 2 — LSE (ledger claim 2)

`/teaching/caio/lse-2026`. It ships inside its track, it is the template's proving run, and it is
the teaching library's golden page. Delta 6: not DONE without its minutes integer.

## 3 — PAGE DISPOSITION (ledger claim 4) — this seat was WRONG and is corrected here

**The error, named.** This seat proposed deleting seven sa-site pages (`Job`, `StackTool`,
`StackBuilder`, `StackCategories`, `Quiz`, `Workshops`, `HostingProvider`) on the ground that each
is a genre profrod.ai is forbidden to host. That forbidden list — "not a tool directory", "not a
generic course marketplace" — comes from v0.4 §12 and Site Spec v1.1 §4: **lineage A, which the
same analysis argued was legacy.** The deletion list was derived from an authority it was
simultaneously demoting. B bans none of these genres; the flywheel directive's §7 fences are about
material OWNERSHIP (zero Rasa/Maestro content) and the gated flag, not about page genres.

**RULED (operator, 2026-07-27):**

| Page | Disposition | Ground |
|---|---|---|
| `Quiz.tsx` | **KEEP** | part of the courses/content line |
| `Workshops.tsx` | **KEEP, no prices** | the property must state what services Rod offers so an LSE-shaped inviter can decide |
| `StackTool.tsx` | **KEEP** | tools are presented and located in the ZEO world |
| `StackBuilder.tsx` | **KEEP** | as above |
| stack categories/config | **KEEP** | as above |
| `Job.tsx` | **DROP** | job board; no content and no fit |
| `HostingProvider.tsx` | **DROP** | no fit at present |

**Scope effect, measured against the prior plan:** two pages drop, not seven. The `jobs` collection
drops; the other collections stand. `content-collections.ts` defines **10** collections (lines
72-186, counted by construct: `grep -cE '^const [a-zA-Z]+ = defineCollection'`), so the target is
**9**. Whether `HostingProvider` owns a collection or reads `stackTools` is UNREAD — the executing
stream verifies before deleting anything.

**One flag, recorded not resolved.** A services/speaking page is an information surface, and "no
prices" is the correct instinct for keeping it one. Both guide lineages also record, as a
still-open item, that the explicit conversation with Rod's Rasa manager about the cross-promotion
arrangement has never happened. A page enumerating what Rod offers raises that item's priority
rather than creating a new problem. Operator's call entirely; noted here so it is not lost.

## 4 — OWN-UNIVERSE ELEMENTS (ledger claim 3)

The reskin is **motif replacement**, not a colour swap. 49 JSX usage sites across 30 files.

**What makes the two sites kin is construction, and construction is shared and untouched:** the
identical foundation palette (Warm Cream `#F6EFE1`, Soft Charcoal `#2E2A26`, Chalk White `#FFFDF7`,
Golden Brass `#C9963B`), flat 2D vector sticker-cutouts with white outlines, Space Grotesk at the
masthead, Source Serif 4 in the body. **What makes them distinct is props and register:** Sweater
Red `#C8402F`, Chalkboard Green `#2F4A43`, Fraunces on teaching surfaces, and a different object
set. The furniture changes; the architecture does not.

**Substitution by ROLE, not shape-for-shape** (leans; the operator's eyes are the verdict):

| SA shape, in its layout role | Prof Rod replacement | Spec |
|---|---|---|
| ornament behind headings (Starburst, 33x) | chalk underline / squiggle | §4.1 |
| section divider | filmstrip strip or ruled ledger line | §4.3, §4.7 |
| badge / marker (Boomerang, 8x) | index-card tab or pennant | §4.4, §4.8 |
| background field | faint graph paper | §4.5 |
| hero ornament (AtomicDecoration, 1x — HeroSection) | chalkboard field with chalk diagram | §4.1 |
| `AtomicOrbital` (7x) | **REMOVED, not replaced** | §4 — SA's badge; permitted only in cross-brand pointer blocks |

**Gold stars are deliberately absent from that table.** Spec §4.6: earned marks only. A gold star
used as decoration spends the meaning.

**Scope, honestly bounded:** roughly 4 new primitives + 1 composition, authored at
`src/brand-local/primitives/ProfRodShapes.tsx`. The spec's other motifs (index cards, filmstrip,
graph paper, report card, pennants, halftone) arrive with the NEW surfaces — teaching tracks, essay
pages, About — not with the reskin of inherited ones. Nobody budgets for nine.

**Two fences.** (a) This is SITE work: a local primitives module importing no engine. It is not
element creation, does not need the ratchet, and is not the `motion-elements` stream's job — that
stream produces a GAP MAP and nothing else (`ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md`
§5). Engine-tinkering-as-content-avoidance is the named failure mode. (b) The reference is the
ERA's public visual idiom — educational filmstrips, school science posters, composition notebooks.
Period idiom, never traced assets or characters. Same discipline as the harness-engineering fence:
credit the lineage, never claim or lift it.

## 5 — BUILD ORDER (supersedes rev-a §2 where they differ)

**GATE 1 — THE MOLD.**
1. Copy the base: `rsync -a --exclude .git --exclude node_modules --exclude dist
   --exclude .content-collections **--exclude .vercel**` (claim 5 — non-negotiable). Then assert
   `git -C <profrod-site> remote -v` still reads `profrodai/profrod-site`.
2. Identity: `Makefile` `SITE_NAME`/`SITE_DOMAIN` (lines 34/35), `package.json` name, `index.html`,
   `public/` favicons + og-image + webmanifest + robots + sitemap.
3. Brand tokens from visual-identity v1 §2/§3 into `src/brand-local/tokens.ts` +
   `tailwind-preset.ts`; copy strings in `globals.ts`. Directly as site tokens — no engine
   descriptor is a prerequisite (`sovereignagents/RULING-090`).
4. **Motif replacement** (s4). The largest single item; do not price it as step 3's tail.
5. Character swap: ProfRod is the star. `PROFROD_POSES` is currently `["default"]` and the registry
   is a MAPPED TYPE `{[K in ProfRodVariant]: string}` — poses, assets and alt-texts must agree
   exactly or `tsc` fails. Copy only variants whose SVG exists. sa-site is 46MB; stay in range.
6. Page disposition (s3): drop two pages + the `jobs` collection; strip SA's 112 documents
   (rev-b §1); seed the operator's own material plus visibly-provisional placeholder.
7. `/episodes/<slug>` essay layer and `/teaching/<track>` tracks as new routes + collections on the
   same static base (Delta 1, Delta 2).
8. **`/teaching/caio/lse-2026`** — the golden page.
9. `make verify-full` -> **operator eye-verdict, side by side with sovereignagents.co** ->
   `make deploy-prod`. Ships with its minutes integer.

**GATE 2 — BREADTH.** Remaining tracks, back-catalog re-filing, essay fill, newsletter surface.
Everything inherits Gate 1's mold.

## 6 — TRAPS (rev-a §3 stands in full; two added)

- **`.vercel`** — claim 5. rsync ignores `.gitignore`.
- **Provenance** — claim 8. The copy source is a working tree with an uncommitted lockfile delta,
  not clean `7ba13a1`. State what was copied.
- rev-a's list unchanged: stale files under the same name (give each revision a NEW name and verify
  with `grep -c`), `npx content-collections` broken (`make content-gen` before `typecheck`),
  macOS `du --exclude` silently ignored (`make size`), long heredoc pastes mangle, the mapped-type
  registry, zero-warning lint.

## 7 — THIS SEAT'S OWN CORRECTIONS (recorded because an uncorrected instrument lies twice)

1. **The motif count.** Reported "102, so the boot doc's 26 was wrong by 4x". 102 was raw grep hits
   (imports + definitions + comments + JSX). Truth: 27 imports, 49 JSX sites, 30 files. The boot
   doc's 26 measured imports and was essentially right. `BOOT-PROFROD-MASTER.md` §8.3 is
   substantially correct and needs only a precision note, not a correction.
2. **The collection count.** Reported 11 against rev-b's 10. `grep -c defineCollection` counted the
   import on line 17. rev-b was right: **10**.
3. **The deletion list.** s3 above.
4. **The v0.4 hunt.** `find -iname "*BRAND-GUIDE*"` missed `prof-rod-guide-v0.4.md` (no "brand" in
   the name) and `BRAND_GUIDE.md` (underscore). Concluded "not in this corpus" about a file one
   directory away.

**The single lesson under all four:** bind a count or a hunt to the CONSTRUCT you mean, never to a
substring that also matches imports, definitions, comments and near-misses. Filed to
`learnings/build/` separately.

## 8 — CARRY-FORWARD (open, none blocking Gate 1)

- **The June v0.4 is unlocated** (claim 7). Under B this is much reduced: register authority is
  ROD.md (`sovereignagents/brand/ROD.md`, located) per flywheel §7, and visual authority is
  visual-identity v1. v0.4 is a RECORD gap, not a build blocker. `profrod-site-spec-v1.0.md` may be
  similarly misnamed — unverified.
- **Legacy A's two files should land somewhere addressable or be marked**, so a future Claude does
  not boot on them. Sparring's and the operator's call.
- **Duplicate brand docs:** `ruling/PROFROD-VISUAL-IDENTITY-v1.md` and
  `ruling/PROFROD-BRAND-GUIDE-v0.5-DELTA.md` are untracked byte-identical copies of the committed
  `brand/` originals (`diff` empty; `brand/` at 929177a). No authority at risk. Lean: delete the
  untracked `ruling/` copies; `brand/` is the home. Operator's call, not deleted unilaterally.
- **`sovereignagents/brand` is `main ⇣2 !4`** — the source of truth for every brand document has
  four modified files and is two commits behind, on one laptop. Worth a commit before anything is
  copied out of it.
- **The brand split** (`brand-split`, RECON, seated separately): three buckets — Prof Rod-exclusive,
  SA-exclusive, and SHARED. `ROD.md` is the hard case: Rod-the-human's canon, governing all three
  brands, belonging to none. First deliverable is a classification TABLE with per-file evidence, not
  a move. **It is not a launch blocker and never preempts the build** — a document-reorganisation
  program is the positioning loop wearing a filing costume.
- **`motion-elements`** (RECON, seated separately): gap map only, read-only in ducktyper's lane.
- **Open forks, unresolved, file with leans before they resolve themselves in code:** Projector Blue
  keep-or-drop; the annotation typeface; how far the chalkboard motif extends into HUD-card
  templates; the lab page's home (canon stands: pointed-to, not hosted).
- **Address debt, this seat's own next act:** the `TOPOLOGY.md` row for `profrod-site` and the
  `RULING-003 §1` address amendment (append-only; only `status`/`updated` mutate in place).

## 9 — RESUME POINTER

A fresh Claude: read this file, then rev-a (the build mechanics, still authoritative), then rev-b
(content + deploy decisions), then `HANDOVER-SOW-1` §1 (the ghost charter — do not cite the spawn
charter's §0/§2/§3/§4/§5; those bytes do not exist). Design authority is B: visual-identity v1,
the v0.5 DELTA, the flywheel directive, ROD.md. Then Gate 1 step 1.

The ghost charter does not halt this build. An open question fences one direction: the spawn
charter's mandate may not be cited as authority. `sovereignagents/RULING-090`, `RULING-062 §3`,
`RULING-053 §2`, the brand ground and this chain are all landed and sufficient.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes, as of this file.** Prior
to it, four operator rulings (lineage, LSE, own-universe elements, page disposition) existed only in
chat across four turns — an adherence failure by this seat, recorded here rather than restated as a
resolution. `sow-lint` was not runnable in the authoring environment; the self-lint gate (CLAUDE.md
§5, binding) runs in the drop block BEFORE the commit, and this SOW is not filed if it fails.
