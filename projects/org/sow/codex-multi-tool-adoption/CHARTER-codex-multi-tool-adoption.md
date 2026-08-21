# CHARTER - codex-multi-tool-adoption

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: intake/2026-08-21-openai-codex-migration-multi-tool.md
> Governs: a future `design/` filing under this same chain (RULING-286's fifth
> genre), then whatever charter/ruling that design resolves into. This charter
> does NOT itself decide the Codex bridge's exact shape — it assigns the
> investigation and, where the fix is genuinely mechanical and low-risk (see
> WRITE-SET), authorizes building it directly without a further ruling.

## THE JOB

The operator: this org is migrating some work to OpenAI Codex, "likely later
today or tomorrow." Existing tool support today is Claude Code (native) and
Cursor (a thin bridge — see ground below). The ask is explicit: make Codex
work smoothly too, and use the occasion to make the corpus genuinely
multi-tool across all three, not just patch Codex on as a fourth special case.

**Investigate first. Build the mechanical, low-risk parts directly (a bridge
file, a `zeo bridges --codex` flag mirroring the existing `--cursor` shape).
Anything that would change shared doctrine — CLAUDE.md's own content, the
`.claude/agents/*.md` seat-definition split, permission-model assumptions
baked into `roles/TOOL-RUNBOOK.md` — gets a `design/` filing comparing real
approaches, per RULING-286, not a unilateral pick.**

### Ground already gathered this session (2026-08-21), verify before relying on it

- **Cursor's bridge is minimal and already the right model to imitate**: a
  `.cursorrules` file that is a **symlink to `CLAUDE.md`** (no content
  duplication), plus `.cursor/rules/000-governance.mdc` — a short pointer file
  in Cursor's own newer directory convention, deferring to `@CLAUDE.md` for
  the real content and naming only tool-specific execution rules (`zeo orient
  --json` at session start, `make verify` before finishing, never hand-author
  SOW YAML). Confirmed present in `org` and `ducktyper`; not yet checked in
  `zero-employee`/`quackverse` — the investigating stream should.
- `zeo bridges [path] --cursor|--gemini|--claude|--agents|--all` and
  `zeo init`/`zeo scaffold` already take the same flag set — **no `--codex`
  flag exists today** (confirmed via `zeo help --all`). This is a real,
  concrete, mechanical gap: whatever bridge shape Codex needs, the tool
  itself has a clear seam to add it to, matching precedent exactly.
- `.claude/agents/{zeo-master,zeo-stream,zeo-sparring}.md` is Claude
  Code-specific (subagent definitions with `model:`/`tools:` frontmatter,
  installed via `zeo equip`). **Recon owed, not assumed**: does Codex have an
  equivalent sub-agent/persona mechanism at all, or does it only read a flat
  instructions file (the way `.cursorrules` works for Cursor)? This session
  does not know Codex's actual discovery convention (file name, location,
  format, whether it supports something like Claude Code's per-agent
  `--agent <name>` dispatch or is closer to a single-instructions-file tool
  like Cursor) — do not guess this in the charter or the design filing;
  ground it in Codex's own real, current documentation, read directly.
