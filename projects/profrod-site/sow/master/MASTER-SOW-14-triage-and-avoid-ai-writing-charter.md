---
sow: master
project: profrod-site
rev: a
n: 14
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 13
lifecycle: DESIGN-MEMO
requested_by: "operator: 2026-08-17, session start — supplied the avoid-ai-writing skill verbatim and asked for a linter + pre-commit wiring across all content collections"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
issue_first: true
status: PROGRESS
resolved_by: "ruling: RULING-057"
done_when: "RULING-057 filed and self-linted; MASTER-SOW-15 (content-skills n:3) and the content-tools charter rev exist naming the split ruled here; both streams spawned"
restaufwand: 2
ledger:
  - claim: three-board-open-questions-triaged-oldest-first-all-are-stale-false-positives-not-live-rulings-owed
    state: FINDING
    commit: "n/a — read-only triage, this session"
    check: "zeo --triage . reported NEEDS MASTER on build SOW-16 (2026-08-05), copy SOW-5 (2026-08-07), motion-elements SOW-4 (2026-07-29). Each read to EOF and cross-checked: motion-elements SOW-4's fork was answered by RULING-045 s5 and received via MOTION-ELEMENTS-SOW-23 (status SHIPPED, resolved_by: 'ruling: RULING-045', its own body states the board keeps showing it OPEN because RULING-045's requested_by named only BUILD-SOW-9). build SOW-16's two-axes question was answered by the same RULING-045 and received via BUILD-SOW-35 ('receipt for ruling-045 - the two axes question', current build stream tail is SOW-35 status SHIPPED per board). copy SOW-5's Rasa-credential fork was answered by RULING-038 and received via COPY-SOW-7 (status HELD, resolved_by: 'ruling: RULING-038'), with a further RULING-045 receipt at COPY-SOW-11; COPY-SOW-7's own prose names the exact defect: 'COPY-SOW-5's row will keep showing OPEN in [the board] even though it's answered'. All three are a single recurring board limitation (citation-matching on requested_by, not a content defect) already self-diagnosed by the streams that hit it. No ruling is owed on any of the three; none escalated further this session."
    gate: "direct read of all three cited SOWs plus RULING-045 and RULING-038 to the relevant section, this session; cross-checked via grep for resolved_by/receipt filenames rather than trusting the board row"
  - claim: dark-pre-schema-items-are-unrelated-migration-debt-not-urgent
    state: FINDING
    commit: "n/a — read-only, this session"
    check: "zeo --triage . DARK bucket named profrod-site/corpus-cartography (1 file: a CHARTER, pre-schema) and profrodai-website/baseline (1 file: a README). Neither is a NEEDS MASTER row: DARK is the migration burn-down meter, not an escalation queue (TOOL-RUNBOOK.md). Noted, not chased this session — orthogonal to the operator's ask."
    gate: "zeo --triage output read directly, both dirs opened to confirm file count and genre"
  - claim: the-ask-maps-onto-two-already-open-streams-not-a-new-stream
    state: FINDING
    commit: "n/a — read-only recon, this session"
    check: "zeo --locate content-skills -> tail SOW-2 status CLOSEOUT, next n:3. zeo --locate content-tools -> tail SOW-2 status SHIPPED, next n:3. Both streams were chartered by CONTENT-SKILLS-SOW-1/CONTENT-TOOLS-SOW-1 against ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md CHARTER A/B, which already split exactly this kind of work: A places skills under .claude/skills/, B builds deterministic tools under scripts/content-tools/ beside the existing scripts/content-lint/. The operator's ask (skill placement + a linter + pre-commit wiring + a scored quality output with LLM-actionable recommendations) is a direct instance of both charters' scope, not a new concern. Read scripts/content-tools/specificity-check.mjs in full: it is the live precedent for 'a heuristic prose-quality scorer, WARN-only, designed to feed the linter craft dimension when stable, gate-eligible only after A/A-diagnosis against operator-judged pieces' - the exact posture this ruling adopts for the new tool rather than inventing a fresh one."
    gate: "zeo --locate content-skills . and zeo --locate content-tools . run directly this session; scripts/content-tools/specificity-check.mjs and ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md read in full before the ruling below was drafted"
  - claim: ruling-057-filed-binding-both-streams-to-a-single-pipeline-not-a-second-linter
    state: SHIPPED
    commit: "profrodai/org@self"
    check: "projects/profrod-site/ruling/RULING-057-avoid-ai-writing-skill-and-linter-charter.md exists, status: ACTIVE, landing_commit: self, requested_by names this file by path, self-linted before filing (zeo <path> exit 0). Body rules: (a) skill lands byte-verbatim under content-skills, no Rev header, no edits, ever; (b) the linter is a new rule pack INSIDE scripts/content-lint/, not a second CLI and not a second pre-commit step - content-tools's own recon decides rule-pack-vs-craft-subscore and states why; (c) only the skill's own mechanically-checkable rules become linter code, its self-declared judgment-only patterns (narrated candor, aphorism formulas, paragraph-reshuffle immunity, treadmill effect) do NOT; (d) WARN-first posture identical to specificity-check's precedent - nextActions and a craft sub-score render from first landing, the commit-blocking exit code is deferred until A/A-diagnosis; (e) applies to every collection scripts/content-lint/collections.mjs already classifies, no new classification axis invented."
    gate: "zeo projects/profrod-site/ruling/RULING-057-avoid-ai-writing-skill-and-linter-charter.md (self-lint, run before this claim is written)"
