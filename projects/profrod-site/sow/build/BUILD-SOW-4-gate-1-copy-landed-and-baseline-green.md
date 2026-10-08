---
sow: build
project: profrod-site
rev: d
n: 4
schema_rev: 16
created: 2026-07-27
updated: 2026-07-27
supersedes: c
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: f8b46cc
last_head_work_repo: d3ad795
issue_first: true
ledger:
  - claim: gate-1-step-1-copy-landed-with-vercel-excluded
    state: SHIPPED
    commit: d3ad795
    check: "BUILD-COPY-06, rsync -a from sa-site with six excludes, then DIRECT filesystem verdicts rather than trust that the flags were typed: `test ! -e <work_worktree>/.vercel` PASS, `test ! -e <work_worktree>/.husky` PASS, `test -f Makefile` PASS, `git -C <work_worktree> remote -v | grep -q profrodai/profrod-site` PASS. Post-copy measured: 410 files, 46303840 B. Whole-tree hidden sweep `/usr/bin/find . -path ./.git -prune -o -name '.*' -print` returns ONLY ./.gitignore and ./content/notes/.gitkeep.md - nothing from the source ignore list leaked. Two fail-closed gates ran BEFORE the write (target clean, target at f18ef08)."
  - claim: the-unmodified-copy-is-green-under-node-22
    state: SHIPPED
    commit: d3ad795
    check: "cd <work_worktree> && make verify-full -> MAKE-RC=0, 24s wall (08:24:19 to 08:24:43), captured with an explicit rc rather than inferred from the chain continuing. Phases: check-boundary 0 engine imports and 0 ../.. config escapes; eslint --max-warnings=0 SILENT; tsc -p tsconfig.app.json --noEmit clean; vitest 1/1; vite build 10 collections, 112 documents, 2962 modules, 2.50s; size 46M. Tree still 0 modified and 0 untracked afterwards. The 438-line log lived at /tmp and is ephemeral by design - the RE-RUN is the check, and it is cheap."
  - claim: the-exclude-list-was-incomplete-and-the-instrument-is-git-status-ignored
    state: FINDING
    commit: d3ad795
    check: "`git -C <sa-site> status --ignored --short | grep '^!!'` -> SEVEN entries: .content-collections/ .husky/ .vercel/ dist/ node_modules/ src/.DS_Store src/components/.DS_Store. rev-c s5 step 1 named FIVE of the seven; .husky and .DS_Store were uncovered. Delta proof after widening the list: dry run 497 entries / 429 files, real copy 476 / 410 - exactly 21 entries and 19 files removed, reconciling against a measured .husky of 17 files + 2 dirs plus the two .DS_Store files, with no unexplained remainder."
  - claim: the-node-floor-is-22-and-nothing-mechanical-enforces-it
    state: FINDING
    commit: d3ad795
    check: "package.json engines read to EOF: node >=22, npm >=10.9. The Makefile's own `doctor` target tests `NODE_MAJOR -ge 20`, so on node 20 or 21 doctor prints a green tick while the declared engines are UNMET - the instrument's threshold disagrees with the ground it reports on. No .nvmrc, .tool-versions or .node-version exists in sa-site or in the copy (`ls -a | grep -E 'nvmrc|tool-versions|node-version'` -> none). Measured 2026-07-27: the operator's shell held v18.20.5 at first probe with six versions installed under ~/.nvm; v22.23.1 was activated and the gate then ran green."
  - claim: inherited-liabilities-measured-not-fixed
    state: FINDING
    commit: d3ad795
    check: "All measured inside the same verify-full run at d3ad795. npm audit: 7 vulnerabilities (2 moderate, 5 high) across 721 packages. dist/assets/index-Csd-I9uU.js is 2220.02 kB raw / 639.51 kB gzip - BOOT-PROFROD-MASTER-v2 s13's '2.2MB main bundle' confirmed to three significant figures. src/ is 42M of which src/assets-local is 40M; largest single asset mator-mouth-closed at 4274.60 kB. content/ carries Sovereign Agents' 112 documents. Every one is inherited from a proven-green base, none blocks, and each is addressed by a later s5 step - not a defect list."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# PROFROD-SITE BUILD SOW-4 - Gate 1 step 1 landed, and the unmodified copy is green (PROGRESS)

