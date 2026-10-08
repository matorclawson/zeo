---
sow: content-skills
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: 7c71d2bda449d467c3ff4c182106347d58d83085
last_head_work_repo: ec7e5e244e0078902feda66ce21cf94531e6d613
issue_first: true
done_when: "profrod-site's .claude/skills/avoid-ai-writing/SKILL.md exists, diffs empty against the Master-staged source-of-truth, and make verify passes — MET this rev"
restaufwand: 0
ledger:
  - claim: avoid-ai-writing-skill-landed-byte-verbatim-per-ruling-057-2a
    state: SHIPPED
    commit: "profrod-site@f066001"
    check: "diff /Users/rodbot/code/profrodai/org/tmp/avoid-ai-writing-SKILL-source-of-truth.md /Users/rodbot/code/profrodai/profrod-site/.claude/skills/avoid-ai-writing/SKILL.md -> empty, exit 0. wc -l both -> 813/813. grep -c '—' both -> 144/144. grep -n 'Curly quotation' -A1 on destination shows real curly quotes (U+201C/U+201D/U+2018/U+2019) and real guillemets/German quotes, not straight-quote or empty-string corruption. tail -3 on destination matches the source's final sentence (no truncation). All five checks run this session against the actual destination file, not assumed from the copy operation succeeding."
    gate: "raw filesystem cp (not a re-write), verified by diff — the copy operation itself proves nothing; the diff is the check"
  - claim: rev-header-exception-is-permanent-and-recorded-so-a-future-claude-does-not-fix-it
    state: SHIPPED
    commit: "profrodai/org@self (this SOW's own filing)"
    check: "none — this is a provenance/documentation claim, not a behavioral one. The check IS this ledger entry and the prose below: RULING-057 §2(a) states the operator's instruction to keep the skill exactly as given overrides house SKILL.md convention for this ONE file, permanently, absent a new operator-supplied version. avoid-ai-writing/SKILL.md carries no Rev-teaching header, no canon-source pointer, and no house-style wrapper by design — this is the record a future reader (Claude or Master) consults before 'fixing' the omission."
    gate: "none — documentation of a standing exception, not a runnable behavior"
  - claim: repo-gate-unaffected-by-new-skill-file
    state: SHIPPED
    commit: "profrod-site@f066001 (the commit landing the new file; make verify was run against the tree just before this commit, with only the new file as delta — no other code changed by this stream)"
    check: "make verify, run in full this session from /Users/rodbot/code/profrodai/profrod-site -> exit 0, ends '✓ verify complete — safe to deploy'. All 9 stages passed: gates, lint, typecheck, test, build (166 pages), discovery, client-deps, js-budget, content-ready. git status --short before the run showed only '?? .claude/skills/avoid-ai-writing/' as the delta — confirms the gate ran against a tree whose only change was the new skill file."
    gate: "make verify"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: content-skills] [TO: MASTER (profrod-site)] -->

# SOW-3: the avoid-ai-writing skill landed byte-verbatim, per RULING-057 §2(a)

Rev a. Places `.claude/skills/avoid-ai-writing/SKILL.md` in `profrod-site`, sourced from
Master's verified-byte-accurate staging copy, verified independently by this stream via `diff`,
and records the file's permanent exception from the house SKILL.md Rev-teaching-header
convention.

## 0 — Boot and orientation (RULING-206 AGENT model)

`zeo --locate content-skills` and `zeo --inbox content-skills` run from inside `profrodai/org`
this session: chain dir confirmed, next `n: 3` supersedes `2` (matches the spawn message —
verified, not trusted), zero open ruling-requests in inbox. `roles/BOOT-LITTLE-CLAUDE.md` exists
at the expected path this session (SOW-2's filename-drift finding against `BOOT-SUBAGENT.md` no
longer applies — the file has been re-synced under its canonical name since), read in full, along
with `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` and `roles/TOOL-RUNBOOK.md`. `claude-md/CLAUDE.md`
read in full. Boot Block 1 run in `profrod-site`: clean tree, `main` at `ec7e5e2`, matching the
spawn message's git-status snapshot exactly.

