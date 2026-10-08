---
sow: build
project: profrod-site
rev: f
n: 6
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes: e
status: HANDOVER
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: b3dad50
last_head_work_repo: 4e8c869
issue_first: true
ledger:
  - claim: worktree-standard-adopted-both-repos-conformant
    state: SHIPPED
    commit: 4e8c869
    check: "profrodai/RULING-006 s2 naming, both repos: sow_worktree org-build and work_worktree profrod-site-build, both on branch feat/build. A1's trap FIRED LIVE during provisioning - `git worktree add ../profrod-site-build -b feat/build origin/main` printed `branch 'feat/build' set up to track 'origin/main'`, the exact defect A1 forbids, third independent instance in this corpus. `git branch --unset-upstream` cleared it; `git rev-parse --abbrev-ref feat/build@{u}` returned `fatal: no upstream configured` (the PASS form) before the first push and `origin/feat/build` after `git push -u`. Never `origin/main`."
  - claim: step-2-identity-complete
    state: SHIPPED
    commit: 031a7a0
    check: "package-lock.json's two name fields reconciled with package.json. Root cause read from the diff, not guessed: `make verify` never runs `npm install`, so d690857 committed a package.json and lockfile that disagreed; the clean install in the new worktree fixed exactly `\"name\": \"sa-site\"` -> `\"profrod-site\"` at both the root and packages[\"\"] positions, 2 insertions 2 deletions and nothing else. Not npm churn to revert - step 2 finishing itself."
  - claim: step-3-palette-shipped-in-the-file-that-actually-renders
    state: SHIPPED
    commit: 4e8c869
    check: "cd <work_worktree> && make verify -> MAKE-RC=0 on node v22.23.1 (runtime recorded inline; the gate is the return code, not a log grep). 33 whole-line anchored substitutions in src/index.css :root via profrod-tokens-v1.sh, each asserted to appear EXACTLY ONCE before writing and verified applied after. Truncation guard: 273 lines before, 273 after, 33 insertions / 33 deletions - pure in-place. Positive check in the working file: `grep -c '7 62% 48%' src/index.css` -> 5, reconciling exactly as --primary, --ring, --shadow-glow, --sidebar-primary, --sidebar-ring. Residual SA colour in lines 1-96: 2 orange + 2 teal, ALL FOUR accounted for by the four hardcoded gradient stops printed in the same run - no unexplained remainder."
  - claim: chalkboard-green-renders-essentially-nowhere-and-that-is-a-DESIGN-gap
    state: FINDING
    commit: 4e8c869
    check: "Operator eye-verdict 2026-07-28: 'i don't really see any chalkboard green anywhere being used.' Measured cause: of 44 `bg-secondary` uses in src, 29 are at <=20% opacity (21 at /10, 4 at /5, 4 at /20) - a 10% green wash on warm cream is near-invisible. Bare full-opacity `bg-secondary\"` exists in exactly TWO files, `ui/slider.tsx` and `ui/progress.tsx`, neither on the homepage. sa-site has no dark structural surfaces, so NO token value can produce the spec s2 role (section headers on dark, footer, navigation surfaces, dark panels). This is step 4 design work, not a step 3 token error."
  - claim: the-gradient-defect-is-the-STOP-PAIRING-not-gradients-themselves
    state: FINDING
    commit: 4e8c869
    check: "This seat proposed FLATTENING all gradients, citing visual-identity s4's ban on 'gradient meshes'. OVERREACHED - a mesh is the modern multi-point blob, and the operator corrected against the Our Friend the Atom reference, whose idiom is full of screen-printed gradation. Measured: 16 gradient sites. TEN are <=20% opacity paper washes and are fine. FIVE are full-opacity with a red-into-brass or three-stop ramp and are the visible defect: QuizProgress:17, Terms:117, Privacy:134 (all `from-primary via-accent to-secondary`), StackBuilder:234 (`from-primary to-accent`), Privacy:548 (`from-primary to-secondary`). AtomicDecoration:78 is 30% and sits between. AuthModal:154 is full-opacity on a surface RULING-007 s4 governs - left for the operator."
  - claim: colortokens-is-an-unwired-parallel-palette-that-has-already-drifted
    state: FINDING
    commit: 4e8c869
    check: "`src/brand-local/colorTokens` is referenced only inside its own file; `tailwind-preset.ts` imports `fontTokens` ONLY. The live palette is `src/index.css` :root (68 var declarations, imported at `src/main.tsx:4`). The two copies have drifted in SIX pairs - card 40 25% 95% vs 42 25% 95%; muted 35 20% 90% vs 35 15% 88%; mutedForeground 30 8% 38% vs 30 8% 45%; destructive 0 70% 50% vs 0 84% 60%; navy 224 vs 220; sage 135 22% 48% vs 145 25% 50%. Every hex COMMENT in tokens.ts is also stale: the triple `24 85% 55%` renders #EE792B while its comment claims #E8621A, off by (6,23,17). Nothing catches either drift."
  - claim: heading-treatment-ruled-by-the-operator
    state: FINDING
    commit: 4e8c869
    check: "none - operator decision 2026-07-28, taken against a rendered four-way comparison in the Prof Rod palette rather than against prose. RULED: chalkboard field (spec s4.1) for section headers on show surfaces; chalk underline (the RULING-004 s5 replacement for SA's Starburst ornament) as the everyday default; red margin rule (spec s4.2) on essay and teaching surfaces; SA's gradient-clipped text RETIRED. Ground for retiring it: it is SA's device, which RULING-004 s5 says Prof Rod does not inherit, and gradient-clipped type is a contemporary web idiom rather than a mid-century printing one. Gradation stays ON-idiom in fields and ornaments - sunburst washes, halos - and off the letterforms."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-6 - palette shipped, heading treatments ruled, worktrees conformant (HANDOVER)

