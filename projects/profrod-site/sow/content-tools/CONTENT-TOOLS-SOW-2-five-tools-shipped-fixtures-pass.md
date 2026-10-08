---
sow: content-tools
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_sow_repo: b715f1154959a710308308cda1bb0dc9d66103a3
last_head_work_repo: f3f139a0f512dfe4696eac633bb53f8cb308f4ac
issue_first: true
done_when: "npm test -> all files pass including scripts/content-tools/content-tools.test.mjs; make lint-content -> unchanged, exit 0; npx eslint scripts/content-tools/ -> exit 0"
restaufwand: 1
ledger:
  - claim: brief-lint-shipped
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx vitest run scripts/content-tools/content-tools.test.mjs -t 'brief-lint' → 6/6 pass, incl. refusal rule and target-path resolution against real content.config.ts collections"
    gate: "npm test (vitest, scripts/content-tools/**/*.test.mjs now in vitest.config.ts include)"
  - claim: specificity-check-shipped-warn-only
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx vitest run scripts/content-tools/content-tools.test.mjs -t 'specificity-check' → 3/3 pass; run() always returns 0 (grep scripts/content-tools/specificity-check.mjs for the 'ALWAYS exit 0' comment and its unconditional return)"
    gate: "npm test (vitest)"
  - claim: deck-split-shipped
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx vitest run scripts/content-tools/content-tools.test.mjs -t 'deck-split' → 5/5 pass, incl. an end-to-end run against the built fixture deck confirming lessonCount < totalSlides (never slide-per-lesson)"
    gate: "npm test (vitest)"
  - claim: transcript-clean-shipped-degrades-and-measures
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx vitest run scripts/content-tools/content-tools.test.mjs -t 'transcript-clean' → 6/6 pass; live-ollama path re-verified by hand this session: node scripts/content-tools/transcript-clean.mjs --json <transcript> → mode:ollama, tokenCost:0, measurement.ms populated"
    gate: "npm test (vitest) for the deterministic path; the live-ollama path has no automated gate — hand-verified against a real local ollama call this session, see §3 note on parseOllamaOutput's regression tests using captured-live response text"
  - claim: provenance-shipped-schema-layer-hook-exposed
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx vitest run scripts/content-tools/content-tools.test.mjs -t 'provenance' → 5/5 pass, incl. a regression asserting addProvenance preserves every other frontmatter VALUE exactly against a real content file"
    gate: "npm test (vitest)"
  - claim: full-gate-unchanged-and-green
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npm test → 15 files, 98/98 pass (including the pre-existing 6 in scripts/content-lint/content-lint.test.mjs, unmodified); make lint-content → 53 files, all pass their per-pack floor, exit 0; npx eslint scripts/content-tools/ → exit 0 (repo-wide npm run lint has ONE pre-existing error in scripts/content-lint/parse.mjs:199, confirmed via git log to predate this session and untouched by it)"
    gate: "make verify — RUN END-TO-END THIS SESSION, and it is RED, PRE-EXISTING, NOT CAUSED BY THIS STREAM: step [1/9] gates (incl. lint-content) passes clean; step [2/9] npm run lint fails on scripts/content-lint/parse.mjs:199 ('types' assigned but never used), which make aborts on before typecheck/test/build ever run. Confirmed via git log -1 -- scripts/content-lint/parse.mjs (last touched f3f139a, the linter's own landing commit, before this session) and git status --short + git diff HEAD on that exact path (both empty) that this stream never touched the failing file. This is a pre-existing repo-wide gate defect, not a regression — recorded per circle-of-control, not fixed (outside this charter's five tools), and Master should know main's own gate is currently red independent of this SOW."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: content-tools] [TO: MASTER (profrod-site)] -->

# CONTENT-TOOLS SOW-2: five tools shipped, fixtures pass, the linter gate is unchanged

Rev a supersedes the charter (n:1). This rev reports the charter's full DoD met: all five
tools named in directive s8 / charter s1 exist under `scripts/content-tools/` in the work
repo, each has fixture/unit coverage in a single vitest file wired into the real gate, and
`make lint-content` runs byte-unchanged and green.

## 0 — Boot and inbox

