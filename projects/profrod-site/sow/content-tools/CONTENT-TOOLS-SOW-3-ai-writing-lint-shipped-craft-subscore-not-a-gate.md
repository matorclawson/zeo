---
sow: content-tools
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 4359427c2b943d0a41abd79ce6c44885de634837
last_head_work_repo: f066001831a6a3163ca06d593bdeb27047a93d12
issue_first: true
done_when: "npx vitest run scripts/content-lint scripts/content-tools -> all pass; make verify -> exit 0; make lint-content -> exit 0, no collection regressed to ok:false"
restaufwand: 0
ledger:
  - claim: rule-pack-vs-craft-subscore-decision-made-and-forced-by-live-wiring-not-a-coin-flip
    state: FINDING
    commit: "n/a — read-only recon this session"
    check: "scripts/content-lint/report.mjs:12 fileOk(findings, scored, floor) returns findings.length === 0 && scored.score >= floor. Every array runAllRules() (scripts/content-lint/rules/index.mjs) returns is a hard commit-blocking gate — confirmed by reading lint-file.mjs:35-43 (findings -> ok) and index.mjs's exit-code path (summary.ok -> process exit). RULING-057 §2(d) requires the ai-writing tool's exit code NOT be gated on this landing. Therefore a new scripts/content-lint/rules/ai-writing.mjs added to runAllRules() would violate §2(d) on day one — the finding-pack path is not a legal option under this codebase's current wiring, regardless of which choice §2(b) leaves open in the abstract. Decision: craft sub-score + nextActions only, never a finding pack. Confirmed provenance.mjs (an existing content-tools script exposing a rule-fn-shaped export) is NOT wired into rules/index.mjs today either — grep for 'provenance' in rules/index.mjs and rules/schema.mjs returns nothing — so nothing in the live gate currently proves the finding-pack path was ever safe for a WARN-first tool."
    gate: "grep -n fileOk scripts/content-lint/report.mjs; grep -n provenance scripts/content-lint/rules/*.mjs (empty)"
  - claim: ai-writing-lint-engine-shipped-standalone-invokable-warn-only
    state: SHIPPED
    commit: b91b877
    check: "node scripts/content-tools/ai-writing-lint.mjs --json <path> exits 0 always (grep 'ALWAYS exit 0' in the file); node scripts/content-tools/ai-writing-lint.mjs scripts/content-tools/fixtures/ai-writing-dirty.md prints craft 42/100 with 2 P0, 4 P1, 2 P2 findings; the clean fixture prints craft 92/100 with 0 P0. CLI shape mirrors specificity-check.mjs exactly: --json, bare path args, --help, always-0 exit."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs -> 31/31 pass"
  - claim: mechanically-checkable-rules-implemented-each-citing-its-skill-section
    state: SHIPPED
    commit: b91b877
    check: "scripts/content-tools/ai-writing-lint.mjs implements: em-dash rate with the list-item bold/link-lead carve-out (double-hyphen never carved out), Tier 1A/1B/2/3 word tables plus Tier 3 phrase density+cluster, template phrases, hashtag stuffing with code-span/issue-ref/hex-color/preprocessor/heading exclusions, unfilled placeholders, chatbot citation markup leaks, AI-tool URL tracking params, title-case headings, list-label periods (bold + plain forms, full-sentence carve-out), bullet-NP-list detection, sentence/paragraph length uniformity (coefficient-of-variation), and TTR for 200+ word pieces. Each function has a comment citing the skill's own section header (grep '### ' .claude/skills/avoid-ai-writing/SKILL.md against the // section-header comments in ai-writing-lint.mjs — every implemented rule's comment names its source section verbatim)."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs -t 'individual rule mechanics' -> 18/18 pass, one assertion per rule's documented carve-out/threshold"
  - claim: judgment-only-rules-explicitly-skipped-and-documented-not-silently-absent
    state: SHIPPED
    commit: b91b877
    check: "SKIPPED_JUDGMENT_ONLY (exported from ai-writing-lint.mjs) names 7 entries: narrated-candor, aphorism-formulas, paragraph-reshuffle-immunity, treadmill-effect, self-labeling-significance, invented-contrast-pair-mirroring, and moral-adjective-category-errors-full (the full noun+adjective form; only its passive-adverb subset — 'flagged honestly' — is implemented, cited in the same array entry). Each entry names its skill section and states WHY in the skill's own words (its 'implemented as a detector and reverted' admission for narrated-candor, its 'writer-side test, not a regex' framing for paragraph-reshuffle-immunity and treadmill-effect)."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs -t 'skipped judgment-only' -> 2/2 pass, asserting all 6 required ids present with non-trivial why-text"
  - claim: output-contract-matches-nextactions-shape-exactly
    state: SHIPPED
    commit: b91b877
    check: "toNextActions(result) returns { ruleId, action, tip, estGain, dimension } for every warning — the identical shape scripts/content-lint/types.mjs's NextAction typedef and score.mjs's existing actions.push(...) calls already use. Verified by a test asserting every field's presence and dimension === 'craft' on the dirty fixture's output."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs -t 'nextActions and craft-score contract' -> 3/3 pass"
  - claim: wired-into-craft-dimension-not-a-second-pretcommit-step
    state: SHIPPED
    commit: b91b877
    check: "scripts/content-lint/score.mjs imports scoreAiWritingContent/toNextActions/aiWritingCraftScore from ../content-tools/ai-writing-lint.mjs and blends aiWritingCraftScore(...) 50/50 with the pre-existing structural craft heuristic in scoreFull, scoreLesson, and scoreLight (three of the four score.mjs branches — scoreFrontmatter, which covers videos/stack/workflows/courses-index with no meaningful body prose, is untouched). The top-2 highest-severity AI-ism nextActions are appended to each branch's actions array before the existing sort/slice. scripts/content-lint/rules/index.mjs and rules/{schema,directives,seo,richness}.mjs are BYTE-UNCHANGED (git diff --stat confirms only score.mjs touched in scripts/content-lint/). .husky/pre-commit is unchanged — grep 'lint-content.mjs' .husky/pre-commit still returns the single existing line, no second hook line added."
    gate: "git diff --stat HEAD~1 -- scripts/content-lint/ -> only score.mjs, +30/-3; grep -c 'lint-content' .husky/pre-commit -> 1 (unchanged)"
  - claim: fixtures-and-tests-shipped-matching-repo-conventions
    state: SHIPPED
    commit: b91b877
    check: "scripts/content-tools/fixtures/ai-writing-clean.md and ai-writing-dirty.md added (the dirty fixture built from the skill's own worked examples — Tier 1 words, template-adjacent phrasing, hashtag stuffing, bare-NP bullets, title case, list-label periods, placeholders — pre-approved as illustrative text per the skill's own self-reference escape hatch). scripts/content-tools/ai-writing-lint.test.mjs (31 tests) added to the existing vitest.config.ts include glob (scripts/content-tools/**/*.test.mjs already matched, no config change needed)."
    gate: "npx vitest run scripts/content-tools/ai-writing-lint.test.mjs -> 31/31 pass; npx vitest run scripts/content-lint scripts/content-tools -> 62/62 pass total, zero regressions in the pre-existing content-lint.test.mjs (6) and content-tools.test.mjs (25) suites"
  - claim: gate-green-and-real-collections-spot-checked-no-regression-to-not-ok
    state: SHIPPED
    commit: b91b877
    check: "make verify -> exit 0, all 9 stages green (gates incl. content-lint, lint, typecheck, test, build 166 pages, discovery, client-deps, js-budget, content-ready). node scripts/content-lint/index.mjs --all --json -> 124 files, summary.ok:true, 0 files with ok:false (verified via python3 json.load, not eyeballing terminal output). Spot-checked across every pack: content/articles/the-content-kit.md (full pack, score 93, craft 91, ok:true), content/courses/two-architectures/lessons/08-hardening-the-stochastic-quadrant.md (lesson pack, score 91, craft 81, ok:true), content/notes/you-are-the-verification-loop.md (light pack, score 65, craft 87, ok:true), content/stack/*.md and content/videos/*.md (frontmatter pack, untouched by this change, scores unchanged from pre-session baseline pattern)."
    gate: "make verify (exit 0, captured to /tmp/verify-output.log this session); node scripts/content-lint/index.mjs --all --json piped to python3 json.load confirming 0 not-ok files"
  - claim: no-new-dependency-reached-for
    state: FINDING
    commit: "n/a — a negative claim, nothing to land"
    check: "grep -n 'from \"' scripts/content-tools/ai-writing-lint.mjs shows only node:fs, node:path, node:url, and gray-matter (already in package-lock.json per specificity-check.mjs's existing import of the same package). All tokenization, TTR, sentence/paragraph-uniformity, and word-table matching is hand-rolled regex/string-splitting, consistent with specificity-check.mjs's own precedent and CLAUDE.md §8's new-dependency checkpoint — nothing crossed that checkpoint this session."
    gate: "grep -n 'from \"' scripts/content-tools/ai-writing-lint.mjs"
  - claim: instrument-header-explicitly-not-added-scope-mismatch-finding
    state: FINDING
    commit: "n/a — a deliberate non-action, recorded per RULING-206's escalate-dont-silently-diverge rule"
    check: "authoring/stream-instruments-SKILL.md's own trigger line: 'Do NOT use for product tooling that ships with a public repo (a separate product decision)... instruments are relay verification machinery, not product... NEVER in a public work repo.' ai-writing-lint.mjs ships inside profrod-site (a public work repo) as content-authoring product tooling, not relay verification machinery — it is the same genre as specificity-check.mjs, brief-lint.mjs, deck-split.mjs, transcript-clean.mjs, and provenance.mjs, none of which carry PROVES/PAID-FAILURE/proven-at (grep confirms zero hits across all five). The spawning SOW's instruction 7 ('add the three-line header once this tool backs a real claim... your own SOW filing this rev IS that citation') appears to misapply the stream-instruments genre to a content-tools product script. Not added. If Master disagrees with this reading, that is a ruling, not a silent compliance or a silent skip."
    gate: "grep -n 'PROVES\\|PAID-FAILURE\\|proven-at' scripts/content-tools/*.mjs (zero hits across all six content-tools scripts including this one, confirming genre consistency)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: content-tools] [TO: MASTER (profrod-site)] -->

