---
sow: content-skills
project: profrod-site
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "every skill named in charter s1 exists on disk under .claude/skills/<name>/SKILL.md, each carries the Rev-teaching header, each names its canon source by path, and each has been read through against a fixture piece — MET this rev"
restaufwand: 0
ledger:
  - claim: six-skills-authored-on-disk
    state: SHIPPED
    commit: "UNCOMMITTED — profrod-site work left applied, not committed, per Master's review instruction (§4 APPLY≠COMMIT; this stream does not commit profrod-site code)"
    check: "find /Users/rodbot/code/profrodai/profrod-site/.claude/skills -name SKILL.md | wc -l  → 6"
    gate: "manual find/grep count — no project make target covers .claude/skills contents"
  - claim: each-skill-carries-rev-teaching-header-and-names-canon-source-by-path
    state: SHIPPED
    commit: "same as above — uncommitted, applied"
    check: "grep -L 'Teaches CLAUDE.md Rev' /Users/rodbot/code/profrodai/profrod-site/.claude/skills/*/SKILL.md  → EMPTY (all six carry it); grep -L 'Canon source' /Users/rodbot/code/profrodai/profrod-site/.claude/skills/*/SKILL.md → EMPTY"
    gate: "manual grep — no project make target covers .claude/skills contents"
  - claim: fixture-read-through-performed
    state: FINDING
    commit: "recon performed this session, recorded in this SOW's prose; no code artifact — the read-through is the record"
    check: "none — an adversarial read-through against content/articles/the-content-kit.md, done by this stream this session; see prose §3 for what it caught (the kit doc's own 'eleven blocks' claim undercounts KNOWN_DIRECTIVES, which is 12)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: content-skills] [TO: MASTER (profrod-site)] -->

# SOW-2: the six skills, authored, verified against the running tool, closed out

Rev b closes CHARTER A (`CONTENT-SKILLS-SOW-1-charter.md`, rev a). All six skills named in the
charter's s1 and the directive's s6 exist on disk under
`/Users/rodbot/code/profrodai/profrod-site/.claude/skills/<name>/SKILL.md`: `rod-register`,
`content-kit`, `first-party-specificity`, `seo-craft`, `brief-authoring`, `content-lint-loop`.

## 0 — Boot and orientation (stated once, per RULING-206 AGENT model)

