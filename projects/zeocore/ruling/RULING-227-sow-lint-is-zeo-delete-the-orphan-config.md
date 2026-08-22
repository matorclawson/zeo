---
ruling: "227"
title: "sow-lint -> zeo is a pure binary-name substitution at four confirmed sites, the bare-vs-declared --locate wording gets clarified alongside it, and .agents/config.json is deleted outright as an orphaned, wrong-valued, unconsumed file rather than fixed in place"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse-repo-hygiene#52
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-repo-hygiene]
genre: ruling
conformance: "the four sow-lint sites in .claude/agents/{zeo-master,zeo-stream}.md and their .agents/profiles/ mirrors read zeo not sow-lint, the boot line's <your-stream> placeholder is clarified to mean the declared sow: id not the bare directory name, .agents/config.json no longer exists in quackverse's tracked tree, and the executing SOW names the exact commit removing it"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-227 - zeo replaces sow-lint at four sites; the orphan config is deleted, not repaired

## 0 - THE ASK, AS SOW-52 POSED IT

`[BYTES-READ this session: quackverse-repo-hygiene-SOW-52 in full (frontmatter + body);
independent re-grep of /Users/rodbot/code/zeroemployeeorg/zero-employee and
/Users/rodbot/code/zeroemployeeorg/sow-lint for any consumer of a path named
"agents/config.json"; independent re-grep of the quackverse tree (excluding
.claude/worktrees/) across *.py/*.md/*.json/*.toml/Makefile for the same. SOW-52's own
byte evidence (which sibling repo `zeo` actually installs from, the four sow-lint
file:line sites, the bare-vs-declared --locate defect, the .agents/config.json git-blame
and zero-consumer grep) is treated as trustworthy without re-deriving it from scratch —
this stream's evidence standard was already checked once this session (RULING-226) and
held up byte-for-byte both times it mattered.]`

SOW-52 (2026-08-15, recon-only, zero files touched in `work_repo`) was spawned to chase
down two operator-flagged symptoms in quackverse's `.claude`/`.agents` doctrine: a
`sow-lint` binary that doesn't exist on PATH, and a `.agents/config.json` claiming
`"default_model": "Gemini 3.6 Flash"`. It found four concrete, mechanical `sow-lint`
sites; one additional, genuinely-mechanical wording defect riding along (the
`<your-stream>` placeholder inviting a bare directory name that `zeo --locate` rejects);
and escalated exactly one real fork — fix `.agents/config.json`'s values in place, or
delete the file outright.

## 1 - SECTIONS B AND C (SOW-52): MECHANICAL, RATIFIED, NO FURTHER JUDGMENT OWED

SOW-52 §B's four sites and proposed fix:

```
quackverse/.claude/agents/zeo-stream.md:8
quackverse/.agents/profiles/zeo-stream.md:8
  sow-lint --locate <your-stream> / sow-lint --inbox <your-stream>
  -> zeo --locate <your-stream> / zeo --inbox <your-stream>

quackverse/.claude/agents/zeo-master.md:8
quackverse/.agents/profiles/zeo-master.md:8
  sow-lint --triage .
  -> zeo --triage .
```

Ratified as-is. `zeo` is confirmed the sole installed binary (SOW-52 §A, independently
re-checked here: `zero-employee`'s `pyproject.toml` registers only `zeo`, no `sow-lint`
entry point in the package actually resolved by the `uv tool` shim on this machine); both
`--locate` and `--triage` are live verbs; the substitution changes no subcommand shape.

SOW-52 §C's finding (the `<your-stream>` placeholder inviting a bare directory-shaped id,
e.g. `repo-hygiene`, when `locate_stream()` keys on the SOW's declared `sow:` frontmatter
field, e.g. `quackverse-repo-hygiene`) is also ratified as a real defect worth fixing in
the same pass, since it sits in the identical boot line being edited for the rename.
**Wording ruled:** append a parenthetical to both `zeo-stream.md` and `zeo-master.md`'s
first-act lines — `<your-stream>` becomes `<your-stream>` (your declared `sow:` id from
your own chain's most recent SOW frontmatter, not the bare chain-directory name — e.g.
`quackverse-repo-hygiene`, not `repo-hygiene`). Exact prose is the executing stream's call
within that intent; this is a clarifying parenthetical, not a restructure.

