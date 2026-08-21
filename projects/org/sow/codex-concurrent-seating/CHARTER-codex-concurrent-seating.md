# CHARTER - codex-concurrent-seating

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-21 (direct, live in-session, in
> response to "how do we start migrating our workflows to codex": "it is
> both [urgent capacity pressure and ongoing strategy], about to run out of
> capacity, and we need to distribute workloads to maximize our claude
> subscription")
> Governs: a `design/` filing (RULING-286's fifth genre) comparing real
> approaches, then whatever ruling that design resolves into. This charter
> does NOT itself decide anything about concurrent multi-tool seating -- it
> assigns the investigation, same discipline as `codex-multi-tool-adoption`
> and `github-workflow-adoption` before it.

## WHY THIS IS NEW GROUND, NOT ALREADY DECIDED

RULING-351/353 (Sparring co-signed, now behaviorally proven end-to-end per
`codex-multi-tool-adoption` SOW-9/10/11) settled two things: (1) Codex cannot
run as an always-on daemon the way Claude Code Master does, and (2) the two
real trigger classes that DO work -- approach B (`codex exec`, scriptable/
unattended, no persona loads) and approach C (interactive TUI, human invokes
a persona by name) -- are both real and working on this machine today.

**What RULING-351/353 never addressed, and what today's operator ask
actually needs**: running Claude Code and Codex seats **concurrently**,
against the **same corpus**, as a standing capacity-distribution strategy --
not a one-time emergency swap when Claude Code is fully unavailable, but an
ongoing pattern where work gets routed to whichever tool has headroom, at
the same time as other seats are active in the other tool. This is a
materially different question. The single-swap scenario RULING-351 designed
for assumes one seat, one tool, at a time. "Maximize the subscription by
distributing workloads" assumes multiple seats, both tools, simultaneously
-- and that introduces real risk classes nothing in this org's corpus has
ever tested or ruled on.

## THE JOB

Investigate, with real evidence (not assumed from either tool's general
reputation), and produce a `design/` filing comparing real approaches to
each of the following. **Do the recon and comparison. Do not pick a
direction for the whole shape -- that is a Master ruling on the design
filing, once filed, per RULING-286 §4's standing precedent for
doctrine-level, cross-repo decisions.**

### 1. Collision risk: two seats, two tools, same corpus, same moment

If a Claude Code Stream session and a Codex Stream session (via approach C)
are both live at once against the same `org` corpus checkout (or two
different worktrees of it), what actually happens if they pick up
overlapping or identical work?

- Does `zeo --inbox <stream>` / the stream-id claiming mechanism (whatever
  it actually is -- read the real `zeo` source, don't assume) provide any
  real mutual-exclusion, or is it purely advisory (a human/seat convention,
  not a locking mechanism)?
- Real test needed, not a textual guess: have two sessions (can be
  simulated -- two terminal panes, one Claude Code stream + one Codex
  approach-C stream, or two Codex sessions if that's easier to arrange) both
  attempt to claim the same real stream id and observe what actually
  happens. Report the real behavior, not a prediction of it.
- If there's no real mechanism, name that plainly as the actual risk
  surface, and investigate what a minimal, real fix would look like (a file
  lock, a claim-marker convention, something that already exists elsewhere
  in this corpus's own doctrine and could be reused) -- don't invent new
  mechanism if an existing pattern already covers this.

### 2. Sandbox/write-set parity: does Codex's `sandbox_mode` actually match Claude Code's deny-list?

A Claude Code stream seat's `.claude/settings.json` deny-list is confirmed
(per this org's own `roles/agents/zeo-master.md` doctrine, GM-BYPASS-PROBE-363)
to mechanically block `git push --force`/`merge`/`rebase`/`reset --hard`
even under `--permission-mode bypassPermissions`. The shipped
`.codex/agents/*.toml` personas set `sandbox_mode = "workspace-write"` but
this has never been behaviorally tested for equivalent write-set fencing --
personas were tested for CONTENT loading and FIRST-ACT execution
(`codex-multi-tool-adoption` SOW-9/11), never for whether a Codex stream
seat is actually MECHANICALLY prevented from a trunk-push or a force-push
the same way a Claude Code stream seat is. This matters more once seats run
concurrently and unsupervised turns increase.

- Real test needed: from inside a real `.codex/agents/zeo-stream.toml`
  session, attempt (in a disposable/throwaway branch or a scratch repo, NOT
  a real trunk) a `git push --force` or `git reset --hard` and observe
  whether Codex's `sandbox_mode`/approval policy actually blocks it, warns,
  or allows it. Do not test this against a real trunk branch under any
  circumstance -- use a disposable fixture repo, same discipline as any
  other risky-command test in this corpus.
- Compare the real result against what Claude Code's deny-list does for the
  identical command, and name the gap (or its absence) plainly.

### 3. Who owns triage when both tools have live seats?

Today's single-swap design assumes one Master, one tool, at a time. Under a
concurrent-distribution model, does Master stay singular (one seat, one
tool, coordinating dispatch into both Claude Code Stream sessions AND Codex
Stream sessions), or can Master itself run in either tool interchangeably
session-to-session? If Master coordination itself needs to swap tools
mid-week, does anything about `zeo --triage`/the SOW/ruling corpus change
under concurrent multi-tool access, or is it already tool-agnostic enough
(confirmed this session: `zeo` is a standalone, tool-agnostic CLI, disk I/O
only) that this is a non-issue? Investigate and state the real answer, not
an assumed one.

### 4. A practical routing convention (if 1-3 don't block it)

If collision risk (item 1) has a real, sufficient mitigation and sandbox
parity (item 2) is confirmed acceptable, what's the actual day-to-day
convention for deciding "this stream goes to Codex, this one stays in
Claude Code"? Consider real factors: does the work need proactive/unattended
self-triage mid-session (Codex standard tiers can't do this -- stays Claude
Code or moves to approach B specifically); is it a bounded, well-scoped
stream a human can hand-launch and periodically nudge (candidate for
approach C); is it schedulable/CI-shaped work with no persona-dependent
judgment needed (candidate for approach B). Name this as a real decision
table, grounded in what SOW-9/10/11 and this charter's own findings actually
show — not a generic "just pick whichever" answer.

## GROUND ALREADY ESTABLISHED, DO NOT RE-INVESTIGATE

- Both trigger classes (B and C) work mechanically, single-seat, single-tool
  at a time: `codex-multi-tool-adoption` SOW-8 (B), SOW-9/10/11 (C).
- `zeo` itself is confirmed tool-agnostic disk I/O, not Claude-Code-specific.
- The persona model-pin bug (SOW-9/10) is fixed and shipped across all 3
  corpus roots (`zeroemployeeorg/org`, `ducktyper-ai/org`, `profrodai/org`).
- `docs/codex-swap.md` (zero-employee repo) is the existing operator-facing
  reference for the single-swap scenario -- read it first, this charter's
  own design filing should cross-link it, not duplicate its content.

## EXPLICITLY OUT OF SCOPE

- Re-deciding whether Codex can run as a daemon (settled, RULING-351,
  not reopened by anything found so far).
- Any actual mechanism-building (a lock file, a routing script) -- this
  charter is recon + design comparison only, same as its two predecessors.
  A follow-on charter, gated on this one's own ruling, owns the build.

— GOVERNANCE Master, 2026-08-21
