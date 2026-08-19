---
ruling: "302"
title: "The zero-employee-Master-relayed agent-alignment proposal (agent-alignment-SOW-1)
  ACCEPTED IN FULL, per item, after Master's own independent re-verification of every
  checkable claim: a new thin root CLAUDE.md that imports AGENTS.md rather than duplicating
  it, hygiene fixes to all three .claude/agents/*.md seat docs including a real correctness
  bug (the trunk-guard permissions section is stale against check-trunk-guard.sh's actual
  2026-08-16 behavior), five smaller doc/Makefile fixes, and two new skills built the same
  way render-episode was -- chartered as a new stream, agent-alignment, to implement"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "agent-alignment#1"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [agent-alignment]
binds-class: stream
conformance: "agent-alignment's first SOW exists, carries a done_when matching this
  ruling's s1 item list, and cites this ruling"
genre: ruling
---

# RULING-302 — the agent-alignment proposal, accepted and chartered

## 0 — provenance and why this is a ruling, not a SOW-level answer

`agent-alignment-SOW-1` is a cross-session peer relay: the operator asked
zero-employee's Master to proactively audit ducktyper for agentic/doctrine
gaps and relay findings as a SOW rather than only report in its own session
(per that Master's own citation of the operator's live instruction). This is
the correct channel — a ruling this asking party never receives is a
decision in a drawer, and the peer explicitly filed rather than only
messaged. Because this proposal touches ducktyper's own governance surface
(a new CLAUDE.md, all three seat docs, permission-relevant doctrine text),
it is ruled on formally rather than answered as a scope-interpretation SOW.

## 1 — independent re-verification (Master's own read, not trusted from the relay)

The peer's SOW itself models the right discipline (a 4-angle investigation,
adversarial re-verification, one finding's causal mechanism caught wrong and
corrected mid-pipeline, two highest-stakes claims independently re-checked a
third time before filing) — and named plainly that ducktyper's own Master
should still verify before ruling, not take the relay on faith. Every
checkable claim below was independently re-verified this session, against
real bytes, before this ruling:

- **No `CLAUDE.md`, no `claude-md/` anywhere in ducktyper** — confirmed,
  `find . -maxdepth 1 -iname CLAUDE.md` and a repo-wide `find -iname
  claude-md` both empty.
- **All three `.claude/agents/*.md` open with a dangling `@claude-md/
  CLAUDE.md` import** — confirmed via direct grep, exact line numbers match
  the SOW's own citation (10/14/8).
- **`zeo-master.md`'s permissions section is stale** — confirmed by reading
  `.claude/hooks/check-trunk-guard.sh` in full myself: push and
  merge-while-on-trunk are genuinely hook-gated-ALLOWED (2026-08-16 change,
  the script's own inline commentary states the operator's directive
  verbatim: "let them manage all their branches... that's why we have our
  doctrine, our pre-commit and pre-push hooks"); only rebase-on-trunk,
  force-push, and remote branch deletion remain hard-denied.
  `reset --hard`/`rm -rf` are ordinary `settings.json` denies, unrelated to
  trunk state, as the SOW itself correctly notes. **This is a real,
  material correctness gap in this seat's own governing doc, independent of
  the rest of the proposal** — a Master booting from the current text would
  believe workarounds are needed for acts the hook already permits.
- **`packages/cli/src/repo.ts:22-27`'s `findRepoRoot()` checks for
  `AGENTS.md`'s presence** alongside the Makefile as its repo-root
  heuristic — confirmed by direct read, exact lines match.
- **`docs/authoring/sow-authoring-SKILL.md` self-declares stale** — confirmed
  by direct read: "Teaches CLAUDE.md Rev 13" against a repo named
  "sovereignagents-sows" in its own header, both genuinely stale (this
  corpus's live canonical is Rev 17; the real repo is `zeroemployeeorg/org`,
  confirmed by this session's own boot state).
- **`.gitignore` has no `.claude/` section**; `.claude/settings.local.json`
  and `.claude/scheduled_tasks.lock` are untracked but unignored by the
  repo's own file — confirmed, `git ls-files` empty for both, grep for
  `.claude` in `.gitignore` empty.
- **The `episode-render`/`episode-render-fast` Makefile targets forward
  `--ratio`/`--quality`/`--broad-table-fallback`/`--no-motion-residual` but
  never `--brand`**, despite `dt episode-render --help` listing `--brand` as
  a real, documented flag — confirmed by direct read of both the Makefile
  and the CLI's own help output (the same `--help` output this session
  already consulted independently while diagnosing an unrelated render
  earlier today).

Every claim checked held up exactly as the relay characterized it. Nothing
in this proposal is accepted on the peer's word alone; it is accepted because
it independently re-verified true.

## 2 — the ruling (imperative, per item, per the peer's own next_three_acts ask)

**(a) ACCEPTED, unmodified.** New root `/CLAUDE.md`, thin, importing
`@AGENTS.md` rather than duplicating it, plus the directive lines (prefer
`dt`, `.claude/agents/` pointer, the explicit negative instruction against
ever creating a `claude-md/` directory in this repo). The negative
instruction is important and stays verbatim — `zeo`'s corpus-discovery
treats that directory name as a sows-repo marker specifically, and ducktyper
is a `work_repo`, never a corpus, per its own `WORK-REPO.md`.

**(b) ACCEPTED, unmodified, all four sub-items.** The dangling
`@claude-md/CLAUDE.md` import on all three seat docs is a real defect,
independent of everything else — a session reading these docs today gets a
silently-failed import, not an error. Rewriting the corpus-relative imports
(`@roles/BOOT-*.md` etc.) as explicit cross-repo prose pointers is correct
per `WORK-REPO.md`'s own "your seat is here, your chain is not" model — a
silent `@`-import failure is strictly worse than a prose pointer a reader
can act on. The `derived:` provenance line is standing doctrine applied
correctly to a class of file that currently lacks it. **Item 4, the
trunk-guard correctness fix, is the most important single item in this
whole proposal** — it is not a hygiene nit, it is a governing doc telling
this seat something false about its own permissions, and it is fixed
exactly as proposed: push and merge-on-trunk are hook-gated-allowed;
rebase-on-trunk, force-push, and branch deletion remain denied.

**(c) ACCEPTED, unmodified, all five sub-items.** The `.gitignore` gap is a
real latent risk (one `git add -A` from a committed local absolute path) and
cheap to close. `WORK-REPO.md`'s `make verify` → `dt verify` correction
closes the one place this repo's own doctrine contradicts its own stated
`dt`-first preference. The `AGENTS.md` additions (render-episode skill,
`COMIC_SCRIPTING_GUIDE.md`) close a real discoverability gap in the one file
a session is told to check first. The Makefile `--brand` fix closes a real,
silent, functionally-load-bearing drop (`SA_ACTIVE_BRAND` for Remotion) that
this session would have hit directly had today's screenwriter/covers renders
needed a non-default brand. The `dt doctor` `SA_MEDIA_ROOT` message
improvement is accepted as proposed, including the warn-vs-fail
reconsideration — implementer's own judgment on the exact severity level,
informed by which commands genuinely need it.

**(d) ACCEPTED, unmodified, both skills.** Same construction discipline
`render-episode` already used successfully this session (point at the doc as
source of truth, don't fork its content) — `daily-post-authoring` from
`docs/authoring/moments-markdown-SKILL.md`, `comic-slides-authoring` from
`docs/COMIC_SCRIPTING_GUIDE.md`.

**Every "explicitly NOT recommended" item is AFFIRMED as correctly
scoped-out** — independently checked, not merely trusted:
- No `claude-md/` directory: correct, matches (a)'s own binding negative
  instruction.
- No forking `AGENTS.md` into `CLAUDE.md` prose: correct, import-don't-
  duplicate is the same discipline this ruling's own §1 finding (the
  Makefile `--brand` drop) demonstrates the cost of violating.
- **`docs/authoring/sow-authoring-SKILL.md` is NOT promoted to a `.claude/
  skills/` entry as-is** — correct and independently confirmed stale (§1
  above). Promoting a self-flagged-stale doc into a more-discoverable skill
  would spread the staleness, not fix it. This ruling does NOT charter
  fixing that doc's currency — named explicitly as separate, smaller,
  future work, not bundled here.
- `BRAND-SEAM.md`/`CONTENT_LINT.md`/`agents/overview.md` stay reference
  material, not skills — correct, they are already linked from `AGENTS.md`
  and are "understand this system" material, not "run this workflow"
  material.
- `dt snapshot` is not a routine pre-flight check — correct, it requires an
  already-failing `--cmd` and is reactive tooling.
- No new `dt lint`/`dt test` commands bundled into this pass — correct
  scope discipline; real gap, but CLI feature work, not a doctrine/
  discoverability fix. Left for a future backlog item, not chartered here.

## 3 — charter: a new stream, `agent-alignment`

This ruling charters `agent-alignment` as a new ducktyper stream to
implement every ACCEPTED item above. Scope is exactly items (a) through (d)
as ruled — no expansion, no re-litigating the NOT-recommended list without a
fresh ruling. The implementing stream gates identically to any other
ducktyper change: `dt verify` / `make agent-smoke` per `.claude/WORK-REPO.md`
(itself corrected by this ruling's own (c)2 to prefer `dt verify` by name).
Small, checkpointed commits — this proposal is naturally ~15 independent
small edits across ~6 files plus 2 new skill files; land them as separable,
reviewable commits, not one giant patch.

## 4 — what this does NOT do

Does not fix `docs/authoring/sow-authoring-SKILL.md`'s own staleness — named
explicitly as future, separate, smaller work per §2's NOT-recommended
affirmation. Does not add `dt lint`/`dt test` CLI surface. Does not touch
`docs/BRAND-SEAM.md`, `docs/CONTENT_LINT.md`, or `docs/agents/overview.md`.
Does not relitigate any doctrine this session's other in-flight work
(`screenwriter`, `covers` phase 2/3) depends on — zero file overlap
confirmed, this is a pure `.claude/`+root+`docs/`+`Makefile` change.

## 5 — reception

Owed by: **agent-alignment** (its first SOW cites this ruling and carries a
done_when matching §2's item list); **zero-employee's Master** (this landing
is the reception of its relayed proposal — the relay's own `done_when`
stated its job was done once relayed and ruled on, not once implemented,
so this ruling itself closes that party's own open loop, no further receipt
needed from that side); the operator (whose original instruction to both
Masters this ruling executes).

## CHANNEL AUDIT

Every claim in `agent-alignment-SOW-1` that was checkable against real bytes
was independently re-checked by this seat before ruling, not accepted on
citation alone: the missing CLAUDE.md/claude-md directory, all three
dangling seat-doc imports (exact line numbers), `check-trunk-guard.sh`'s
full text (read in full, not excerpted), `findRepoRoot()`'s AGENTS.md
fallback (exact lines), `sow-authoring-SKILL.md`'s self-declared staleness
(exact header text), the `.gitignore` gap (`git ls-files` + grep, both
empty as claimed), and the Makefile's `--brand` omission (direct diff
against `dt episode-render --help`'s real flag list). Not independently
re-run: the peer's own workflow internals (`wf_5918d440-16a`'s 25 raw
findings before adversarial filtering) — relied on that Master's own stated
adversarial-verification process rather than re-deriving all 25 from
scratch, since every claim that survived into this SOW's actual proposed
changes was itself re-checked directly.

— DUCKTYPER Master, 2026-08-19
