# CHARTER - codex-multi-tool-adoption (SOW-3: full behavioral parity)

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: intake/2026-08-21-codex-full-behavioral-parity.md
> Continues: codex-multi-tool-adoption SOW-2 (SHIPPED — the AGENTS.md
> instructions bridge). This charter picks up exactly where SOW-2 left off:
> the two items it named as findings and explicitly did NOT build because
> they are doctrine-level, not mechanical (Codex-native subagent parity,
> permission/sandbox posture).
> Governs: a `design/` filing under this same chain (RULING-286's fifth
> genre), then whatever ruling/charter that design resolves into. This
> charter does NOT itself decide the shape of Codex-native seat parity — it
> assigns the investigation and comparison.

## THE JOB

The operator's real ask, stated directly: **"we must be able to fully
replicate our behavior in claude code within codex. At some point, we will
hit the limits in claude code and we will need to smoothly swap all our work
to codex."** This is not "can Codex read our doctrine" (SOW-2 already
answered yes, shipped) — it is "can a Master/Stream/Sparring seat actually
DO its job on Codex the way it does on Claude Code, well enough that a
mid-flight swap doesn't lose behavior." That is a much higher bar than a
symlinked instructions file, and it is exactly the fork SOW-2 correctly
declined to resolve unasked.

**Investigate first, genuinely weighing whether the transplant is even
correct as posed.** SOW-2's own finding is the load-bearing fact this
charter is built on: Codex subagents (`.codex/agents/*.toml`) are
**explicit-request-spawned**, not always-on the way Claude Code's seat
dispatch is ("current local Codex releases spawn agents after a direct
request or applicable project or skill instruction... proactive delegation
is an Ultra-tier-only behavior" — SOW-2, citing Codex's own docs, dated
2026-08-21). A Master seat in this corpus is supposed to be running
continuously, triaging the board, ruling on escalations, spawning streams
without being asked each time. If Codex's real architecture cannot run that
pattern without a human or a script explicitly kicking off each dispatch,
then "full behavioral parity" may not mean "the same architecture, ported" —
it may mean a genuinely different invocation pattern that achieves the same
OUTCOME (a stream's work gets done, a ruling gets made) through different
means. Naming that honestly, with real evidence, is this charter's actual job.

### Ground already established (SOW-2, 2026-08-21 — verify still current before relying on it)

- **Instructions**: solved. `AGENTS.md` bridge ships via `zeo bridges --codex`
  (`zero-employee@68190e2`), symlinked to `CLAUDE.md`, same content Claude
  Code and Cursor read. Not this charter's job to redo.
- **Subagents**: `.codex/agents/*.toml` is real and structurally exists
  (`name`/`description`/`developer_instructions` required;
  `model`/`model_reasoning_effort`/`sandbox_mode`/`mcp_servers` optional) —
  but is explicit-request-spawned, per Codex's own docs
  (`learn.chatgpt.com/docs/agent-configuration/subagents`, redirected from
  `developers.openai.com/codex/subagents`, as cited in SOW-2). This charter's
  central unknown: does that invocation model support anything equivalent to
  Master's always-on triage loop, or does "swap to Codex" actually mean a
  human (or a scheduled/cron mechanism) explicitly invokes a Master-shaped
  subagent each session, closer to how a Claude Code session is launched
  today (`roles/BOOT-SPARRING.md`'s own `tmux new` + `claude --agent <seat>`
  launch sequence) than to continuous background operation?
- **Permissions**: `.codex/config.toml` (project-scoped) only loads once a
  human marks the project trusted — no documented convention for shipping
  one as a committed team default, unlike `.claude/settings.json`. This
  charter's second unknown: what does "swap to Codex smoothly" require here
  — does every operator/session need to manually trust each repo once, is
  that a one-time cost worth naming plainly, or does Codex have some other
  mechanism (CLI flag, env var) that could be scripted into the swap
  procedure this org would actually use?

### Recon this charter assigns, not answers

1. **Can a Codex subagent actually perform a Master's real job?** Read
   `roles/BOOT-MASTER.md`, `roles/agents/zeo-master.md` in full. Enumerate
   what Master actually does in a session (triage the board, read open
   questions, spawn streams, rule, merge, push) and check each act against
   what a `.codex/agents/*.toml` subagent can actually be given (tool access,
   the ability to itself spawn further subagents, whether it can run
   unattended across a long session the way a Claude Code Master session
   does today). Where the two diverge, name the divergence plainly — do not
   paper over it with an optimistic TOML file that looks equivalent but
   isn't.
2. **What would `zeo`'s own tooling need, if anything, to support a Codex
   dispatch pattern** — e.g., does `zeo --triage`/`zeo --locate` work
   identically regardless of which tool is running the session (it should,
   since it's a CLI reading the corpus off disk, not tool-specific — verify
   this rather than assume it), or is there a real gap.
3. **A genuine swap drill, not just a paper comparison.** If feasible within
   this charter's scope, actually try dispatching ONE real, low-stakes,
   already-scoped piece of stream work through a `.codex/agents/*.toml`
   subagent definition (built for this test, in a scratch/test location, not
   committed as doctrine) and see what actually happens — does it file a
   real SOW, does it respect the write-set fence, does it escalate
   correctly. A real behavioral test is worth more than a well-reasoned
   prediction (this corpus's own RULING-314 precedent: "textual verification
   and behavioral verification are not the same act").
4. **Sandbox/permission posture for a real swap.** Recon whether Codex has
   any mechanism (CLI flag, env var, a documented pattern from OpenAI's own
   examples) for a repo to ship an opt-in-friendly default rather than
   requiring a fresh manual trust decision every time — and if not, name
   that as a real, permanent cost of the swap plan, not a gap to silently
   route around.

## WRITE-SET (declared)

**Recon and comparison only, in `org` under this chain's own directory
(`projects/org/sow/codex-multi-tool-adoption/`).** May READ any of the four
work repos and their existing `.claude/agents/*.md`/`.claude/settings.json`
for comparison ground. May build and run a scratch/throwaway
`.codex/agents/*.toml` test file for the swap-drill recon (item 3 above), IF
clearly not committed as doctrine and cleaned up after — same discipline
SOW-2 itself used when it caught and removed its own stray test artifact
before committing. **No `.codex/agents/*.toml` or `.codex/config.toml` is
authorized to ship as real doctrine from this charter** — that is the
design filing's job to propose and a Master ruling's job to authorize,
mirroring exactly how `github-workflow-adoption` and the original
`codex-multi-tool-adoption` charters were both structured.

## DoD

A `design/` filing (RULING-286's fifth genre) exists under this chain with:
- `status: OPEN`, a `QUESTION:` naming the real fork (does Codex's
  subagent model support Master's always-on pattern, and if not, what
  invocation shape actually achieves equivalent behavior), 2+
  `APPROACHES:` with real `evidence:` (including, ideally, the swap-drill
  test's actual result, not just documentation reading) and a stated
  `tradeoff:` each.
- `NOT DECIDING HERE:` naming plainly that this filing does not ship any
  Codex-side doctrine — only a subsequent Master ruling does.
- Honest treatment of the possibility that full architectural parity is
  NOT achievable given Codex's real invocation model, and what the
  practical alternative would be (e.g. periodic human-triggered Codex
  sessions running the same `zeo --triage`/boot-doc flow Claude Code uses
  today, rather than continuous unattended operation) — this charter does
  not assume the answer is "yes, just build the TOML files."

## NOT THIS

Not shipping any `.codex/agents/*.toml` or `.codex/config.toml` as real,
committed doctrine — that requires a Master ruling on the design filing
first. Not migrating any actual ongoing work to Codex. Not weakening or
changing Claude Code's own seat definitions to accommodate this comparison.
Not assuming the AGENTS.md bridge (SOW-2) needs any changes — it does not,
unless recon finds a genuine reason.