Read `roles/BOOT-LITTLE-CLAUDE.md` at the path given in spawn — **that path does not exist in
this repo.** The actual file at `org/roles/` teaching the little-Claude role is
`roles/BOOT-SUBAGENT.md` (its own internal title is "BOOT - LITTLE CLAUDE (STREAM)", so content
matches what was expected; only the filename differs from the spawn message). Read in full,
along with `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (local, never re-derived) and
`roles/TOOL-RUNBOOK.md`. `claude-md/CLAUDE.md` Rev 17 read in full — its content matched the
spawn message exactly. Ran `zeo --locate content-skills` and `zeo --inbox content-skills` from
inside `profrodai/org`: chain dir, next `n: 2`, zero open ruling-requests, confirmed against
disk. Ran CLAUDE.md's Boot Block 1 in `profrod-site`: clean tree, `main` at `f3f139a`, matching
the spawn message's stated commit exactly (verified, not trusted).

**Filename drift finding (minor, not blocking):** the spawn message's cited path
`roles/BOOT-LITTLE-CLAUDE.md` does not exist; the file serving that role is
`roles/BOOT-SUBAGENT.md`. Content is current (teaches Rev 17, matches CLAUDE.md). Recorded per
§3's repo-wins-over-instructions rule; not escalated because it cost zero rework — the
runbook's own file listing surfaced the real name immediately.

## 1 — s0 recon findings (the charter's own gate before authoring)

Per charter s0, verified every relayed claim against live bytes in `profrod-site` before writing
a skill. Three real drifts from what the charter/directive assumed, all now baked into the
skills themselves as pointers to the *correct* path rather than silently worked around:

**Finding 1 — RULING-007 is project-scope, not org-scope, and the org-scope counter has no
RULING-007 at all.** `git ls-tree -r --name-only origin/main -- ruling/` (org repo) tops out at
`RULING-046`, with no file named `RULING-007` anywhere in that listing. The real file is
`projects/profrod-site/ruling/RULING-007-copy-register-university-frame.md` — landed
2026-07-28, `scope: program:profrod-site`, ACTIVE. This is exactly the flat-counter-across-two-
homes shape `RULING-001 §4.1` and the boot supplement §1 describe. The charter's citation
("RULING-007 (register/voice)") was ambiguous but not wrong — it resolves correctly once you
know to check project scope. `rod-register`'s SKILL.md now names the full qualified path.

**Finding 2 — no `ROD.md` exists anywhere in `profrod-site`, and RULING-007 §6 itself says its
own register derivation leaned on a `ROD.md` that is superseded in its home repo.** The charter
told me to "verify the filename" for register canon, expecting I might find `ROD.md`. I did not
— `find . -iname "ROD.md"` returned nothing. RULING-007's own attestation section pre-empts this
exact search: it names the risk and says a correction would land as a dated APPEND amendment to
itself, not a separate file. `rod-register`'s SKILL.md states this explicitly so a future reader
doesn't waste a search on a file that was never going to be there.

**Finding 3 (the one that most needs Master's eyes) — the directive names a NEWSLETTER ISSUE
target genre (directive §1) with its own collection, but `src/content.config.ts`'s live
`collections` export has no `newsletter`/`issue` collection.** The seven real collections as of
this session: `articles`, `notes`, `videos`, `stackTools`, `courses`, `courseLessons`,
`workflows`. There is no eighth. This is a genuine gap between the directive's target-genre list
and the repo, not a naming ambiguity like Findings 1–2 — the collection literally does not
exist yet. I did not invent one. `brief-authoring`'s SKILL.md names this drift explicitly so a
brief that targets "newsletter issue" surfaces the gap immediately rather than silently
resolving to nothing. **This is the one finding I'd flag for a ruling if CHARTER B or C's work
depends on that collection existing** — I did not file a RULING-REQUESTED for it because
nothing in charter A's own scope needed the collection to exist; CHARTER A's DoD is met without
it. Naming it here so the stream that DOES need it (likely content-tools or content-agents)
finds this rather than re-discovering it.

**Confirmed as charter assumed, no drift:** `content/courses/<course>/lessons/`,
`content/articles/`, and `content/notes` all exist exactly as named. The content-lint tool's
real CLI (`node scripts/content-lint/index.mjs [--all|--staged|paths...] [--json]
[--min-score=N]`, wired at `Makefile:452-453` as `make lint-content`) matches the charter's
description. Score bands: per-pack floor (`full: 70, light: 50, frontmatter: 40, lesson: 55`),
publish target 90 per directive §6 — confirmed by *running* the tool against
`content/articles/the-content-kit.md --json`, not by reading source alone (score 93, floor 70,
`ok: true`, one non-blocking `nextAction`). The three dimensions the directive's s0 claims
(presentation/richness/SEO) are actually six in the live scorer:
`seo, structure, richness, media, engagement, craft` — the directive's "presentation/richness/
SEO" is a coarser gloss over six real weighted dimensions (`SCORE_WEIGHTS` in `config.mjs`);
`seo-craft`'s SKILL.md documents the real six, not the directive's three-word gloss.
`content/articles/the-content-kit.md` is confirmed as the real `content-kit` canon source and
matches `KIT_REF` in `config.mjs:84` byte-for-byte.

## 2 — The six skills, one line each

All at `.claude/skills/<name>/SKILL.md` in `profrod-site`, each a pointer (no restated doctrine
beyond a working-memory summary), each with `name`/`description` frontmatter plus a `> **Teaches
CLAUDE.md Rev 17 · canon source: <path>...**` header:
1. `rod-register` → `projects/profrod-site/ruling/RULING-007-copy-register-university-frame.md`
   §2–3 (Finding 1 above baked in).
2. `content-kit` → `content/articles/the-content-kit.md` (= `KIT_REF`), the eleven/twelve-block
   table, paste-ready-skeleton pointer.
3. `first-party-specificity` → directive §4's six clauses (a)–(f), the refusal-rule
   cross-reference, banned list.
4. `seo-craft` → directive §5's intent + the live `SEO`/`SCORE_WEIGHTS` constants and
   per-pack scoring formulas, read from `config.mjs`/`score.mjs` and confirmed by execution.
5. `brief-authoring` → directive §3's fields verbatim, the refusal rule, the Finding 3
   newsletter-collection gap named explicitly, `brief-lint` named as not-yet-built (CHARTER B).
6. `content-lint-loop` → the live CLI, the real JSON shape (confirmed by running the tool),
   `findings` vs `nextActions` as two distinct arrays, floor-vs-90-target distinction,
   metric-gaming ban.

## 3 — The fixture read-through (charter s3's DoD line)

Fixture: `content/articles/the-content-kit.md` (real content, not invented — it predates the
directive by three days, so no `.brief.md` sidecar exists for it; noted as expected, not a
defect, when applying `brief-authoring`). Ran the live linter against it (`--json`, reproduced
above) and read each of the six skills against it adversarially:

- **rod-register**: voice checks clean (sincere/plain/declarative, no hype vocabulary, no
  fabricated numbers as literal claims)... **except one thing the read-through actually caught**:
  the piece's own prose claims "eleven content blocks," but `KNOWN_DIRECTIVES` in
  `config.mjs` has **twelve** entries (`subscribe` and `embed` are real directives the page
  never demonstrates or counts). This is a defect in the fixture content itself, not in my
  skill — but it's the kind of catch the skill set exists to produce, so I'm recording it here
  rather than quietly noting it and moving on. Not in my scope to fix (content edits are
  CHARTER C/operator territory), so I'm not touching the file — Chesterton's-fence /
  circle-of-control: recorded, not fixed.
- **content-kit**: table checks out against the page's own structure; the skill's "10
  demonstrated, subscribe/embed absent" line is what let me notice the eleven-vs-twelve gap
  above in the first place.
- **first-party-specificity**: reasonable fit for a documentation-genre piece, not a thesis
  article — clauses (a)/(b)/(e) apply loosely and pass; (d) lineage is not applicable (house
  doc, no external ideas used). Flagged in the skill itself that this checklist is calibrated
  for argued pieces, not reference docs, so a future reader doesn't force-fit it.
- **seo-craft**: title 47 chars (ideal 30–70), excerpt 187 chars (ideal 120–200) — both inside
  ideal band, consistent with the live `seo: 90` sub-score.
  **content-lint-loop**: `ok: true`, `score: 93`, `floor: 70`, `findings: []`, one non-blocking
  `nextAction` — demonstrates the floor/target distinction and the findings/nextActions split
  the skill teaches, using real tool output rather than a hypothetical.
- **brief-authoring**: correctly does not fire retroactively on a pre-directive fixture; noted
  in-skill.

## 4 — What this charter does NOT cover (per charter s2, restated so it isn't silently assumed done)

Per-target skills (article-authoring, lesson-authoring, note-authoring, issue-authoring) and
per-source skills (deck-to-lessons, transcript-to-piece, third-party-to-commentary,
exhaust-to-receipt) are **not built** by this charter and I did not judge them necessary before
CHARTER C's fixture-piece pipeline could run — CHARTER A's own DoD (six cross-cutting pointer
skills + fixture read-through) is satisfiable without them. Not proposing a CHARTER A2; no
finding here beyond what's already in §1.

## 5 — Scope discipline: other streams' work observed, untouched

`git status --short` in `profrod-site` shows untracked work from parallel streams —
`.claude/agents/{content-author,content-editor,source-intake}.md` (CHARTER C /
`content-agents`) and `scripts/content-tools/` (CHARTER B / `content-tools`). **Not touched,
not staged, not committed** — outside this charter's scope (circle of control). Named here only
so Master sees the fleet's parallel state reflected accurately, not because I did anything with
them.

## 6 — Commit discipline

Per the spawn message's explicit instruction and my own read of CLAUDE.md §4/§15: I do **not**
commit to `profrod-site`'s `main` — the six skill files are left **applied, uncommitted** in the
`profrod-site` working tree for Master's review. This SOW itself (the org-repo report) is
committed by explicit pathspec in the block below. `restaufwand: 0` and `done_when` MET this
rev — charter A's DoD is satisfied; `status: CLOSEOUT` is the correct terminal state per §5's
terminal-state rule (relieved by having met the charter's own DoD, no open ruling-request to
cite).

## 7 — Channel audit (mandatory on closeout)

All decisions and findings this session are filed in this SOW: **yes**. No chat-only decision,
no un-filed ruling-request. Three findings (RULING-007 project-scope resolution, no-ROD.md,
missing newsletter/issue collection) are all recorded in §1 above, not left in transcript.

## 8 — Resume pointer, if a fresh Claude picks this stream back up

Charter A is closed. If re-opened: re-verify `zeo --inbox content-skills` first (none open as of
this rev); re-read the six SKILL.md files for staleness if `CLAUDE.md` has moved past Rev 17 or
if `RULING-007`/the directive gets an APPEND amendment (`rod-register` and
`first-party-specificity` are the two most exposed to upstream doctrine drift). The Finding 3
newsletter/issue collection gap is the one loose thread most likely to matter to a sibling
stream (`content-tools` or `content-agents`) — point them at this SOW's §1 rather than
re-deriving it.

— content-skills, 2026-08-16