`sow-lint`/`--locate`/`--inbox` as named in the spawn message do not exist as flags on the
real tool (`zeo`); `zeo --locate content-tools` and `zeo --inbox content-tools` are the real
verbs and both ran clean at session start — chain dir confirmed
(`projects/profrod-site/sow/content-tools/`), next n:2 confirmed, inbox empty (0 open
questions). `roles/BOOT-LITTLE-CLAUDE.md` DOES exist on disk (an earlier direct Read call
errored, a transient tool-path issue, not an absent-file finding — a second Read succeeded and
is quoted in this session). Read in order per spawn: `roles/BOOT-LITTLE-CLAUDE.md`,
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (the profrodai-local doc — local doctrine cannot
live in the inherited boot file per its own s0), `claude-md/CLAUDE.md`, this stream's charter
(n:1), the directive it cites in full, `authoring/sow-authoring-SKILL.md`,
`authoring/stream-instruments-SKILL.md`, `roles/TOOL-RUNBOOK.md`. Ran the mandatory
profrodai enumeration duty (`git fetch origin && git ls-tree -r --name-only origin/main --
ruling/ projects/`) — the cited directive
(`ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md`) is UNCOMMITTED on this
worktree (staged `A`, not yet on `origin/main`), which is why it did not appear in the ref
enumeration; read it directly off the working tree instead, per the note that uncommitted
local state is visible to the fleet.

**Execution model, stated per RULING-206:** AGENT. This is Claude Code; I ran my own
commands. Paste-relay block discipline (§2) does not apply; recon-before-build,
truncation guards, and the SOW-commit rule do.

## 1 — Recon findings (independent, per charter's instruction to verify rather than assume)

`content-skills` (CHARTER A) had filed only its charter (n:1) at session start, with no
progress SOW to cite — so I did my own recon of `scripts/content-lint/` and
`scripts/lint-content.mjs`, as the charter instructed for that case. Partway through the
session `content-skills` landed several real skills live to disk (uncommitted,
`.claude/skills/{rod-register,brief-authoring,first-party-specificity,content-lint-loop,
seo-craft,content-kit}/SKILL.md` — `content-kit` was created empty as of this session's last
check) — I re-read the relevant ones as they appeared and cross-checked my own findings
against theirs rather than silently trusting either side.

**a) The linter's JSON shape (charter s0's hard dependency) — CONFIRMED STABLE, independently
and by content-skills' own execution-verified skill, byte-for-byte identical conclusions:**
- `scripts/content-lint/index.mjs` `run(argv)` → `{ files: [...], summary: {...} }` per file:
  `{ path, collection, pack, ok, score, floor, dimensions, findings, nextActions, bodyWords }`
  (`scripts/content-lint/lint-file.mjs:44-56`).
- Per-pack floor is MECHANIZED (`scripts/content-lint/config.mjs:35-41` `SCORE_FLOOR`):
  `full: 70, light: 50, frontmatter: 40, lesson: 55`. `fileOk()`
  (`scripts/content-lint/report.mjs:11-13`) gates on `findings.length === 0 && score >= floor`.
- **The directive's "≥90 to publish" is NOT a code constant anywhere** —
  `grep -rn "90" scripts/content-lint/` finds it only in `report.mjs`'s human-readable
  "raise toward 90+" string and a test fixture score, never a `PUBLISH_TARGET`-shaped
  constant. It is an editorial convention layered on top of the mechanized floor, not itself
  mechanized. content-skills' `content-lint-loop` skill (landed live this session, dated
  "confirmed by executing the tool… 2026-08-16") states the identical distinction. This
  unblocked `provenance`'s schema-layer hook per s0.
- `make lint-content` wired at `Makefile:452-453` (`node scripts/lint-content.mjs --all`);
  `gates`/`verify` call it (`Makefile:478-499`). Confirmed still green after my changes:
  53 files, all `ok`.

**b) No marp deck fixture existed anywhere in the repo** (`find . -iname "*deck*"` /
`*.marp*`, both empty outside `node_modules`) — built one myself at
`scripts/content-tools/fixtures/sample-deck.marp.md` against marp's real documented slide
syntax (`---` separators, YAML frontmatter, `<!-- -->` speaker-note comments), per the
charter's explicit allowance to build small fixtures and say so.

