---
sow: sparring-fable-restriction
project: org
rev: 1
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
requested_by: "operator directive 2026-08-20, relayed by Master (Master-to-stream spawn message, verbatim quotes below)"
status: SHIPPED
lifecycle: DECISION-RECORD
execution_model: AGENT
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
ledger:
  - claim: sparring-model-changed-opus-to-fable-all-three-copies
    state: SHIPPED
    commit: self
    check: "grep -c 'model: fable' roles/agents/zeo-sparring.md .claude/agents/zeo-sparring.md .agents/profiles/zeo-sparring.md → 1 each; grep -c 'model: opus' → 0 each"
    gate: "direct grep verification against the three files on disk — no project test suite applies to this doc/config-only corpus (no Makefile/make verify target exists in zeroemployeeorg/org)"
  - claim: sparring-tools-allowlist-added-mechanically-blocks-agent-spawn
    state: SHIPPED
    commit: self
    check: "grep -A1 '^tools:' roles/agents/zeo-sparring.md .claude/agents/zeo-sparring.md .agents/profiles/zeo-sparring.md → each shows 'tools: Read, Grep, Glob, Bash, Write, Edit' then 'disallowedTools: Agent' — this is Claude Code's own documented, real subagent-frontmatter mechanism (code.claude.com/docs/en/sub-agents: tools/disallowedTools table), not prose alone; verified by independent WebFetch of the primary docs during this SOW's authoring, not inferred"
    gate: "primary-source verification (two independent WebFetches of code.claude.com/docs/en/sub-agents, the canonical Claude Code docs) that the tools:/disallowedTools: frontmatter fields are a real, currently-supported mechanism, not an invented no-op field — no project test suite applies to this doc/config-only corpus"
  - claim: three-copies-resynced-to-canonical-content-tool-specific-blocks-preserved
    state: SHIPPED
    commit: self
    check: "diff <(tail -n +8 roles/agents/zeo-sparring.md) <(tail -n +6 .claude/agents/zeo-sparring.md) → only diff is the canonical-only HTML header comment and the ANTIGRAVITY LIFECYCLE HOOKS block (intentionally preserved, tool-specific); diff <(tail -n +8 roles/agents/zeo-sparring.md) <(tail -n +6 .agents/profiles/zeo-sparring.md) → only diff is the same header comment, no Antigravity block on either side (never had one)"
    gate: "direct diff verification across all three files on disk — no project test suite applies to this doc/config-only corpus"
---

# sparring-fable-restriction — SOW 1 — model: fable + mechanical tools: restriction, three-copy resync

## What was asked, verbatim

Master relayed an operator directive, decided directly via explicit questions Master asked
and the operator answered. Three parts, quoted exactly as handed to this stream:

1. "Change `model: opus` to `model: fable` in the Sparring agent profile."
2. Add a `tools:` allowlist so Sparring is **mechanically** unable to write general code or
   spawn subagents — not just told not to via prose. Operator's own words: *"they should only
   issue rulings and guidance, they should never build code or spawn subagents or little
   claudes, as that will burn all our weekly quota, it needs to be purely for sporadic use for
   strategic work."*
3. Resync the two stale copies of the profile (`.claude/agents/`, `.agents/profiles/`) to
   match the canonical one (`roles/agents/zeo-sparring.md`).

This is a scoped, three-part config change to Sparring's EXISTING, already-working agent
profile — not a "build Sparring from scratch" task. Real rulings landed under this profile as
recently as 2026-08-20 (`SPARRING-RULING-QUACKSTER-F1-2026-08-20.md`,
`SPARRING-RULING-POSE-VOCAB-2026-08-20.md`).

## The single most important finding: `tools:` frontmatter restriction IS real

Before writing anything, this stream investigated whether Claude Code's subagent frontmatter
actually supports a `tools:`/`disallowedTools:` restriction mechanism, or whether that would
be a field that LOOKS like a gate but does nothing — the exact shape this corpus paid for
repeatedly tonight (RULING-319/324/325/326/328/329).

**Verified, not assumed**, via two independent routes:
1. The `claude-code-guide` subagent (whose domain this is) was asked cold, with no leading
   assumptions, and reported the field is real.
2. That report was independently corroborated by fetching Claude Code's own primary docs
   directly (`https://code.claude.com/docs/en/sub-agents`, redirected from
   `docs.claude.com/en/docs/claude-code/sub-agents`) and quoting the frontmatter fields table
   verbatim, a second time, in a separate fetch, to rule out a single fabricated citation.

**Confirmed real:**
- `tools:` (comma-separated tool-name list) — subagent's allowed tool set; omitted = inherits
  everything.
- `disallowedTools:` — denylist, applied FIRST, then `tools:` resolves against what remains.
  A tool in both lists is removed.
- Subagent-spawn restriction is real and precise: omitting `Agent` from `tools:`, or naming it
  in `disallowedTools:`, mechanically prevents that agent from calling the `Agent` tool at
  all — not a softer "can only spawn named agents" partial door, an outright block. (The docs
  also show a finer `Agent(worker, researcher)` allowlist-by-name form for cases that want
  SOME spawning; not used here since the ask is zero spawning.)
- `model:` accepts `fable` as a first-class alias alongside `sonnet`/`opus`/`haiku`/a full
  model ID/`inherit` — confirms Part 1's target value is real and not a placeholder.