Read `RULING-057` (the governing ruling, in full) and skimmed `MASTER-SOW-14` for context, per the
spawn message's explicit instruction, before touching anything.

## 1 — What RULING-057 §2(a) requires, and why this SOW does exactly one thing

The operator supplied a complete, versioned, third-party-licensed skill (MIT, `agentskills.io`
format, v3.25.0) and RULING-057 §2(a) is absolute: it lands with **zero edits** — no Rev header,
no house-style wrapper, no re-flowing — because the operator's instruction to "keep the skill
exactly as it is" overrides the house convention for this one file. Master's ledger claim in
`MASTER-SOW-14` records the Master-side staging and verification (curly-quote/guillemet
transcription-artifact fix, em-dash count, line count, no truncation) at
`/Users/rodbot/code/profrodai/org/tmp/avoid-ai-writing-SKILL-source-of-truth.md`. This stream's
job per RULING-057 §5 ("`content-skills` files the skill placement first") is the placement and
its own independent verification — not re-deriving Master's transcription fix, not trusting
Master's claim unverified.

## 2 — What shipped

1. **Directory + raw copy.** `mkdir -p .claude/skills/avoid-ai-writing` then a plain filesystem
   `cp` (not a re-write, not a re-type — the only operation guaranteed not to introduce a second
   transcription error) from the staging path to
   `profrod-site/.claude/skills/avoid-ai-writing/SKILL.md`.
2. **Independent verification, this session, against the actual destination bytes** (not
   inferred from the `cp` exit code):
   - `diff <source> <destination>` → **empty, exit 0**.
   - `wc -l` both → **813 / 813**, matching.
   - `grep -c "—"` both → **144 / 144**, matching.
   - `grep -n "Curly quotation" -A1` on the destination → line 75 reads
     `(" " ' ')` with real curly-quote codepoints and `(French « », German „ ")` with real
     guillemets/German quote marks — not the straight-quote/empty-`""` corruption Master's
     ledger describes catching in the original transcription.
   - `head -15` on the destination confirms frontmatter intact: `name: avoid-ai-writing`,
     `description:` (the full "remove AI-isms" trigger text), `version: 3.25.0`, `license: MIT`,
     `compatibility:`, `metadata:` block with `agentskills_spec: "1.0"`.
   - `tail -3` on the destination ends on the same final sentence Master's staging file ends on
     (the `isatimur/de-slop` attribution and "the difference is provenance" closing line) — no
     truncation.
   All five checks are recorded verbatim in this SOW's `ledger[0].check` field, not just asserted
   in prose.
3. **Sibling-convention confirmation, read-only.** Read
   `.claude/skills/content-lint-loop/SKILL.md` in full (20 lines) **only** to confirm the
   directory/file naming convention this repo's skills follow
   (`.claude/skills/<name>/SKILL.md`, `name:`/`description:` frontmatter) — confirmed the new
   file matches that shape for `name:`/`description:`, and confirmed by contrast that
   `content-lint-loop` carries the "Teaches CLAUDE.md Rev 17 · canon source: ..." header pattern
   that RULING-057 §2(a) forbids adding to `avoid-ai-writing`. Not used as a content template;
   `avoid-ai-writing`'s body is untouched operator text.