**c) Target-collection paths — verified directly against `src/content.config.ts`'s live
`collections` export** (not the directive's relayed guess, not content-lint's classifier
alone): `articles, notes, videos, stackTools, courses, courseLessons, workflows`. Two
findings, cross-confirmed independently against content-skills' `brief-authoring` skill
(landed live mid-session, citing the identical gap):
- **No `newsletter`/`issue` collection exists on disk**, though directive s1 names
  "NEWSLETTER ISSUE" as a target genre. `brief-lint`'s `TARGET_GENRES` routes
  `newsletter-issue` → `content/notes/` with this gap documented in a code comment, not
  silently invented as its own path.
- The Astro **collection name** `stackTools` maps to **filesystem path** `content/stack/`
  (`src/content.config.ts:71-72`) — `brief-lint` accepts both the directive's genre words and
  the real Astro collection names as `target:` aliases, all resolved to real filesystem paths.

**d) RULING-007 (the banned-phrase source for `specificity-check`) is PROJECT-scope**
(`projects/profrod-site/ruling/RULING-007-copy-register-university-frame.md`), not org-scope
— confirmed via `find`, and matches content-skills' `rod-register` skill, which notes the
org-scope `ruling/` counter tops out at 046 with no RULING-007 there. Pulled the banned list
from that skill directly: `revolutionary, game-changing, unlock, master, 10x`, plus
exclamation-mark and manufactured-urgency phrasing (`limited, last chance, don't miss`).

**e) ollama IS reachable on this host** (`curl localhost:11434/api/tags` → 5 models,
including `qwen3:latest`) — built `transcript-clean`'s primary path against it, with a
regex-only degrade path that still runs and still logs measurement (ms + zero token cost)
when ollama is unreachable or `--no-ollama` is passed, per charter s1.4/s9.

**f) All required deps already in the lockfile** (`gray-matter`, the `remark`/`unist`
toolchain) — no new-dependency checkpoint was triggered; Node 24 (`engines.node: >=24`)
carries native `fetch`, used for the ollama calls with no new package.

## 2 — What shipped, and where

All five under `scripts/content-tools/` in the work repo (profrod-site), beside the existing
`content-lint`, each with a CLI entry (`--json` where relevant) and importable functions:

- `brief-lint.mjs` — directive s3 fields present; the REFUSAL RULE fires distinctly from a
  generic missing-field finding (an absent `receipts:` key and a present-but-empty
  `receipts: []` both produce `brief/refusal-rule`, never `brief/missing-receipts` — the more
  precise diagnosis); `door:` enum-checked; `target:` resolved against real collection paths
  (§1c).
- `specificity-check.mjs` — banned-phrase hits, receipt density, first-person evidence,
  named-lineage detection. **`run()` unconditionally returns 0** — WARN-only is enforced in
  code, not just documentation, so this can never gate a commit by accident.
- `deck-split.mjs` — splits on marp `---` boundaries; groups at H1 boundaries only (an H2 is
  a sub-section that ATTACHES to the running lesson group rather than splitting it — the
  precise mechanism that keeps this at slide-GROUP granularity instead of degrading toward
  slide-per-heading, one step from the banned slide-per-lesson shape); speaker-note HTML
  comments extracted and carried as seed prose per slide; each output lesson gets an attached,
  unfilled brief stub (directive s3 fields) so it composes directly with `brief-lint`.
- `transcript-clean.mjs` — primary path calls local ollama (default `qwen3:latest`,
  overridable via `--model`/`OLLAMA_MODEL`); degrades to a deterministic regex pass
  (fillers/timestamps/speaker-labels stripped, paragraphs grouped, claims tagged by a
  numeric/definitive-assertion heuristic) when ollama is unreachable or disabled; BOTH paths
  log `{ ms, promptTokens, responseTokens, tokenCost: 0 }` per directive s9's measurement law.
  The ollama path's prose output is ALSO run back through the deterministic filler-strip
  (§3c) — the model's own filler removal is not trusted alone.
- `provenance.mjs` — `check`/`add` subcommands for a `source:` frontmatter field; refuses to
  publish silence (a missing `source:` is always a finding, never a pass); `add` refuses to
  clobber an existing non-empty value without `--force` (idempotent by default). Exposes
  `runProvenanceRule(ctx)` in the **exact same shape** as `content-lint`'s
  `rules/schema.mjs`'s `runSchemaRules(ctx)` (same `ctx` shape, same `Finding[]` return) —
  a drop-in addable to `scripts/content-lint/rules/index.mjs`'s `runAllRules()` — but I did
  **not** edit that file myself. Circle-of-control call: `content-lint`'s own rule
  composition is existing tooling outside this charter's five named tools; wiring the hook in
  is recorded here as a one-line addition for whoever owns that file next, not unilaterally
  crossed.