> **Created:** 2026-07-28 - supersedes rev-e - **Status: HANDOVER**, a RESTING status per the
> CLAUDE.md s5 terminal-state rule. Cites `profrodai/RULING-004`, `RULING-005`, `RULING-006` and
> `RULING-007` - those citations are the receipts rev-e owed and rev-d and rev-e did not carry.
> Cross-org citations qualified per `profrodai/RULING-003 s2`. ASCII-only.

## 0 - THE CITATION DEBT, PAID AND NAMED

`RULING-004 s8`, `RULING-005 s6` and `RULING-006 s7` each address this stream by name and each says
the citation is the receipt. **BUILD-SOW-4 and BUILD-SOW-5 cite none of them**, so both filings
rendered as unreceived and three rulings sat unacknowledged.

The cause is worth more than the apology. This stream spent its whole first half citing
`BUILD-SOW-3`'s RECORD of the operator's four decisions while the BINDING form of the same material
sat in `projects/profrod-site/ruling/` - **the directory this session's own Boot Block 1 printed as
`pwd` in its very first output.** `RULING-004 s0` states the distinction plainly: a SOW records and
binds nothing; the ruling binds. The stream read the receipt and never opened the decision.

`RULING-007` is now cited and in force, and its s5 fence release is what unblocked the copy work
that rev-e escalated.

## 1 - WHAT LANDED

Two commits on `feat/build`, pushed to `origin/feat/build`:

    031a7a0  step 2 identity completed - the lockfile name fields
    4e8c869  step 3 palette - Sweater Red and Chalkboard Green in index.css :root

`d3ad795` remains the provenance anchor. `git diff d3ad795..HEAD` is the entire reskin and stays
readable as one diff.

**The palette edit nearly shipped hollow.** `src/brand-local/tokens.ts` stores HSL TRIPLES with hex
values as trailing COMMENTS. A hex-for-hex substitution - which is what this stream first planned -
would have edited only the comments, changed no rendered colour, and passed lint, tsc and build
while producing a diff that looked like a complete palette swap. CLAUDE.md s6's presence-versus-
behaviour, at the token layer. It was caught by reading the file's shape before writing to it.

## 2 - THE OPERATOR'S EYE-VERDICT (RULING-004 s5: acceptance is perceptual)

Four verdicts, taken on the running site side by side with sovereignagents.co:

- **Warm Cream: RATIFIED.** "very creamy... it enhances reading, like using yellow paper, or the
  salmon color of the financial times." The spec's `#F6EFE1` is confirmed at the render. Settled.
- **Sweater Red: visible and correct.**
- **Chalkboard Green: absent.** Ledger claim 4 - a design gap, not a token error.
- **Gradients: wrong.** Red into orange. Ledger claim 5 - the stop pairing, not gradients as such.
- **Character SVGs: still Mator throughout.** Step 5; ProfRod poses exist at
  `ducktyper packages/assets/src/assets/profrod/` (61, per `BUILD-SOW-1 s2 step 4`).

## 3 - THE HEADING SYSTEM, RULED (ledger claim 7)

