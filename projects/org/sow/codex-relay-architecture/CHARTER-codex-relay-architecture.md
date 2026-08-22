# CHARTER - codex-relay-architecture

> Created: 2026-08-22 · Status: PROPOSED · Authority when cut: Master
> Requested by: `intake/2026-08-22-codex-relay-architecture-external-review.md`
> (operator's own three-part ask: file it, discuss with Sparring, build it;
> plus evaluate the same idea for Claude Code)
> Governs: recon + a real `design/` filing (RULING-286's fifth genre)
> comparing real approaches, BEFORE any build. This charter does not itself
> authorize building the relay layer, the supervisor process, or the MCP
> server -- those are new, standing infrastructure and need a real ruling
> first, same discipline as every other doctrine-level decision today.

## WHY THIS CHARTER EXISTS, AND WHY IT DOESN'T JUST BUILD THE REVIEW'S PLAN DIRECTLY

The external review's central diagnosis is independently, behaviorally
confirmed by this org's own evidence from TODAY, not just plausible-sounding
prose: a Codex Master session, asked to consult Sparring, invoked
`/root/zeo_sparring` AND `/root/zeo_master` itself, in one session, and
reported "SPARRING and MASTER converge on the same next move" -- a
simulated consult, not a real one. The diagnosis (seat TYPE names being
mistaken for runtime ADDRESSES) is real and worth acting on.

But the review's own PROPOSED FIX is large, standing infrastructure -- a
message bus with durability/idempotency/dead-letter semantics, a
supervisor process holding persistent Codex thread IDs, an MCP server
exposing `zeo` as structured tools -- and it was produced by a single
external Codex session that has not verified its own claims against this
org's actual capabilities the way this session verified `codex --help`/
`codex exec --help` output, real `gh api` responses, and real commit
hashes all day. Building 13 numbered changes from one unverified opinion,
however well-reasoned, repeats exactly the failure this whole
`codex-multi-tool-adoption` chain has been guarding against: a plausible
design that was never checked against the real tool's real behavior.

## THE JOB

### Part 1 -- verify the review's own factual claims (recon, real evidence)

The review cites several specific Codex capabilities as fact. Before
anything is designed around them, confirm each is real on the ACTUAL
installed Codex (`codex-cli 0.149.0`, standalone install, confirmed working
this session) -- not assumed from the review's own citations, which may
themselves be stale or slightly wrong (this whole session's own precedent:
SOW-4's `zeo --locate` phantom verb, caught by Sparring, inherited
unverified from a charter's own wording):

1. **`codex mcp-server`** -- does this subcommand exist on the real
   installed CLI? `codex --help`/`codex mcp-server --help`, run directly.
   If real, what does it actually expose -- is it Codex acting AS an MCP
   server (tools other agents can call), or Codex CONSUMING MCP servers
   (the `[mcp_servers.zeo]` config the review also proposes)? These are
   different capabilities and the review's own text uses "MCP server" for
   both directions in different sections -- disambiguate with real
   `--help` text, don't assume they're the same thing.
2. **`.codex/config.toml`** -- does Codex actually read a project-scoped
   config file at this path? What real keys does it support (test the
   review's own example: `[agents]` with `enabled`, `max_concurrent_
   threads_per_session`, `interrupt_message`, `default_subagent_model`)?
   Check `codex --help`, `codex doctor`, and Codex's real current published
   docs (fetch them live, the way this session already fetched
   `developers.openai.com/codex/guides/agents-md` for the original
   `--codex` bridge work) -- don't trust the review's own citation of a doc
   URL without opening it.
3. **Continuation/follow-up APIs for an existing thread** -- the review
   names `codex resume`/`codex fork` (both real, already seen in `codex
   exec --help` output this session) as the basis for a supervisor
   "delivering a message into the destination thread as follow-up input."
   Test directly: can a SEPARATE process (not the original interactive
   session) actually inject a new message into an existing, still-open
   Codex thread and get a response, or does `resume`/`fork` only work for
   the SAME user picking a session back up interactively? This is the
   single most load-bearing capability question for the whole supervisor
   design (item 2 of the review) -- if it's not real, the supervisor
   architecture doesn't work as described and needs a different mechanism.
4. **Codex skills** (`developers.openai.com/codex/build-skills`, cited by
   the review) -- fetch this doc live, confirm the real mechanism (file
   format, discovery convention, how a persona invokes one) before treating
   "convert workflows into skills" as a real, buildable item.
5. **Subagent worktree-isolation guidance** (review item 11, "official
   Codex guidance warns against multiple write-heavy agents operating on
   the same files concurrently") -- find and quote the actual source
   text, or name plainly if this specific claim could not be independently
   located.

### Part 2 -- ground the design in this org's OWN already-proven evidence, not just the review's

Cross-check the review's diagnosis against real findings THIS session
already has, cited by SOW number, not re-derived:
- `codex-concurrent-seating-SOW-1`'s own live collision-risk and sandbox-
  parity findings -- does a message-bus/relay layer change or interact
  with that filing's own findings (the raw-file-write clobber risk, the
  sandbox not fencing remote-destructive git ops)? Name the seam if one
  exists, don't silently assume they're unrelated.
- `codex-multi-tool-adoption-SOW-9/10/11`'s own real, behaviorally-proven
  persona-loading mechanism (the working `.codex/agents/zeo-stream.toml`,
  the verbatim-quote canary technique) -- any new relay/addressing layer
  must not silently break what's already proven working; name explicitly
  whether the proposed changes are additive or would require re-verifying
  persona loading again.

### Part 3 -- does this apply to Claude Code too? (the operator's own explicit second ask)

Investigate, don't assume either way:
- Does Claude Code's own `Agent`/Task-tool subagent model have the SAME
  seat-type-vs-instance ambiguity the review diagnosed for Codex? This
  session's own `SendMessage`/`ListAgents` tools (used all session to
  resume/address specific dispatched agents by name) suggest Claude Code
  MAY already have a real instance-addressing concept Codex currently
  lacks -- verify this directly (read what `ListAgents` actually returns,
  whether it distinguishes a spawned-agent's real session/task ID from its
  persona type) rather than assume parity or difference either way.
- If Claude Code already has real instance addressing, the review's
  relay-layer proposal may be Codex-specific catch-up, not a genuinely new
  concept both tools need -- state this precisely, since it changes the
  Phase 1/2 build's actual scope.
- The operator specifically flagged liking "an MCP server that serves as a
  bridge" -- investigate concretely what an MCP server exposing `zeo`
  verbs would look like for BOTH tools (Claude Code already supports MCP
  servers as a first-class concept; Codex's own MCP support needs Part 1
  item 1's answer first) and name the real shared-vs-tool-specific shape.

### Part 4 -- produce a real `design/` filing (RULING-286's fifth genre)

Compare 2-3 real approaches per major decision point, with the evidence
gathered above, not asserted:
- Whether to build the relay layer as described, a lighter version (e.g.
  just the "resolve before spawn" doctrine rule from review item 3, with
  no message bus, if Part 1 item 3 finds the supervisor mechanism isn't
  actually buildable on real Codex), or something else Part 1's own
  findings suggest.
- Whether an MCP server is real, buildable, shared infrastructure for both
  tools, or needs a different shape per tool.
- Phasing -- the review's own 3-phase order is a reasonable starting
  point, name whether the recon changes it.

**Do not pick a final direction in this filing** -- that is a Master ruling
on the design filing, with Sparring's review sought proactively per this
session's own established standard (every design-genre fork today went
through a real Sparring round before being treated as settled).

## EXPLICITLY OUT OF SCOPE FOR THIS CHARTER

- Building the relay registry, the supervisor process, the MCP server, or
  shortened personas -- all real build work, gated on a ruling this
  charter's own design filing feeds into.
- Re-litigating RULING-351/353 (the B+C shape) or RULING-359 (session-
  branch cadence) -- if the relay layer's design turns out to genuinely
  require amending either, name that as a recommendation for the ruling to
  decide, don't silently assume or silently avoid it.
- Rewriting `docs/codex-swap.md` -- item 13's specific rewording proposal
  is real and likely correct, but lands as part of the build phase once
  ruled, not as a same-session drive-by edit to a doc this whole thread
  depends on staying accurate.

— GOVERNANCE Master, 2026-08-22