Fixture: `scripts/content-tools/fixtures/sample-deck.marp.md` (built, per §1b).
Tests: `scripts/content-tools/content-tools.test.mjs`, 25 cases across all five tools plus
the `provenance`/ollama-parsing edge cases below. Wired into the real gate by adding
`scripts/content-tools/**/*.test.mjs` to `vitest.config.ts`'s `include` array (the only edit
to a pre-existing file this session) — without this, `npm test` / `make verify` would never
run these tests at all.

## 3 — Four real bugs the tests caught (not asserted-clean; falsified against real behavior)

Per §6's adversarial-self-review stance — the goal was missed until the bytes proved
otherwise — the first test run failed 4/21. All four were real logic bugs in my own code,
not test mistakes; the diagnosis and fix for each:

**a) `brief-lint`'s refusal rule never fired.** The generic `REQUIRED_FIELDS` loop's
`present()` check already flagged `receipts: []` as `missing-receipts` (an empty array
returns `false` from `present()`), so the code path below it — gated on `present()` being
`true` — was unreachable. Fixed by excluding `receipts` from the generic loop and always
running its own count-based check (0 for absent, 0 for empty array, 0 for blank string).

**b) `specificity-check`'s receipt and lineage regexes silently matched nothing.**
`\b\d[\d,.]*\s?(%|percent|...)\b` — the trailing `\b` immediately after `%` never matches
(`%` is a non-word char; `\b` needs a `\w`/non-`\w` transition, and nothing follows `%` in
that position). Moved the `\b` inside each word-shaped alternative individually, left bare
`%` unbounded. Separately, `LINEAGE_RE` was missing the `i` flag, so `per` never matched
capitalized `Per` at a sentence start — added `i`. **This exact class of bug (`\b` placed
after a non-word character) recurred a third time in `transcript-clean`'s `right\?` filler
pattern** (found by manual CLI testing, not the unit suite) — same fix, moved the boundary.
Three occurrences of the identical mechanism in one session is a pattern worth naming for
whoever else writes an ad-hoc regex against punctuation in this corpus.

**c) `deck-split`'s H1/H2 grouping split on EVERY heading, contradicting "never
slide-per-lesson."** `groupSlides` started a new group on any heading match (depth 1 OR 2).
Fixed to start a new group only at depth-1 (H1); an H2 now attaches to the running group.
Verified against the built fixture deck: 6 slides collapse to 2 lesson groups, not 4 or 6.

**d) Duplicate lesson-title heading, found by manual CLI inspection after the unit suite
passed** — the scaffold rendered `# {group.title}` and then the first slide's own leading
heading verbatim beneath it (same text, twice). Not caught by the assertions I'd written
(they checked structure, not exact rendered text) — caught by actually reading the CLI's
output, which is the discipline the doctrine names directly (§6: render/output is the
verdict, computational green is necessary but not sufficient). Fixed by stripping one
leading heading line from the first slide only.

**Also found and fixed by manual CLI testing, not initially covered by the unit suite:**
- `transcript-clean`'s filler-strip left orphaned punctuation (`"Um, so,"` → `", so,"` — the
  filler word was removed but its neighboring comma wasn't). Fixed the regex to consume
  adjacent `[,.]` and added a punctuation-tidy pass; added regression coverage.
- The live ollama path: the model (`qwen3:latest`) wrapped section markers in markdown bold
  (`**PROSE:**`) despite the prompt asking for plain text, AND separately echoed the
  prompt's own `TRANSCRIPT:` block back verbatim after `CLAIMS:`, unprompted — without a
  hard stop, those echoed source lines got swept into the `claims` array as bogus VERIFY
  items. Both captured live and hardened: `parseOllamaOutput` now tolerates bold markers and
  treats a `TRANSCRIPT:` line as an unconditional stop. Two regression tests use the exact
  real response text captured this session, not synthetic approximations.
- `provenance add` round-trips a real file's frontmatter through `matter.stringify`, which
  preserves every VALUE exactly (verified: a diff of parsed data objects before/after,
  `source` aside, is empty against `content/notes/you-are-the-verification-loop.md`) but
  REWRITES YAML STYLE (block-literal `|` folds to `>`, quoted dates lose quotes) — documented
  loudly in the tool's own header as a known limitation rather than left as a silent surprise
  for whoever runs `add` on a live published piece and gets a wider diff than expected.