| surface | treatment | spec |
|---|---|---|
| section headers, show surfaces | **chalkboard field** - Chalk White on Chalkboard Green | s4.1 |
| everyday headings | **chalk underline / squiggle** | s4.1, RULING-004 s5 table |
| essay and teaching surfaces | **red margin rule** | s4.2 |
| anywhere | gradient-clipped text - **RETIRED** | RULING-004 s5 |

**This answers the Chalkboard Green question at the same time.** The green renders nowhere because
no dark structural surface exists for it; chalkboard section headers ARE that surface. One decision
closes two findings.

**Gold stars are excluded and the reason is recorded because this seat got it wrong once already:**
the rendered comparison put a decorative gold dot on the chalkboard sample. Spec s4.6 - earned marks
only. A gold star spent as decoration spends its meaning. Caught on re-read of this seat's own
mockup, before it reached code.

## 4 - THIS SEAT'S CORRECTIONS (an uncorrected instrument lies twice)

1. **An instrument proven in the wrong environment.** `profrod-tokens-v1.sh` used
   `sed -i'' -e ...`, which is correct on GNU sed and WRONG on BSD: macOS `sed -i` consumes the next
   argument as a backup suffix, so it wrote `src/index.css-e` after every substitution. The 33 edits
   applied correctly; the stray file did not. **The A/A test ran on Linux and shipped to macOS** -
   CLAUDE.md s7 says diagnose an instrument against ground truth, and this seat diagnosed it against
   the wrong ground.
2. **A falsification run in the wrong shell.** `make verify` failed with
   `ReferenceError: crypto is not defined` (a bare global that arrives in Node 19). This seat
   hypothesised a stale node, then tested `node --version` in a DIFFERENT shell than the one that
   failed - nvm's version is per-shell - and declared the hypothesis dead on that reading. It was
   probably correct. The gate block now prints its own runtime inline, because a verdict without the
   runtime that produced it is not a verdict.
3. **Two hypotheses asserted before testing.** The red gate was attributed first to CSS comments,
   then to node. Both were plausible, neither was read from bytes. The error message named neither.
4. **Interpretive banners that contradicted their own output.** Four times a section ended with an
   `echo` stating what a result MEANT, printed unconditionally, above or below output that said the
   opposite - once claiming `ROD.md-is-current` directly beneath the commit that supersedes it.
   Compounded by `| head -N || echo NONE`, where the pipeline's exit is head's and the guard is
   structurally dead. **Standing correction: a section label states what was RUN, never what the
   result MEANS.** A verdict goes in a `test` that kills the chain, or in prose after reading.
5. **Counts mischaracterised twice in consecutive blocks** - once claiming substring contamination
   that measurement then disproved, once printing `wc -l` of a git status without printing the
   status. Bind the count to the construct, and print the identity beside the number.
6. **Reads too long for the relay.** The operator said so directly. Default changed: long output to
   `/tmp` with only summary lines returned; attachments instead of pastes; `--stat` and `--shortstat`
   before any body.

## 5 - RULING-007: THE RELAY AND THE FILED BYTES DIFFER

This seat refused to cite `RULING-007` from its chat relay, per `BOOT-PROFROD-MASTER-v2 s0`. At
first check it was **not on disk** (measured at corpus `63894c8`); it landed at `b3dad50` as a
128-line file, `status: ACTIVE`, `landing_commit: self`, `requested_by` naming the real SOW-5 path,
placeholder swept.

The refusal was warranted - the two texts are not the same document. `authority` reads `operator`
on disk against `master` in the relay; `binds` differs; the relay's s0 asserted no Sparring is
seated while the filed s0 records a Sparring cosign. **Most consequentially the relay's s6 was a
BINDING gate - no chrome prose lands until `origin/main:ROD.md` is read - and the filed s6 is a
provisionality note.** The filed version constrains this stream LESS, which is exactly the kind of
difference a stream should surface rather than pocket.

**`origin/main:ROD.md` remains unread and is a rewrite, not an amendment**: 360 insertions, 465
deletions against 791 lines, now 687 lines with a new `s1.5 The Unifying Thesis - Zero-Employee
Organizations`, arriving via `sovereignagents-brand@3a01949 "adding zeo"`. That section expands the
D19-gated term, so `RULING-007 s3`'s no-gated-term fence is now trippable by PARAPHRASE, not only by
acronym. Read s7 (286-345), s14 (542-583) and s15 (584-611) before writing copy - about 130 lines,
not 687.

## 6 - CARRY-FORWARD