4. **Gate.** `make verify` run in full from `profrod-site` (the Makefile's mandated gate target,
   confirmed via `make help` listing at `Makefile:141`: "gates + lint + typecheck + test + build +
   discovery + content-ready"). `git status --short` immediately before the run showed only
   `?? .claude/skills/avoid-ai-writing/` as the tree's delta, so the gate ran against a tree whose
   only change was the new skill file — not a stale or dirty base. Full run: 9/9 stages green,
   166 pages built, ends `✓ verify complete — safe to deploy`. A new file under `.claude/skills/`
   is outside the content/build pipeline's inputs and, as expected, changed nothing mechanically —
   verified rather than assumed.

## 3 — The permanent Rev-header exception (so a future Claude doesn't "fix" it)

`profrod-site/.claude/skills/avoid-ai-writing/SKILL.md` is a **standing, permanent exception**
to this repo's house SKILL.md convention (the `> **Teaches CLAUDE.md Rev N · canon source: ...**`
header every other skill in `.claude/skills/*/SKILL.md` carries). Per RULING-057 §2(a): this file
receives **zero edits, ever**, absent a new operator-supplied version of the skill itself. It does
not get a Rev-teaching header, a canon-source pointer, or any house-style wrapper — those would
themselves be edits, which the ruling forecloses. `content-skills` places it; no other stream
edits its body ever (RULING-057 §2(a)'s own language). Provenance — that it is operator-supplied,
version-pinned (v3.25.0, MIT), and why it carries no Rev header — lives in this SOW's ledger, not
inside the skill file itself, exactly as the ruling specifies ("Provenance ... is recorded in the
placing SOW's ledger, not inside the skill file").

**A future Claude (or Master) reading `.claude/skills/avoid-ai-writing/SKILL.md` and noticing it
lacks the header every sibling skill has should NOT add one.** That is the one thing this ledger
entry exists to prevent.

## 4 — Discipline notes

- **Did not touch** `.claude/skills/rod-register/`, `.claude/skills/content-lint-loop/`, or any
  other existing skill — confirmed by `git status --short` showing only the new directory as a
  delta, both before and after this session's work.
- **No new dependency** — this was a filesystem copy of a markdown file; nothing installed,
  nothing added to any lockfile.
- **Did not silently "fix" anything.** The one thing this stream was told to escalate rather than
  improvise on — any discrepancy in the staging file's `wc -l`/em-dash count/diff — did not occur;
  all five verification checks passed clean on first run. Had any of them failed, per the spawn
  message's explicit instruction this SOW would carry `status: RULING-REQUESTED` naming the
  discrepancy, not a silent repair.

## 5 — Commit discipline (two repos, two commits, explicit pathspec, flat messages)

Per the spawn message: this stream's `work_worktree` (`profrod-site`) sits on `branch: main`
directly, per this stream's own identity block and consistent with the pattern the spawn message
cites from `CONTENT-TOOLS-SOW-1`. Per CLAUDE.md §4 "Never push without Master" and the spawn
message's explicit instruction: **commit locally in both repos, do NOT push.** Master runs the
merge ritual.

- `profrod-site`: `git add .claude/skills/avoid-ai-writing/SKILL.md` then commit by explicit
  pathspec, flat message (no parens/arrows/`!`/nested quotes per §COMMIT-MSG-HAZARD).
- `profrodai/org`: this SOW file, added and committed by explicit pathspec, same message
  discipline.

`profrod-site` commit: `f066001` — "Add avoid-ai-writing skill byte-verbatim per RULING-057",
1 file changed, 813 insertions, `create mode 100644 .claude/skills/avoid-ai-writing/SKILL.md`.
`profrodai/org` commit for this SOW itself: recorded in the git log immediately after filing,
reported to Master in this session's final message. Neither repo was pushed — both stay local
pending Master's merge ritual.

## 6 — Channel audit (mandatory on closeout)

All decisions and findings this session are filed in this SOW: **yes.** No chat-only decision, no
un-filed ruling-request — none was needed; all five verification checks passed and nothing
required escalation. `status: CLOSEOUT` is correct per the terminal-state rule: RULING-057 §2(a)'s
DoD for this stream's half of the work is met this rev, `restaufwand: 0`, no open ruling-request
to cite.

## 7 — Resume pointer, if a fresh Claude picks this stream back up

`content-skills` has now placed both this and the six skills from SOW-2. If re-opened: re-verify
`zeo --inbox content-skills` first. `avoid-ai-writing/SKILL.md` is a **standing exception file** —
see §3 above before touching it. `content-tools`'s parallel half of RULING-057 (the
`ai-writing-lint.mjs` rule pack) is a sibling stream's work, not this stream's — RULING-057 §5
states neither blocks the other.

— content-skills, 2026-08-17