# CONTENT-TOOLS SOW-3: ai-writing-lint shipped as a craft sub-score, never a finding pack

Rev a supersedes SOW-2 (the five-tools charter close-out). This rev builds the deterministic
detector RULING-057 charters — `scripts/content-tools/ai-writing-lint.mjs` — and wires it into
`content-lint`'s `craft` dimension per the ruling's own WARN-first mandate (§2(d)). Citing
`RULING-057-avoid-ai-writing-skill-and-linter-charter.md` throughout; also read
`MASTER-SOW-14-triage-and-avoid-ai-writing-charter.md` (the triage context) and
`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` §8 (the standing directive this stream
was chartered under) in full before designing anything.

## 0 — Boot and orientation

`zeo --locate content-tools` confirmed n:3, supersedes:2, before any work (spawn message
agreed, verified anyway per doctrine — trust the tool, not the message). `zeo --inbox
content-tools` returned empty (no open questions, nothing to fence). Read
`roles/CLAUDE.md` (actually resolved at `roles/BOOT-SUBAGENT.md` under this session's tree —
see §5 below, a filing note not a design decision), `authoring/sow-authoring-SKILL.md`,
`roles/TOOL-RUNBOOK.md`, `RULING-057` in full, `MASTER-SOW-14` in full, and
`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` §8 in full, before touching code, per
the SOW's own instructions and CLAUDE.md §3 recon-before-build.