- This session's own earlier `zeocore` incident is a live, relevant precedent
  worth citing to the investigating stream, not re-litigating: `zeocore` had
  no `.claude/` directory at all until `zeo equip` was run moments ago in
  this same session — i.e. this org has already once shipped a repo missing
  a tool's entire bridge, found only when a human tried to launch a session
  there and it failed. A Codex adoption that isn't wired into `zeo
  equip`/`zeo bridges` risks the identical failure shape for a third tool.

### Recon this charter assigns, not answers

1. **What does Codex actually read, and from where?** A single root
   instructions file (like `.cursorrules`)? A directory convention (like
   `.cursor/rules/`)? Does it support anything resembling per-agent/per-seat
   definitions (Claude Code's `.claude/agents/*.md` — Master, Stream,
   Sparring each a distinct persona with its own tool allowlist), or is that
   entire seat-split concept Claude-Code-specific and Codex needs a different
   shape entirely (e.g. one flat instructions file that names the seat
   ladder in prose, the way `.cursorrules`/CLAUDE.md already does since
   Cursor has no native sub-agent concept either)?
2. **Permission/tool-allowlist model.** `roles/agents/zeo-stream.md`'s own
   "RUN BYPASSED" section and `.claude/settings.json`'s deny-list are
   Claude-Code-specific mechanisms (verified this session, per
   `github-workflow-adoption-SOW-2-design.md`'s own gap-1 finding: this
   already varies MORE than assumed even across Claude Code repos in this
   org). Does Codex have an analogous mechanism (a settings file, a
   sandboxing flag, something else). Name what maps and what has no Codex
   equivalent at all — don't assume parity.
3. **What changes for real multi-tool parity, not just Codex-specific
   support.** If Codex's real discovery shape turns out to need something
   CLAUDE.md doesn't currently provide (e.g. Cursor and Codex both want a
   directory-of-small-files convention that Claude Code doesn't use), is the
   fix a Codex-only bridge file (matching how `.cursorrules` is Cursor-only
   today), or does it reveal a genuine content gap in CLAUDE.md itself that
   would help ALL three tools. Distinguish "bridge/adapter work" (low-risk,
   buildable directly) from "shared-doctrine content change" (needs a design
   filing) — don't let the former quietly become the latter without noticing.
4. **`zeo`'s own tool surface**: should `zeo equip`/`zeo bridges`/`zeo init`
   gain a `--codex` flag mirroring `--cursor`'s exact shape? What would it
   write? Recon `zero_employee/src/zero_employee/scaffold.py` (or wherever
   the `--cursor` flag's implementation actually lives) directly before
   proposing a Codex equivalent — mirror the real code, not a guess at what
   it probably does.

## WRITE-SET (declared)

**Authorized to build directly, no further ruling needed**, once recon
confirms the shape (per RULING-021 §1's own bar for mechanical/structural
acts with no other project's counter or shared gate touched):
- A `--codex` flag on `zeo bridges`/`zeo init`/`zeo scaffold`, if recon
  confirms Codex's real discovery convention and the fix is a thin pointer
  file mirroring `.cursorrules`'/`.cursor/rules/`'s own shape (symlink or
  short pointer deferring to CLAUDE.md, not a content fork).
- Running that new flag across the four work repos (`org`, `zero-employee`,
  `ducktyper`, `quackverse`) plus `zeocore`, once built and gated.
- `roles/TOOL-RUNBOOK.md` gaining a Codex row alongside its existing
  per-tool sections, IF the content is a straightforward addition matching
  the existing rows' shape (how-to, not new doctrine).

**Requires a `design/` filing before any adoption** (per RULING-286, since
this could touch doctrine multiple repos depend on — same bar
`github-workflow-adoption` was just held to):
- Any proposal that changes CLAUDE.md's own content structure to suit a
  third tool's discovery convention.
- Any proposal to restructure or duplicate the `.claude/agents/*.md`
  seat-definition split for Codex, if Codex turns out to have a
  fundamentally different persona/dispatch model.
- Any proposal touching the permission/deny-list model.

**Out of scope entirely**: migrating any actual work/session to Codex today
(that's the operator's own act, on their own timeline); building Codex
support for tools this org does not yet have a Claude Code or Cursor
equivalent for.

## DoD

Either (a) a `--codex` bridge is built, gated (`make verify` or equivalent
passes), and running on at least `org` + one work repo, with a `design/`
filing only if recon found something genuinely doctrine-level — not filed
speculatively if the mechanical fix turns out to be sufficient; or (b) if
recon finds Codex's real shape doesn't fit a thin-bridge pattern at all, a
`design/` filing comparing 2+ real approaches, evidenced against Codex's own
actual current documentation (read directly, dated, not assumed from
Cursor's shape or guessed).

Either way: a plain statement of what was found about Codex's actual
discovery/persona/permission model, since this charter's own ground
explicitly does NOT know that yet and neither should anyone reading this
charter assume it does.

## NOT THIS

Not actually migrating any repo's day-to-day work to Codex — that's the
operator's own act. Not dropping or degrading Claude Code or Cursor support
to accommodate Codex. Not rewriting CLAUDE.md's substantive doctrine content
for a third tool's sake unless recon shows a genuine multi-tool content gap
(see WRITE-SET's design-filing trigger). Not guessing at Codex's discovery
convention from memory or by analogy to Cursor alone — ground it in Codex's
own real, current, directly-read documentation.