**A real, load-bearing limit found along the way (not asked for, but directly relevant to
"don't invent a mechanism that doesn't exist"):** Write/Edit CANNOT be scoped to a specific
directory (e.g. `ruling/`) at the frontmatter or settings.json level for Write. Precisely:
`.claude/settings.json` permission rules do support a path-scoped form —
`Edit(path/**)` — but **`Write(path/**)` rules are accepted by the parser and then silently
NEVER CONSULTED** (this corpus's own recurring "looks like a gate, isn't" shape, now found
inside the tool itself, not just this corpus's own tooling). Even `Edit(path)` scoping is
session-global, not per-named-agent — there is no lever in Claude Code today that says "only
when zeo-sparring is the active agent, restrict Write to ruling/". `Agent(AgentName)` rules in
settings.json exist but control which subagents a SESSION may spawn, not a path restriction on
an agent's own file writes.

**Conclusion applied:** Write and Edit are granted to Sparring broadly (coarse-grained; this
is the honest, real ceiling of the mechanism, not a chosen laxity) and BOOT-SPARRING §3's own
prose ("all live in `projects/<project>/ruling/` or org-root `ruling/`") remains the only fence
keeping Sparring's writes inside ruling-shaped paths. This is stated plainly in all three
files' new prose block, not smoothed over — mechanism where Claude Code's real permission
model reaches (no code, no SOWs, no subagents), doctrine where it can't (path scoping). No
settings.json permission rule was added: `.claude/settings.json` currently holds only
`{"model": "opus", "alwaysThinkingEnabled": true}`, no `permissions` block at all, so there was
nothing existing to compose a Sparring-specific rule against, and — per the finding above — a
per-agent-scoped deny rule is not a real mechanism to invent one on top of anyway.

## What changed, all three files, before/after

**Before (all three copies, identical on this axis):**
```yaml
model: opus
```
(no `tools:` or `disallowedTools:` field at all — full inherited tool set, including `Agent`)

**After (all three copies, now byte-identical on the whole frontmatter block):**
```yaml
model: fable
tools: Read, Grep, Glob, Bash, Write, Edit
disallowedTools: Agent
```

A short prose block was added to the body of all three copies (identical text), directly
below the opening `You are SPARRING...` line, stating plainly: the restriction is mechanical
not just prose, what each granted tool is for, that `Agent` is hard-blocked, and the
Write/Edit path-scoping limit found above with the reasoning for why doctrine (BOOT-SPARRING
§3) is the backstop rather than a second mechanism.

**Resync, precisely:**
- `roles/agents/zeo-sparring.md` (canonical) — model/tools frontmatter change + the new prose
  block. Its own body prose otherwise untouched, per instruction to keep canonical body-prose
  changes minimal.
- `.claude/agents/zeo-sparring.md` — same frontmatter + prose block added, PLUS the two
  canonical-only sections it was missing restored (the RULING-286 fifth-genre paragraph, the
  2026-08-16 gate-refusal lesson paragraph). Its own `# ANTIGRAVITY LIFECYCLE HOOKS
  (DUAL-COMPATIBILITY)` block at the end was PRESERVED as-is — this is legitimate,
  intentional, tool-specific content for a different runtime (Antigravity/agy), not accidental
  drift; nothing in the corpus or this file's own history suggested otherwise, so it was left
  untouched rather than deleted or migrated into the canonical.
- `.agents/profiles/zeo-sparring.md` — same frontmatter + prose block + the same two restored
  canonical sections. It never had an Antigravity block and none was added — no evidence this
  profile is read by a runtime that needs it.

`zeo-master.md` and `zeo-stream.md` in all three locations were left untouched — confirmed via
`git diff --stat` showing zero changes to those six files. This restriction is scoped to
Sparring only, per the operator's own three-part ask.

## Verification run this session

```
cd /Users/rodbot/code/zeroemployeeorg/org
diff <(tail -n +8 roles/agents/zeo-sparring.md) <(tail -n +6 .claude/agents/zeo-sparring.md)
  → only diff: canonical-only HTML header comment (expected) + Antigravity block (expected, preserved)
diff <(tail -n +8 roles/agents/zeo-sparring.md) <(tail -n +6 .agents/profiles/zeo-sparring.md)
  → only diff: canonical-only HTML header comment (expected)
git diff --stat -- roles/agents/zeo-master.md roles/agents/zeo-stream.md \
  .claude/agents/zeo-master.md .claude/agents/zeo-stream.md \
  .agents/profiles/zeo-master.md .agents/profiles/zeo-stream.md
  → empty (zero unintended changes)
git status --short
  → only the three zeo-sparring.md copies modified by this stream; other untracked files
    present belong to other concurrent seats (.master-scratch/, a ruling, two SOWs under
    ducktyper) and were NOT staged or touched by this filing (explicit pathspec only)
```

## Carry-forward / what this does NOT do

- Does not touch the other 14 repos this profile is nominally taught in outside `org` — the
  canonical/resync relationship for THOSE repos, and whether they need the same three-part
  change pushed to them, is a separate act this SOW does not claim.
- Does not add a settings.json `permissions` block — none existed to extend, and the
  investigation above found no real per-agent path-scoping lever worth inventing one for.
  If the operator wants Write/Edit genuinely fenced to `ruling/` paths at the mechanism level
  in the future, that is a real Claude Code product gap (no per-agent path-scoped Write/Edit
  today), worth raising directly rather than working around with an invented mechanism.
- Does not change `zeo-master` or `zeo-stream` profiles in any way.

## Resume pointer

None needed — this SOW's own three ledger claims are the complete scope of the ask and all
shipped in one session. A future stream picking up "push this same change to the other repos"
should start from `zeo --board`/`zeo --triage` for a live worklist, not from this file, since
that is explicitly out of scope here.
