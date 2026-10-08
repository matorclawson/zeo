---
sow: content-tools
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes:
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "brief-lint, specificity-check (WARN-only), deck-split, transcript-clean, and a provenance schema-layer check all exist under scripts/content-tools/, each carries its instrument header where it backs a claim, fixtures pass, and make lint-content is unchanged"
restaufwand: 5
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: content-tools] -->

# CHARTER SOW-1: build the content-authoring tool set (CHARTER B)

Opens the `content-tools` stream, binding CHARTER B of
`ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` (read in full first, especially
s3, s8, s9, s11). **This charter DEPENDS on CHARTER A's recon, not its skills.** Read
`content-skills`'s chain (`zeo --inbox content-skills` or list its dir directly) for what it
found about the existing `content-lint` tool's real contract before you start — do not
re-derive it if content-skills already measured it; do cite it if so, and independently
verify if content-skills has not yet filed.

## 0 — THE ONE HARD DEPENDENCY: THE LINTER'S JSON SHAPE MUST BE STABLE FIRST

The directive's own execution order (s11) states CHARTER B "depends on the linter's JSON
shape being stable." Before writing `provenance`'s schema-layer hook, read
`scripts/content-lint/` and `scripts/lint-content.mjs` (profrod-site, this Master's own
recon this session confirmed both exist and are wired per the recent commits
"Add a scored content SEO/richness linter and wire it into gates" and "Ship eng go-live
briefs: gate empty surfaces, content gate, feedback, SEO, CI"). If the shape looks like it
is still moving, say so as a finding and hold `provenance`'s schema hook rather than build
against a moving target.

## 1 — ASSIGNED WORK: FIVE TOOLS (directive s8)

All under `scripts/content-tools/`, beside the existing `content-lint`:

1. **`brief-lint`** — checks the directive s3 fields are present on a brief
   (`source`, `target`, `door`, `thesis`, `misconception`, `receipts`, `keyword`, `lineage`,
   `blocks`, `not-this`); `receipts` >= 1 (the refusal rule — zero receipts fails this check,
   it does not silently pass); `keyword` present; `target` resolves to a real collection path
   (verify against what CHARTER A/your own recon found on disk, not the directive's relayed
   guess).
2. **`specificity-check`** — heuristic scorer: banned-phrase hits (pull the list from
   `RULING-007 §3` via whatever `rod-register` skill CHARTER A wrote, or the ruling directly
   if that skill isn't filed yet), receipt density (numbers, named failures, artifact refs),
   first-person evidence, named lineage. **WARN-only. Never a gate** until A/A-diagnosed
   against pieces the operator has already judged — that diagnosis is explicitly NOT this
   charter's job; don't skip ahead to gating it.
3. **`deck-split`** — marp deck → per-slide-GROUP markdown scaffolds (never slide-per-lesson),
   speaker notes carried as seed prose, one file per proposed lesson, a brief stub attached.
   Needs a real marp deck fixture from the course back-catalog — locate one before building
   against an assumed shape; if none is reachable from this repo, say so and hold.
4. **`transcript-clean`** — fillers/timestamps/speaker labels → paragraphs; emits a claims
   list with `VERIFY` tags. Directive s8 says it "runs on the host's local ollama where it
   can (zero token cost)" — confirm ollama is actually reachable on this host before building
   that path as primary; if not reachable, the tool must still work (degrade to whatever this
   session's model is) and LOG the minutes/tokens either way, per s9's measurement law.
5. **`provenance`** — adds/checks a `source:` field in derived pieces' frontmatter, wired
   into the linter's schema layer (see s0 above — do this last, after confirming the JSON
   shape).

## 2 — INSTRUMENT HEADER

Any of these that ever backs a claim (i.e. its output is cited as evidence in a SOW ledger)
carries the three-line header per `authoring/stream-instruments-SKILL.md`: PROVES /
PAID-FAILURE / `proven-at: <repo>@<sha>`. A tool that never backs a claim yet doesn't need
one, but should not pretend to be proven if it hasn't been.

## 3 — DoD

Fixtures pass (build small ones if none exist — say what you built), `make lint-content`
(or whatever the real target name is, verify it) still runs unchanged, each tool that backs
a claim carries its header.

## 4 — FILING

File progress as `CONTENT-TOOLS-SOW-2`, etc. Self-lint every filing. New dependencies
(§8 of CLAUDE.md — any package not in the lockfile) are a Master checkpoint, not a unilateral
install.

**Blocks this rev:** none to open the stream; s0 above blocks the `provenance` tool
specifically, not the whole charter.

— Master (profrod-site), 2026-08-16