- **`brandGlobals` consumer count is still UNMEASURED.** `RULING-007 s4` makes the mechanism depend
  on it: delete the fields and consumers, honest values, or empty values with hiding components.
  The invariant is ruled and does not wait: no fabricated or inherited number renders anywhere.
- **`TeachingTamagotchisSection.tsx` has NO importer** - dead code. Its name matches the anti-pattern
  ROD.md's Value Anti-Stack bans by that exact word. Not a live violation; delete with the step 6
  page disposition, and note it is not in `RULING-005`'s table.
- **`AuthModal` is LIVE via `AuthProvider` and stays** - operator, 2026-07-28: the modal collects
  email now against a future real backend, and looks like a login so it can become one. That is
  `RULING-007 s4`'s enrollment pattern; its copy carries s3's register.
- **`.dark` is unreachable** - `darkMode: ["class"]` and nothing sets the class. 28 vars left
  untouched rather than inventing a dark palette the spec does not specify.
- **Four gradient stops in `index.css` 58-80 are hardcoded**, not `var()`-driven:
  `--gradient-hero` and `--gradient-sunset` are consumed via the preset; `--gradient-card` and
  `--gradient-ocean` are referenced nowhere.
- **The asset gap is unchanged and needs the operator**: `og-image.png` is a composed 1200x630 card,
  and `favicon.svg` was PROVEN not to be a character SVG (exact-byte probe, `1314619` matches
  nothing in `src/assets-local`; the build log's near-match at ~1314170 is a different file).
- **rev-d's items stand**: the `.nvmrc` lean - now with a paid incident behind it, not just an
  argument - the `doctor` threshold of 20 against `engines` 22, the 7 inherited npm vulnerabilities
  left alone, and `sow-lint` reporting v0.11.0 against the boot docs' v0.5.0.

## 7 - THE INTEGER (Delta 9) - HONESTLY NOT COMPUTED

Measured to `BUILD-GATE-12`: **24 operator-minutes** from 08:00:44 to 08:24:43 on 2026-07-27.

The session then crossed a date boundary - later blocks stamp 01:56 and 02:12 on 2026-07-28.
Subtracting wall-clock across that discontinuity would yield a ~17-hour figure that is mostly the
operator asleep, and would make the property's governing metric a lie in its first measurement.
**The post-pause span is UNMEASURED and is not estimated** (CLAUDE.md s12: measure deltas, never
estimate). It needs the operator's own figure or per-block stamps. The date-rollover trap
`roles/BOOT-MASTER.md` records as a paid lesson arrived here as a measurement hazard.

## 8 - WHY THIS IS A HANDOVER

CLAUDE.md s9: checkpoint when the degradation tells appear. They have, and they are named in s4 -
three grep constructions measuring the wrong thing, two hypotheses asserted before testing, two
counts mischaracterised in consecutive blocks. The error rate in the session's second half is
visibly above its first.

**Step 4 is the largest single item in the build order** (`BUILD-SOW-3 s5`: "the largest single
item; do not price it as step 3's tail") - 49 JSX sites across 30 files, plus the new heading system
in s3 above. Beginning it degraded is worse than beginning it fresh. This is a recommendation, not a
halt: the chain rests here safely either way.

## 9 - RESUME POINTER

Read `RULING-004`, `005`, `006`, `007` FIRST - all four bind, all four are on disk, and reading
BUILD-SOW-3's record of them instead is the mistake s0 documents. Then rev-c (build order), rev-d,
rev-e, this file. Design authority: visual-identity v1, the v0.5 DELTA, the flywheel directive, and
`origin/main:ROD.md` (NOT the worktree copy - s5).

**State:** steps 1, 2 and 3 are DONE and gated at `4e8c869`, pushed to `origin/feat/build`. Work in
`profrod-site-build` on `feat/build`; verify the upstream is `origin/feat/build` and never
`origin/main` before any push. Node 22 must be active in the shell that runs the gate - check it in
the same block, not a different one. `make verify` costs about 25 seconds.

**Next act is step 4**, now with a ruled heading system (s3) rather than an open question, and with
the five full-opacity gradient sites (ledger claim 5) as a bounded retint. The ten low-opacity
washes are RATIFIED by the cream verdict and are not touched.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes, as of this file.** The
operator's heading-treatment ruling (s3) and the AuthModal decision (s6) were both given in chat and
are recorded here in the same session they were given. The four operator eye-verdicts (s2) likewise.
`sow-lint` is not runnable in the authoring environment; the self-lint gate (CLAUDE.md s5, binding)
runs in the drop block BEFORE the commit, and this SOW is not filed if it fails.
