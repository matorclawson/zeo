---
ruling: 057
title: "Adopt the operator-supplied avoid-ai-writing skill verbatim; charter its linter as a new content-tools rule pack feeding the craft dimension"
authority: master
scope: program:content-authoring
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/master/MASTER-SOW-14-triage-and-avoid-ai-writing-charter.md (master#14 — filed same session, before this ruling, landing_commit self)
created: 2026-08-17
updated: 2026-10-08
landing_commit: self
binds: [content-skills, content-tools, master]
genre: ruling
conformance: "content-skills's next filing carries .claude/skills/avoid-ai-writing/SKILL.md byte-identical to the operator-supplied text, and content-tools's next filing carries scripts/content-tools/ai-writing-lint.mjs wired into scripts/content-lint/rules/ with fixtures passing"
---

# RULING-057 — the avoid-ai-writing skill and its linter

## 0 — THE ASK, AS GIVEN

The operator supplied a complete, versioned skill (`avoid-ai-writing`, v3.25.0, MIT,
`agentskills.io` SKILL.md format) and asked for three things: (1) it is kept **exactly as
provided** and lands in `.claude/`; (2) a **linter** is built from its rules; (3) the linter
runs in **pre-commit** across **all content collections**, produces a **quality score**, and
emits **recommendations an LLM can act on to rewrite**.

This ruling exists because "build a linter from a skill" is an architecture decision, not a
mechanical one — the property already has a scored content linter with defined dimensions,
floors, and a pre-commit wire, and a second, uncoordinated linter would fork the pipeline the
operator's own directive (`ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md`, s0)
built specifically to avoid: *"the linter grades presentation, richness and SEO... that is
harness engineering."* AI-writing detection is one more grading concern on the same pieces the
existing tool already grades. Two competing scorers on one file is the failure this ruling
forecloses.

## 1 — GROUND READ THIS SESSION

- `scripts/content-lint/` (index.mjs, lint-file.mjs, config.mjs, score.mjs, rules/{schema,
  directives,seo,richness}.mjs) — the live scored linter, six weighted dimensions
  (`seo .20 structure .15 richness .25 media .15 engagement .15 craft .10`), must-pass
  `rules/` findings plus a separate `nextActions` advisory list, wired at
  `Makefile:452-453` (`make lint-content`) and `.husky/pre-commit` (`--staged`, exit-code
  gated).
- `scripts/content-tools/specificity-check.mjs` — the existing precedent for exactly this
  shape of problem: a heuristic prose-quality scorer, **WARN-only**, `ok` always `true`,
  never gates a commit, explicitly designed (directive s8) to "feed the linter's craft
  dimension **when stable**" only after being **A/A-diagnosed against pieces the operator has
  already judged** — a diagnosis explicitly out of its charter's scope at build time.
- `ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` s6/s8/s11 — CHARTER A
  (`content-skills`, skills on disk) and CHARTER B (`content-tools`, deterministic tools
  beside `content-lint`) are the exact two lanes this ask splits across; both streams are
  ACTIVE with an available next `n` (`content-skills` n:3, `content-tools` n:3 — confirmed
  `zeo --locate` this session), so this work extends open streams rather than opening new
  ones.
- `.claude/skills/rod-register/SKILL.md`, `.claude/skills/content-lint-loop/SKILL.md` — the
  house SKILL.md convention: `name`/`description` frontmatter, a dated "Teaches CLAUDE.md Rev
  N" pointer header, canon-source citation, pointer-not-restatement.
- The operator-supplied skill text itself: it is a **complete, versioned, third-party-licensed
  artifact** (MIT, `agentskills.io` spec 1.0), not house-authored prose. It does not carry this
  org's Rev-teaching header and MUST NOT be made to — see s3.

## 2 — THE RULING

**(a) The skill lands byte-verbatim.** `profrod-site/.claude/skills/avoid-ai-writing/SKILL.md`
receives the operator's text with **zero edits** — no added Rev header, no house-style
wrapper, no re-flowing. The operator's instruction ("keep the skill exactly as it is") is
absolute and overrides the house SKILL.md convention (s1) for this one file. `content-skills`
places it; no other stream edits its body ever. Provenance (that it is operator-supplied,
version-pinned, and why it carries no Rev header) is recorded in the placing SOW's ledger, not
inside the skill file.

**(b) The linter is a NEW RULE PACK inside the existing `content-lint` tool, not a second
tool and not a second pre-commit step.** `content-tools` builds
`scripts/content-tools/ai-writing-lint.mjs` as the **detection engine** (the deterministic
subset of the skill's catalog — em-dash rate, banned-word tiers, template phrases, structural
uniformity, the mechanically checkable rules) and wires it as a new entry in
`scripts/content-lint/rules/` (a fifth pack beside schema/directives/seo/richness) OR as the
`craft` dimension's new sub-score — **`content-tools`'s own recon decides which, and states
its reasoning in the SOW**, because both are legal under this ruling and the codebase, read
this session, does not yet show which fits without touching `score.mjs`'s weight math.
**What is NOT permitted:** a standalone CLI invoked as a second pre-commit hook. One
scored linter, one JSON shape, one pre-commit step — `lint-content.mjs --staged` — same as
today. This is the s0 thesis: two scorers on the same file is the fork this ruling exists to
close.

**(c) The skill's non-deterministic judgment calls do not become linter rules.** The skill
itself draws this line repeatedly and explicitly (its own "detect vs rewrite" mode split,
its "judgment-only, deliberately" callouts on e.g. narrated candor, its context-profile
strictness table). `ai-writing-lint.mjs` implements the **regex/structural/lexical rules**
the skill itself marks as mechanically checkable (word tables, em-dash rate, hashtag count,
title-case headings, placeholder leaks, tier-1/2/3 word density) and **explicitly skips**
rules the skill itself says need a reader's judgment (narrated candor, aphorism formulas,
paragraph-reshuffle immunity, treadmill effect). A rule the skill calls judgment-only that
ships as a hard-coded regex is a linter that lies about its own precision — do not build one.