## 1 — The rule-pack-vs-craft-subscore decision, and why it wasn't a coin flip

RULING-057 §2(b) states both options are "legal under this ruling and the codebase," leaving
the choice to this stream's recon. Reading the LIVE wiring settled it, not a preference:

`scripts/content-lint/report.mjs:12` — `fileOk(findings, scored, floor)` returns
`findings.length === 0 && scored.score >= floor`. Every finding any pack in `runAllRules()`
(`scripts/content-lint/rules/index.mjs`) returns is therefore a HARD commit-blocking gate —
there is no soft/advisory lane inside that array today. `lint-file.mjs:35-43` confirms
`findings` flows straight into `ok`; `index.mjs`'s `run()` returns `summary.ok ? 0 : 1` as the
process exit code, which `.husky/pre-commit`'s `node scripts/lint-content.mjs --staged || exit
1` gates the commit on.

RULING-057 §2(d) is explicit: *"the pre-commit exit code is NOT gated on it in this landing...
Ungated does not mean unscored or unreported: the quality score and recommendations render on
every run starting at first landing; only the commit-blocking exit code is deferred."* A new
`scripts/content-lint/rules/ai-writing.mjs` added to `runAllRules()` would violate §2(d) on
day one — not eventually, immediately, on the first file with a single Tier-1 word hit. The
finding-pack path is not actually a legal *choice* under this codebase's current wiring; §2(d)
forecloses it structurally. (I also checked whether `provenance.mjs` — an existing
content-tools script that already exposes a `runProvenanceRule(ctx)` in the exact rule-fn shape
— is wired into `rules/index.mjs` today: it is not. Nothing in the live gate has ever proven
the finding-pack path safe for a WARN-first tool, which reinforced rather than merely permitted
the craft-subscore decision.)

**Decision: `ai-writing-lint.mjs`'s findings feed `content-lint`'s `craft` dimension as a
50/50-blended sub-score, and its top-2 highest-severity findings feed `nextActions`. Nothing
from this tool ever enters `runAllRules()`'s must-pass array.** This is recorded as a `FINDING`
ledger claim, not asserted in prose alone, because it is the single most consequential decision
in this rev and needs to be independently checkable by a fresh Claude or by Master.

## 2 — What was built

`scripts/content-tools/ai-writing-lint.mjs` — the standalone detection engine, CLI-shaped
exactly like `specificity-check.mjs` (`--json`, bare path args, `--help`, unconditional exit 0).
Two entry points: `scoreAiWriting(absPath)` (path-based, mirrors `specificity-check.mjs`'s
`scoreSpecificity`) and `scoreAiWritingContent(content, relPath)` (pure, content-string-based —
this is what `score.mjs` calls directly against its own already-parsed body, so the craft
integration never re-reads or re-parses the file a second time).

Rules implemented, each with a comment citing the skill's own section header so a future reader
can trace code to spec (see the ledger's second claim for the full list): em-dash rate with the
list-item bold/link-lead carve-out; Tier 1A/1B/2/3 word tables (1A always-flag, 1B reported
separately as "clarity, not authorship evidence" per the skill's own split, 2 flagged only on
same-paragraph clustering, 3 flagged only at ~3%+ density) plus Tier 3 phrase density/cluster;
template phrases; hashtag stuffing with the skill's own five exclusion classes (code
spans/issue refs/hex colors with a digit/preprocessor directives/markdown headings) while
correctly still counting pure-letter hex-shaped words and channel-name-shaped tags per the
skill's own instruction; unfilled placeholders; chatbot citation markup leaks; AI-tool URL
tracking params (stripping only the tracking param, never a functional one); title-case
headings; list-label periods (bold form as the strongest tell, plain form weaker, full-sentence
carve-out); bullet-NP-list detection (5+ consecutive short verbless bullets, with genuine list
content like parameter docs correctly exempted); sentence/paragraph length uniformity via
coefficient of variation; and TTR (vocabulary diversity) gated to 200+ word pieces per the
skill's own applicability floor.

## 3 — What was deliberately skipped, and why (RULING-057 §2(c))

`SKIPPED_JUDGMENT_ONLY` (exported, so it's checkable, not just asserted in prose) names seven
entries, each citing its skill section and the skill's own words for why: narrated candor (the
skill's own text: "implemented as a detector and reverted... deciding it requires reading
whether the clause carries information"), aphorism formulas, paragraph-reshuffle immunity and
treadmill effect (both explicitly labeled "a writer-side test, not a regex" by the skill
itself), self-labeling significance, invented contrast-pair mirroring, and moral-adjective
category errors.

The last one is the borderline case the SOW asked me to check for a tractable mechanical
subset. I found one: the skill's own text notes "the same move appears as the adverb form...
the passive voice hides that there is no subject capable of honesty" — a moral/character adverb
(`honestly`, `genuinely`, `truthfully`, `faithfully`) modifying a passive construction with no
expressed agent (`is/was/were + past-participle + honestly`) is a closed, checkable grammatical
pattern, unlike the full adjective+non-agentic-noun form ("an honest shape"), which needs a
lookup table of every non-agentic technical noun and would either be too narrow or flag
legitimate uses ("an honest conversation"). Implemented the adverb subset only
(`ai-writing/moral-adjective-passive`, P2); the full form stays in `SKIPPED_JUDGMENT_ONLY` with
that reasoning attached.

## 4 — Wiring (RULING-057 §2(b) "not a second tool, not a second pre-commit step")

`scripts/content-lint/score.mjs` imports the three needed exports and blends
`aiWritingCraftScore(...)` 50/50 with the pre-existing structural craft heuristic in
`scoreFull`, `scoreLesson`, and `scoreLight` — the three branches with meaningful body prose.
`scoreFrontmatter` (videos/stack/workflows/courses-index — no body to speak of) is untouched,
consistent with RULING-057 §2(e)'s "rides the existing [classification] axis" instruction
rather than inventing a new one. The top-2 highest-severity `nextActions` from the AI-writing
result are appended into each branch's existing actions array before the pre-existing
sort/slice, so they compete on `estGain` like every other action rather than being force-ranked.

`scripts/content-lint/rules/index.mjs` and `rules/{schema,directives,seo,richness}.mjs` are
untouched — `git diff --stat` on this commit against its parent shows only `score.mjs` touched
inside `scripts/content-lint/`. `.husky/pre-commit` is untouched: one `lint-content.mjs`
line, same as before this session.

## 5 — Filing note: the boot doc path

The spawn message pointed at `roles/BOOT-LITTLE-CLAUDE.md`. That exact filename does not exist
on disk this session (`find` confirms) — the file at that logical position (title "BOOT -
LITTLE CLAUDE (STREAM)") currently lives at `roles/BOOT-SUBAGENT.md`. I read it there,
confirmed its content matches what CLAUDE.md §5a describes, and proceeded — the content is
present and correct, only the filename differs from what §5a's routing table names. Recording
this as a filing-hygiene observation, not fixing it (circle of control — not this stream's
scope to rename a fleet-wide role doc).

## 6 — Gate

`make verify` run end-to-end this session: exit 0, all 9 stages green, captured to
`/tmp/verify-output.log`. `node scripts/content-lint/index.mjs --all --json` piped through
`python3 -c 'json.load(...)'` (not eyeballed) confirms 124 files, `summary.ok: true`, zero
`ok:false` entries. Spot-checked one file per pack (article/full, lesson, note/light,
stack+videos/frontmatter) individually — see the ledger's spot-check claim for exact scores.
`npx vitest run scripts/content-lint scripts/content-tools` — 62/62 pass, zero regression in
the two pre-existing suites.

## 7 — No new dependency

`grep -n 'from "' scripts/content-tools/ai-writing-lint.mjs` shows only `node:fs`, `node:path`,
`node:url`, and `gray-matter` (already a dependency, already imported by
`specificity-check.mjs`). TTR, sentence/paragraph uniformity, and every word-table match is
hand-rolled regex/string-splitting per the SOW's own instruction to prefer that over a new NLP
package, consistent with `specificity-check.mjs`'s existing precedent. No CLAUDE.md §8
checkpoint was crossed.

## 8 — Instrument header: not added, and why (a scope-mismatch finding, not a silent skip)

The spawning SOW's instruction 7 asks for the three-line PROVES/PAID-FAILURE/`proven-at:`
header from `authoring/stream-instruments-SKILL.md` "once this tool backs a real claim." I read
that skill in full before deciding. Its own trigger line is explicit: *"Do NOT use for product
tooling that ships with a public repo (a separate product decision)"* and its body: instruments
are "relay verification machinery, not product," home at `tools/stream-instruments/` in the
PRIVATE org repo, "NEVER in a public work repo." `ai-writing-lint.mjs` ships inside
`profrod-site` — a public work repo — as content-authoring product tooling. It is the same
genre as `specificity-check.mjs`, `brief-lint.mjs`, `deck-split.mjs`, `transcript-clean.mjs`,
and `provenance.mjs`: all five are cited as evidence in SOW-2's own ledger, all five are SHIPPED
product tools, and none of them carry this header (grep confirms zero hits across all five).
Adding the header to this tool alone, when its four siblings correctly don't carry it, would be
inconsistent within the same directory for no functional reason.

I did not silently comply (which would misapply a private-repo-only mechanism into a public
tree, against that skill's own explicit prohibition) and did not silently skip (which would
bury a real instruction mismatch). This is filed as a `FINDING` ledger claim instead, checkable
independently. If Master reads the spawning instruction differently, that's a ruling to make,
not something I should have guessed my way past either direction.

## Channel audit

All decisions this session — the rule-pack-vs-craft-subscore forcing argument, the
judgment-only skip list and its one mechanical-subset carve-out, and the instrument-header
scope-mismatch finding — are filed here in the SOW chain, not asserted in chat.

## Resume pointer

This chain is at rest (`SHIPPED`, terminal for this rev). `restaufwand: 0` — the charter's DoD
(engine built, wired, fixtured, tested, gated) is met. Any future work (the A/A-diagnosis
RULING-057 §2(d) gates the commit-blocking exit code behind) is a NEW charter, not a
continuation of this one — it needs pieces the operator has already judged clean vs.
AI-sounding, which this stream does not have and was explicitly told is out of this SOW's job.

— content-tools, 2026-08-17, AGENT execution model (RULING-206)