---

# MASTER SOW-14 — triage close-out, and the ruling opening the avoid-ai-writing work

**Created:** 2026-08-17 · **Status:** `PROGRESS` · **Execution model: AGENT** (RULING-206;
this session runs its own commands under `--permission-mode acceptEdits`, no paste relay).

## 0 — BOOT

Boot Block 1 run, board regenerated (`zeo --board .` → `main @0d4c0f6`, clean before this
session's own writes, 13 streams / 3 projects / 3 open questions / 21 ruled-but-maybe-unread /
2 ungraded — all figures read off disk this session, not carried from memory).

## 1 — FIRST ACT PER BOOT-MASTER §10: TRIAGE TO EOF, OLDEST FIRST

Three "NEEDS MASTER" rows, read to EOF in date order (motion-elements SOW-4 07-29 → build
SOW-16 08-05 → copy SOW-5 08-07) before any new work began, per §0's rule that a Master's
first act is the board, not the day's assigned task. **All three are stale board rows, not
live rulings owed** — ledger claim 1 has the full receipt chain. This is a `zeo --inbox`
citation-matching gap (a `requested_by` naming one SOW when a ruling's body answers several),
not a content or process defect, and each affected stream already self-diagnosed it in its own
filed prose. No action taken beyond recording it here; re-raising the board tool's
citation-matching gap is a separate, smaller finding for whoever owns `zeo` next, not this
session's to fix mid-task.

## 2 — THE OPERATOR'S ASK

Supplied verbatim: the `avoid-ai-writing` skill (v3.25.0, MIT, `agentskills.io` format,
~1000 lines of AI-writing-pattern catalog, detect/rewrite/edit modes, voice and context
profiles, a house-style composition layer). Three requirements: kept exactly as given, lands
in `.claude/`; a linter built from its rules; the linter in pre-commit, scoring every content
collection, with recommendations an LLM can act on to rewrite.

**Recon before charter (ledger claim 3):** this is not a new concern. It is CHARTER A/B of
the standing content-authoring directive, extended by one more skill and one more tool, on
two streams that are open and idle at exactly the right `n`. `specificity-check.mjs` is a
close enough precedent — same problem shape (heuristic prose scoring feeding the existing
`craft` dimension), same org that already worked out the WARN-first-then-diagnose posture —
that inventing a new posture here would be re-deriving a solved problem.

## 3 — THE RULING

`RULING-057` (`projects/profrod-site/ruling/`) is filed this session, binding
`content-skills`, `content-tools`, and `master`. Full argument in the ruling body; summary:
skill verbatim, linter as one more rule pack inside the existing scorer (never a second
pre-commit gate), the skill's own judgment-only rules stay judgment-only (not mis-coded as
regexes), WARN-first with score+recommendations live from day one, gate deferred to
A/A-diagnosis. Self-linted before filing.

## 4 — EXECUTION, SPAWNED THIS SESSION

Per RULING-206: **I spawn, I do not execute.** Two `zeo-stream` agents follow this filing,
each with its own stream id and citing `RULING-057`:

- **`content-skills` (next n:3):** place `.claude/skills/avoid-ai-writing/SKILL.md`
  byte-identical to the operator's text.
- **`content-tools` (next n:3):** build `ai-writing-lint.mjs`, decide and record the
  rule-pack-vs-craft-subscore question RULING-057 §4 leaves open, wire it, fixture it, and
  file the SOW recording what shipped.

## CHANNEL AUDIT

All decisions, the triage disposition, and the ruling-request this session are filed here and
in `RULING-057`, not asserted in chat.

**Blocks this rev:** triage read (read-only), `RULING-057` filed and self-linted, this SOW
filed and self-linted, then spawn.

— Master (profrod-site), 2026-08-17, AGENT execution model