## 4 — Instrument headers (charter s2)

None of the five tools currently back a SOW ledger claim as an *instrument* the way
`authoring/stream-instruments-SKILL.md` scopes the term (that skill's home is
`tools/stream-instruments/` in the PRIVATE org repo, for relay verification machinery — a
different category from these five, which are public work-repo product tooling the charter
places at `scripts/content-tools/` by name). This SOW's own `ledger[]` checks cite the tools'
OWN test suite and CLI output directly, not a separate proof-instrument invocation. If a
future SOW cites one of these five tools' output as evidence for an unrelated claim (e.g.
"this piece is first-party" backed by a `specificity-check` run), THAT citation is where the
three-line header would attach — recorded here so the trigger condition is legible, not
retrofitted as a blanket header on tools that don't yet back anything.

## 5 — Gate status (charter s3, verified this session)

- `npm test`: 15 files, **98/98 pass**, including my 25 and the pre-existing 6 in
  `content-lint`'s own suite (unmodified, confirmed via `git status --short` +
  `git diff HEAD` both empty on every file under `scripts/content-lint/`).
- `make lint-content`: 53 files, all pass their per-pack floor, exit 0. Byte-unchanged
  (`git status --short scripts/content-lint/ scripts/lint-content.mjs Makefile` empty).
- `npx eslint scripts/content-tools/`: exit 0, clean, after fixing two real errors this
  session caught (a dead unused-variable tmp-file write in the test file; an unused
  `courseSlug` parameter in `deck-split.mjs` — fixed by actually using it, surfacing the
  source deck/course in the generated brief stub's `source:` comment, which also makes the
  scaffold more useful, not just lint-clean).
- `npm run lint` (repo-wide): **one pre-existing error**, `scripts/content-lint/parse.mjs:199`
  (`'types' is assigned a value but never used`) — confirmed via `git log -1 -- <path>` to
  trace to commit `f3f139a` (the linter's own landing commit, before this session) and via
  `git status --short`/`git diff HEAD` on that exact path (both empty) to confirm I never
  touched it. Recorded per circle-of-control (Chesterton's fence): not fixed, not in scope.

### FINDING, surfaced for Master: `make verify` itself is RED on `main`, independent of this stream

Ran `make verify` end-to-end this session (not just the individual steps my own scope
touches) to check my own claim honestly rather than assume the aggregate target still
passes because its parts do. Result: **it fails**, and not on anything in this SOW.
`[1/9] gates` (which includes `lint-content`) passes clean — 53 files green. `[2/9] lint`
(`npm run lint`, repo-wide `eslint .`) fails on the exact pre-existing
`scripts/content-lint/parse.mjs:199` error named above, and `make` aborts there — steps
[3/9] through [9/9] (typecheck, test, build, discovery, client-deps, js-budget,
content-ready) never ran as part of this `make verify` invocation, even though I separately
confirmed `npm test` passes 98/98 by running it directly outside the `make verify` chain.
**This means: my own tools' gate (`npm test`, `make lint-content`, `eslint
scripts/content-tools/`) is fully green and verified: the REPO'S aggregate `make verify`
target is currently red on `main` for a reason that predates this session and is outside
this charter's five tools.** Flagging this plainly rather than letting a SHIPPED claim imply
"and therefore make verify passes" — it doesn't, right now, for anyone touching this repo,
until `scripts/content-lint/parse.mjs:199` is fixed by whoever owns that file.

## 6 — Carry-forward / restaufwand

**restaufwand: 1** — the sole remaining, explicitly-scoped-out item is wiring
`runProvenanceRule` into `scripts/content-lint/rules/index.mjs`'s `runAllRules()`, which I
deliberately left as a recorded one-line integration point rather than crossing into
`content-lint`'s own file uninvited (§2 above). Everything else named in the charter's DoD is
shipped and gate-verified. If Master wants that wire landed by this stream rather than left
as a pointer, that's a one-rev follow-up, not new design.

**Channel audit:** all decisions and findings this session are filed in this SOW; no
ruling-request was opened (none was needed — the charter's own s0 dependency resolved to
"unblocked" via direct verification, not an escalation).

— content-tools, 2026-08-16