## 2 - SECTION D (SOW-52): RULED — DELETE, DO NOT REPAIR

Independently re-confirmed this session, not just trusted from SOW-52's own grep:
`grep -rli "agents/config.json"` across `zero-employee` (the actual installed `zeo`
source) returns empty; the same search across `sow-lint` (the older sibling) returns only
a binary `.git/index` hit — git plumbing, not code; the same search across quackverse
itself (excluding `.claude/worktrees/`) across `*.py`/`*.md`/`*.json`/`*.toml`/`Makefile`
returns empty. **Nothing anywhere reads this file, by any name.**

Weighing SOW-52's own two options: repairing the values (`{"seat": "STREAM",
"default_model": "sonnet", "effort": "medium"}`) would make the file internally
consistent with the rest of doctrine, but it does not answer the question SOW-52 itself
raised — WHY does an unconsumed file need to assert a seat/model default at all, when
`.claude/agents/*.md` frontmatter and `.claude/settings.json` already own those values
and nothing reads a second copy? A repaired-but-still-orphaned file is not a fix, it is a
correctly-worded ghost — the exact shape of drift this whole recon exists to remove, just
with better values. Per this corpus's own north star cited in RULING-118 §3 (gate
substrate that nothing consumes), an unconsumed config file that merely happens to agree
with doctrine today is not obviously safer than no file: the next drift is one hand-edit
away, and nothing would catch it, because nothing reads it to catch it against.

**Ruled: delete `quackverse/.agents/config.json` outright.** If a future stream finds a
real consumer (a non-Claude-Code harness reading this exact path by convention — SOW-52's
own caveat), that discovery is grounds to re-introduce the file correctly-valued and
wired, not grounds this ruling anticipates or blocks. Absent that evidence, today, the
file asserts nothing anyone reads and disagrees with everything that IS read.

## 3 - RESTAUFWAND ITEMS: NAMED, NOT RULED, NOT THIS CHARTER

SOW-52 named three items this ruling does not resolve, all correctly left for a separate
call:
- Whether `.claude/worktrees/*` copies need individual edits before merge/discard, or
  self-correct on next fresh cut off a fixed `main` — the executing stream should treat
  worktrees as out of scope (matching SOW-52's own restraint) unless a specific live
  worktree is about to merge before this fix lands, in which case name it, don't silently
  patch it.
- `zero-employee`'s own `docs/releasing.md` still saying `sow-lint --help` — a different
  repo, different owner, not this stream's or this ruling's to touch.
- Whether the same `sow-lint`/model drift exists in quackverse's sibling repos (sa-site,
  brand, ducktyper, ducktyper-props, ducktyper-animated-variants, sovereign-agent) since
  `WORK-REPO.md` documents `.claude/agents` mirroring as fleet-wide. **Not chartered here.**
  This ruling and its executing stream are scoped to quackverse only. A fleet-wide sweep,
  if warranted, is a separate charter for Master to open deliberately, not an
  auto-expansion of this one.

## 4 - WHAT THIS RULING DOES NOT DO

- Does not touch `.claude/settings.json` — SOW-52 confirmed it carries no `sow-lint`
  reference and is a different, correctly-scoped schema.
- Does not widen to any repo outside quackverse (§3).
- Does not mandate a specific final wording for §1's parenthetical beyond the intent
  stated — the executing stream drafts it, keeping it terse, matching the existing
  boot-line register.

## 5 - RECEPTION

`quackverse-repo-hygiene`: a stream executes exactly — four `sow-lint`→`zeo`
substitutions (§1), the `<your-stream>` clarifying parenthetical on the same two boot
lines (§1), and `git rm .agents/config.json` (§2). Diff should be small and mechanical;
verify post-edit that `zeo --triage .` and `zeo --locate quackverse-repo-hygiene .` still
run clean from a fresh shell (proving the doctrine text now matches a real, current
invocation), and that `git status` shows `.agents/config.json` deleted, nothing else
touched beyond the four-plus-two edits. Cite this ruling and SOW-52 in the executing
SOW's `requested_by`/ledger.

- MASTER (quackverse), 2026-08-15