> **Created:** 2026-07-27 - supersedes rev-c - **Status: PROGRESS** (a WORKING status; see s9,
> which states the obligation this creates at the session's committed pause). rev-c's four operator
> rulings and its s5 build order stand in full and are not re-litigated here. Cross-org citations
> qualified per `profrodai/RULING-003 s2`. ASCII-only.

## 0 - WHY THIS REV EXISTS

rev-c was HELD pending the spawn of the executing stream. That stream is spawned and has run
BUILD-BOOT-01 through BUILD-GATE-12. This rev records what landed, with checks, and banks four
things the chain did not previously carry. It takes no decision that rev-c reserved to the operator.

**On `lifecycle:`, stated rather than hidden.** The enum offers DESIGN-MEMO, HANDOVER,
SELF-CORRECTION, ESCALATION, DECISION-RECORD, CLOSEOUT-RECORD, RECON. None of them is
"progress record", which is what this document is - `status: PROGRESS` carries where the work is,
but the genre field has no matching member for the single most common kind of SOW. DECISION-RECORD
is the least-wrong choice (this rev does record the two in-scope engineering decisions in s2 and s3)
and the gap is filed as a doctrine observation in s8 rather than smoothed over. rev-c made the same
move about `status:`; the precedent is this corpus's own.

## 1 - WHAT LANDED (ledger claims 1 and 2)

`d3ad795` is the copy of `sovereignagents/sa-site` into `profrod-site`, UNMODIFIED, as the
provenance anchor. 410 files changed, 54592 insertions, 2 deletions.

**Provenance stated honestly (rev-c claim 8, re-read at copy time rather than trusted from rev-c):**
copied from `sovereignagents/sa-site@7ba13a1` PLUS an uncommitted two-line `package-lock.json`
delta present in that working tree. A claim of "copied from a clean 7ba13a1" would be false. The
copied lockfile is the one `npm install` subsequently agreed with - it rewrote nothing.

The 2 deletions are profrod-site's original README lines, overwritten by sa-site's. Recoverable at
`f18ef08:README.md` (`git cat-file -e` confirmed present in the object store before the copy ran)
and rewritten at s5 step 2 regardless.

## 2 - THE DECISION THAT SHAPES EVERY LATER RED: PROVE THE COPY BEFORE TOUCHING IT

`HANDOVER-SOW-1 s4` fenced this build on one principle - do not reskin a base still being carved,
because it makes two failure modes indistinguishable. **That principle was applied one level down.**
The unmodified copy was committed and then gated BEFORE a single identity, token or motif edit.

The payoff is attributability, and it is not a nicety: if `make verify-full` had been run first at
the end of step 6, a red could have meant the copy, the toolchain, the tokens or the motifs. It now
means the reskin, because the copy is proven green under this exact toolchain at this exact SHA.
The second payoff is that `git diff d3ad795` IS the reskin, readable by the operator and by whoever
verifies this stream.

**The gate costs 24 seconds.** That measurement changes the plan's grain: steps 2 through 6 are gated
individually rather than batched, because six cheap attributable runs beat one long unattributable
stretch.

## 3 - THE EXCLUDE-LIST LESSON (ledger claim 3)

rev-c claim 5 proved that `rsync -a` does not read `.gitignore`, and therefore copies `.vercel`.
**That mechanism is not specific to `.vercel`.** It applies to every ignored artifact in the source,
and only one had ever been enumerated.

Enumerating what git actually ignores found seven entries against the charter's five. The two
uncovered ones - `.husky/` and two `.DS_Store` files - are hygiene, not hazard: neither can deploy
over another brand's site, and `.husky` regenerates natively in the target because `package.json`
carries `"prepare": "husky"` (read to EOF; confirmed firing in the gate's install phase). They were
excluded because copying an unowned, unproven, invisible-to-git artifact across an org boundary is
the shape of the thing already paid for, not because either was an emergency. **`.vercel` was the
dangerous one and rev-c had already caught it.**

**The generalisation, which is the part worth keeping:** the charter's exclude list was built by
enumerating KNOWN hazards. The correct construction enumerates what git ignores and excludes that
set - `git status --ignored` is one command and cannot miss the entry nobody thought of. This is the
same disease as rev-c s7's four corrections, one layer over: bind the check to the CONSTRUCT you
mean, never to a remembered list. Filed to `learnings/build/` separately.

## 4 - THIS SEAT'S OWN CORRECTIONS (recorded because an uncorrected instrument lies twice)

1. **The clean-all blast radius was wrong.** This stream deferred the gate on the hypothesis that
   `make verify-full`'s opening `clean-all` might be `git clean -fdx` and would delete 410 untracked
   files. Reading the Makefile falsified it: `clean` is `rm -rf dist .content-collections` and
   `clean-all` adds `rm -rf node_modules`. Three named regenerable paths. The anchor commit was still
   correct for the s2 reason, but it must not be banked as a disaster averted - it averted nothing.
2. **A stated prediction missed.** Before the gate, four outcomes were predicted so the result would
   grade the stream rather than the reverse. Three hit (green; ~46M and 10 collections; husky
   regenerating). One missed: `npm install` was predicted to possibly rewrite `package-lock.json`,
   and it did not - the tree is 0 modified afterwards. Recorded because a prediction graded only when
   it lands is not a prediction.
3. **A finding raised as new was already filed.** The duplicate untracked brand documents under
   `ruling/` were reported by this stream as a fresh drift; rev-c s8 already carries them with the
   same lean. Independently re-verified here by content address - `shasum` gives
   a5cb229a... for both copies of PROFROD-VISUAL-IDENTITY-v1.md and b5f92503... for both copies of
   PROFROD-BRAND-GUIDE-v0.5-DELTA.md. Re-verified, not discovered. Still the operator's call.

## 5 - THE RESKIN SURFACE, NOW MEASURED (informs s5 steps 2 to 6, decides nothing)

- **Identity (step 2):** `SITE_NAME ?= sa-site` and `SITE_DOMAIN ?= sovereignagents.co` are Makefile
  lines 34 and 35, exactly as rev-c stated, verified off disk before editing. `package.json` name is
  `sa-site`. `make doctor` currently prints "Doctor - sa-site" and `make overview` reads both.
- **Size (step 5):** `src/assets-local` is 40M of `src/`'s 42M. The character swap is the size lever
  for the whole repo, not a cosmetic step.
- **Content (step 6):** the build reports 10 collections and 112 documents - rev-b's count of 10 is
  confirmed against the build's own output, and rev-c s7 item 2's correction stands.
- **Boundary:** `check-boundary` is green on the copy before any edit. `sovereignagents/RULING-053 s2`
  holds by construction, and the gate travels with the copy exactly as rev-a claim 2 predicted.

## 6 - OPEN, WITH LEANS (none resolved unilaterally)

- **`.nvmrc`.** The node floor lives only in `engines`, which `npm install` does not enforce by
  default. LEAN: add `.nvmrc` pinning 22 at s5 step 2, in the same commit as the identity edit, with
  the reason in the message. It is a NEW file the charter does not name, so it is proposed, not taken.
- **`doctor`'s threshold.** Its `-ge 20` disagrees with `engines: >=22`. LEAN: correct 20 to 22 in the
  same step-2 edit, since that file is already being touched for `SITE_NAME`/`SITE_DOMAIN`. A
  one-character change in a file already in hand; the reason belongs in the commit either way.
- **The 7 npm vulnerabilities.** LEAN: leave them. `npm audit fix --force` on a proven-green
  inherited base is the unilateral scope act CLAUDE.md s7 bans, and sa-site ships live with them.
- **`.husky` ignore mechanism.** Still `[INFERRED]`: husky v9 is believed to write its own
  `.husky/_/.gitignore`, which would explain why `git status --ignored` collapses the directory while
  `git check-ignore -v .husky` matches no rule in either repo. Survived a second instance (the same
  behaviour reproduced in profrod-site after the gate) but the file itself has not been opened. One
  cheap read closes it.
- **rev-c s8's forks stand unchanged and unresolved:** Projector Blue keep-or-drop; the annotation
  typeface; the chalkboard motif's reach into HUD-card templates; the lab page's home (canon stands).

## 7 - DURABILITY (both repos, stated because a commit on one laptop is one failure from gone)

- `profrod-site` `d3ad795` is COMMITTED and UNPUSHED. `git log @{u}..HEAD` shows it ahead of
  `origin/main`.
- This SOW's own commit in `profrodai/org` will be committed and, unless the operator directs
  otherwise, unpushed.

Both are trunk pushes. `sovereignagents/RULING-007` gives a stream standing clearance to push its OWN
branch; TRUNK pushes are Master's, and this stream did not self-authorize either. Each is one line
when cleared. Raised here rather than assumed.

## 8 - CARRY-FORWARD (doctrine observations, binding nothing)

- **The `lifecycle:` enum has no member for a progress record** (s0). Every stream filing a mid-build
  rev faces this. Observation only; a schema change is Master's, and one instance is not a case.
- **A rule with no gate is the shape of the node floor** (claim 4). The `engines` field states a
  requirement nothing checks, and it cost this session one probe block today. That is diary material -
  an adherence risk earns a GATE (an `.nvmrc`, or a doctor threshold that matches the ground), never
  a re-statement.

## 9 - THE TERMINAL-STATE OBLIGATION THIS REV CREATES (CLAUDE.md s5, Rev 16)

`status: PROGRESS` is a WORKING status, and it is the honest description of a stream actively
building. The rule binds a chain's LAST SOW at any committed pause to a RESTING status
(`CLOSEOUT | HANDOVER | HELD | BLOCKED | FINDING | SHIPPED | SUPERSEDED | VOIDED | STALE`).

**Therefore: this file must not be the chain's tail when the session pauses.** The session's closing
act is BUILD-SOW-5 (rev e, n 5, supersedes d) carrying a resting status - CLOSEOUT if Gate 1
completes, HELD if it pauses on sequencing. Stated here so the obligation survives a crash rather
than living in one Claude's intent. The last word exists for the reader who was not there.

## 10 - THE INTEGER SO FAR (Delta 9; not DONE without it)

Operator wall-clock from BUILD-BOOT-01 (08:00:44) to BUILD-GATE-12 complete (08:24:43):
**24 minutes**, covering boot, the full charter read to EOF (six files, 819 lines, all reconciled
against their line counts), preflight, the copy, the anchor commit, the gate machinery read, and the
green baseline. Twelve blocks. Recorded as a running measurement, not as the build's final integer -
that one belongs to the golden page at `/teaching/caio/lse-2026` and to Gate 1 as a whole.

## 11 - RESUME POINTER

A fresh Claude: read rev-c first (the four operator rulings and the s5 build order govern), then
rev-a (build mechanics and the trap list), then rev-b, then this file. Design authority is lineage B:
`brand/PROFROD-VISUAL-IDENTITY-v1.md`, `brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`, the flywheel
directive, ROD.md. Do not cite the spawn charter's s0/s2/s3/s4/s5 - those bytes do not exist
(`HANDOVER-SOW-1 s1`).

**State of the work:** s5 step 1 is DONE and gated. `d3ad795` is the provenance anchor; every later
diff reads against it. Node 22 must be active (`node --version` before any block; the floor is
unenforced). Next act is s5 step 2 - identity: Makefile lines 34/35, `package.json` name,
`index.html`, and `public/` favicons, og-image, webmanifest, robots, sitemap - then `make verify`
immediately, because the gate is 24 seconds and attributability is the whole point of s2.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes, as of this file.** Prior
to it, twelve blocks of findings existed only in the relay transcript - the same adherence failure
rev-c's own audit confessed one rev earlier, caught here at the first filing act rather than at
closeout. `sow-lint` is not runnable in the authoring environment; the self-lint gate (CLAUDE.md s5,
binding) runs in the drop block BEFORE the commit, and this SOW is not filed if it fails.