**(d) Score integration follows the `specificity-check` precedent exactly: WARN-first,
gate-after-diagnosis.** On first landing, `ai-writing-lint`'s findings surface as
`nextActions` (the mechanism the operator asked for — "recommendations such that an LLM
writing a text can proceed and rephrase and rewrite" is *already the `nextActions` contract*,
see `score.mjs`) and as a new **AI-ism sub-score inside `craft`**, but **`ok`/the pre-commit
exit code is NOT gated on it in this landing.** It becomes gate-eligible only after
`content-tools` (or a follow-on SOW) A/A-diagnoses it against pieces the operator has already
judged clean vs. AI-sounding — same bar `specificity-check` was held to, applied consistently
rather than invented fresh for this tool. **Ungated does not mean unscored or unreported**:
the quality score and recommendations render on every run starting at first landing; only the
commit-blocking exit code is deferred.

**(e) Collections.** "Applies to all our content collections" means every collection
`scripts/content-lint/collections.mjs` already classifies (`content/articles`, `notes`,
`courses/*/lessons`, `stack`, `videos`, `workflows`) at whatever pack (full/light/frontmatter)
that classifier already assigns each — `content-tools` does not invent a new classification
axis; it rides the existing one.

## 3 — WHY (b) OVER A STANDALONE LINTER, STATED SO IT IS NOT RE-LITIGATED

A future stream will be tempted to "just build the linter the skill describes" as its own
CLI, because the skill is self-contained and reads like a spec for one. Three grounds against:

1. **The directive already fenced this exact move.** s0's thesis is that the org's content
   pipeline is itself harness engineering and forking the scorer is the failure mode it
   names for itself. `specificity-check` was built as a *feed* into `craft`, not a rival
   scorer, for the same reason.
2. **Two pre-commit content gates race and desync.** Different file lists (staged vs. all),
   different floors, different JSON shapes — the operator now has two dashboards to reconcile
   instead of one loop to run.
3. **The skill's own `--style` layer already models "compose, don't replace."** Its own
   text (house-style section) states the narrowest-wins composition rule across voice /
   context / mechanics axes. The same instinct applies one level up: this skill's rules
   compose into the existing scorer rather than replacing it.

## 4 — WHAT THIS RULING DOES NOT DECIDE

- Whether the AI-ism sub-score becomes its own seventh scorecard dimension (requiring a
  `SCORE_WEIGHTS` rebalance) or folds into `craft` unweighted-differently — left to
  `content-tools`'s recon per s2(b).
- The exact gate threshold once A/A-diagnosis runs — that is a follow-on ruling once data
  exists, not a number invented today.
- Any edit to the skill's own content, ever — s2(a) forecloses this permanently absent a new
  operator-supplied version.
- Whether `voice`/`context` profile flags are exposed as linter CLI flags or fixed at
  `blog`/`docs` defaults per collection — `content-tools`'s build decision, not gated here.

## 5 — EXECUTION ORDER

`content-skills` files the skill placement first (small, no dependency). `content-tools`
builds the linter rule pack, wired and fixture-tested, citing this ruling. Both are spawned
in parallel — neither blocks the other; the linter's rule pack does not need the skill file
to exist at runtime (the rules are re-derived into code, not `require()`'d from the markdown),
though `content-tools` should cite the landed skill path once `content-skills` ships it.

**Channel audit:** this ruling is filed in `ruling/`, not asserted in chat. The two spawn
charters are filed as the next SOW in each stream's own chain, per RULING-004's genre
separation — this file BINDS, the charters RECORD the assignment.

— Master (profrod-site), 2026-08-17
