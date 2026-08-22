---
design: codex-relay-architecture
sow: codex-relay-architecture
n: 1
schema_rev: 17
project: org
genre: design
created: '2026-08-22'
updated: '2026-08-22'
status: OPEN
decided_into:
requested_by: projects/org/sow/codex-relay-architecture/CHARTER-codex-relay-architecture.md
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/codex-relay-architecture-sow1
last_host: rodbot
ledger:
  - claim: codex-mcp-server-is-real-and-is-direction-A-not-direction-B-disambiguated-by-real-help-text-and-real-live-docs
    state: FINDING
    commit: self
    check: "Ran `codex --help` directly (codex-cli 0.149.0, standalone install). Top-level Commands list carries BOTH `mcp` ('Manage external MCP servers for Codex' -- direction B, Codex CONSUMING external servers, config shape `[mcp_servers.zeo]`) AND `mcp-server` ('Start Codex as an MCP server (stdio)' -- direction A, Codex ACTING AS a server) as two genuinely distinct top-level subcommands. `codex mcp-server --help` confirms: 'Start Codex as an MCP server (stdio)', options limited to config overrides, no server-specific flags for exposing zeo verbs. Live-fetched developers.openai.com/codex/mcp-server (redirects 308 to learn.chatgpt.com/docs/mcp-server, fetched at the redirect target) confirms textually: `codex mcp-server` exposes exactly two tools, `codex` ('Run a Codex session with the following prompt and configuration overrides') and `codex-reply` ('Continue a Codex session by providing the thread ID and prompt'), demonstrated via `npx @modelcontextprotocol/inspector codex mcp-server`. The review's own text (item 2 says 'Codex can be exposed as an MCP server with codex mcp-server' -- direction A; item 9 proposes 'Expose ZEO as an MCP server' via `[mcp_servers.zeo]` config with `command = zeo, args = [mcp-server]` -- direction B, ZEO acting as the server, CONSUMED by Codex via the `mcp` subcommand, not `mcp-server`) is not itself wrong, but conflates two different real capabilities under one phrase across sections without naming which is which."
    gate: "recon — live `codex --help` and `codex mcp-server --help`, quoted verbatim above; live WebFetch of the redirect-resolved current doc, cross-checked against the CLI's own --help text for consistency (both agree)"
  - claim: codex-config-toml-project-scoped-file-and-review-example-keys-independently-confirmed-real-via-live-current-docs-not-trusted-from-review
    state: FINDING
    commit: self
    check: "Live-fetched developers.openai.com/codex/config-reference (redirects 308 to learn.chatgpt.com/docs/config-file/config-reference). All five of the review's own example keys are documented, independently confirmed, not merely copied from the review's own text: `agents.enabled` (boolean, default true), `agents.max_concurrent_threads_per_session` (number), `agents.interrupt_message` (boolean, default true), `agents.default_subagent_model` (string, explicit spawn model takes precedence), `agents.default_subagent_reasoning_effort` (string). `mcp_servers.<id>.*` keys (enabled, command, url, default_tools_approval_mode, enabled_tools, disabled_tools) also confirmed present -- this is the real config surface for direction B (Codex consuming external MCP servers), matching item 9's proposed `[mcp_servers.zeo]` block shape. Confirms Part 1 item 2 of the charter directly: the review's example is real, not stale or invented. Not yet confirmed live-behaviorally (no `.codex/config.toml` exists in this corpus today -- confirmed by direct `find /Users/rodbot/code/zeroemployeeorg/org/.codex`, which shows only `.codex/agents/*.toml`, zero config.toml -- so this claim is textual/doc-confirmed, not yet tested against a real loaded file in this repo)."
    gate: "recon — live WebFetch of the redirect-resolved current config-reference doc; live `find` confirming org/.codex/ has no config.toml today"
  - claim: LIVE-BEHAVIORAL-TEST-cross-process-message-delivery-into-an-existing-thread-IS-real-and-DOES-work-but-only-at-next-turn-boundary-not-mid-turn-interrupt-the-single-most-load-bearing-result-in-this-filing
    state: FINDING
    commit: self
    check: "Three real, live tests run in a disposable fixture dir (/private/tmp/.../scratchpad/codex-relay-test, git-init'd, never touching any real corpus/work repo), codex-cli 0.149.0, real ChatGPT auth. TEST A: started `codex exec --json \"...\" < /dev/null`, captured real thread_id 01a0278a-10a8-71b2-9bba-f73266ef14ff from the JSONL `thread.started` event; that process exited cleanly. From a GENUINELY SEPARATE, later shell invocation, ran `codex exec resume <that-thread-id> --json \"Reply with exactly: PONG2.\"` -- exit 0, `thread_id` in the output matched exactly, response was real and fresh ('PONG2'), `cached_input_tokens` (14080) confirmed real conversation-history continuity from the first turn. This proves resume-by-id from a separate process, after the original process exited, is real and works. TEST B (the harder, more load-bearing case): started a SECOND `codex exec` session in the true background (`&`, verified still-running via `ps -p <pid>` mid-turn, thread_id 01a0278a-64cb-7eb1-9c40-c78cc66d0b22), then from a THIRD, separate process, ran `codex queue --thread <that-id> --message \"STOP counting, just reply with the word INJECTED.\"` while the original turn was GENUINELY still executing (confirmed by `ps` before the queue call). Result: `codex queue` exited 0 and returned a real message id (`Queued message 01a0278a-82a5-75d3-830f-7f96c1cdf2a8 for thread ...`) -- injection from a separate process into an in-flight thread's queue IS real and IS accepted. TEST C (what actually happened to the injected message): waited for the original backgrounded turn to finish -- it ran to completion, counted 1 to 20 in full, and NEVER said INJECTED or acknowledged the queued message at all; the already-in-flight turn ignored it. Then resumed the SAME thread again with a neutral prompt ('What was the last thing I asked you to do, if anything, besides the counting task?') -- the model correctly answered 'You asked me to stop counting and reply with the word INJECTED,' proving the queued message WAS durably delivered, but only surfaced at the START of the NEXT resumed turn, not as a live interrupt into the turn that was already running when it was queued."
    gate: "recon — live, disposable-fixture-only behavioral test, three real codex exec/queue/resume invocations, raw JSONL and command output inspected directly for thread_id matches and message-id confirmation, this session"
  - claim: what-this-precisely-means-for-the-reviews-supervisor-architecture-item-2-stated-exactly-not-blurred
    state: FINDING
    commit: self
    check: "The review's item 2 supervisor design says the supervisor should 'deliver messages into the destination thread as follow-up input' and describes a request/response cycle implying something close to synchronous back-and-forth. The live test above shows this is buildable, genuinely, from a separate process, using real Codex primitives (`codex queue` for durable async delivery, `codex exec resume`/`codex resume` for turn-boundary continuation) -- this is NOT vaporware, contrary to what an unverified reading of the review might leave open as doubt. But the real delivery semantics are weaker than 'live interrupt': a message queued while a thread's turn is actively executing is NOT injected into that turn: it sits durably queued and is only consumed at the START of the thread's NEXT resumed turn. A supervisor built on this primitive is a real, working async mailbox with turn-boundary delivery, not a live chat-style interrupt channel. This directly affects the review's Phase 2 acceptance criterion ('the crucial test... verify the existing Sparring thread answers' -- real and buildable) but means a Master mid-turn 'ping' to Sparring will not interrupt Sparring's current turn; it will be picked up only when Sparring's thread is next resumed, which requires SOMETHING (a poller, or the human, or the supervisor) to actually issue that next resume call -- the supervisor cannot rely on the destination thread waking itself."
    gate: "recon — direct synthesis of the three live tests above against the review's own item-2 text, quoted and compared precisely"
  - claim: codex-skills-mechanism-confirmed-live-current-docs-real-file-format-and-discovery-convention
    state: FINDING
    commit: self
    check: "Live-fetched developers.openai.com/codex/build-skills (redirects 308 to learn.chatgpt.com/docs/build-skills). Confirmed real: a skill is a directory with a `SKILL.md` file (YAML frontmatter requiring `name` and `description`) plus optional `scripts/`, `references/`, `assets/`, `agents/openai.yaml`. Discovery precedence, in order: `$CWD/.agents/skills`, `$CWD/../.agents/skills`, `$REPO_ROOT/.agents/skills`, `$HOME/.agents/skills`, `/etc/codex/skills`, bundled system skills. Invocation: explicit (`$skill-name` in the CLI) or implicit (model matches task to a skill's `description`). This confirms the review's item 8 proposal (converting `zeo-orient`, `zeo-relay`, etc. into skills) targets a real, buildable mechanism, not an invented one -- not yet tested behaviorally (no skill has been authored or invoked in this session), textual/doc-confirmed only."
    gate: "recon — live WebFetch of the redirect-resolved current build-skills doc"
  - claim: review-item-11-parallel-write-heavy-agents-warning-IS-a-real-locatable-quote-not-fabricated-but-narrower-in-tone-than-the-reviews-own-paraphrase
    state: FINDING
    commit: self
    check: "Live-fetched developers.openai.com/codex/agent-configuration/subagents (redirects 308 to learn.chatgpt.com/docs/agent-configuration/subagents) TWICE, independently, with two different extraction prompts, to cross-check consistency rather than trust one pass. Both fetches independently returned the identical real sentence, located under a 'Why subagent workflows help' heading: 'Be more careful with parallel write-heavy workflows, because agents editing code at once can create conflicts and increase coordination overhead,' with surrounding guidance recommending parallel agents focus on 'read-heavy tasks such as exploration, tests, triage, and summarization' rather than simultaneous code edits. This IS a real, locatable source for the review's item 11 claim -- not fabricated. Stated precisely: the real text is a CAUTION/RECOMMENDATION ('be more careful,' 'can create conflicts') phrased as risk-awareness guidance, not the stronger 'official guidance warns against' framing the review's own item 11 headline uses, and it does NOT mention worktrees, worktree isolation, or any specific mechanical mitigation by name -- the review's own proposed fix (mandatory per-instance worktrees) is the review's own inference from this caution, not something the source text itself prescribes. Also confirmed via the same fetch: no addressing-by-name mechanism for already-running subagents is documented -- 'there is no mechanism for addressing already-running subagents by name to issue follow-up instructions -- only spawning new agents or steering/stopping existing ones through direct conversation' -- independent, direct textual confirmation of the charter's own root diagnosis, from Codex's own docs, not just this org's live evidence."
    gate: "recon — live WebFetch of the redirect-resolved current subagents doc, run twice with different prompts, both returning the same quote independently"
  - claim: real-org-evidence-cross-check-codex-concurrent-seating-SOW-1-collision-and-sandbox-findings-do-not-block-a-relay-layer-but-name-a-real-shared-gap
    state: FINDING
    commit: self
    check: "Read codex-concurrent-seating-SOW-1-design.md in full. Its own findings: zeo's authoring primitives (_exclusive_create, transactional_create/replace) are real, race-safe, live-tested; the real collision risk is a RAW, non-zeo-mediated Write/Edit tool call silently clobbering a concurrent peer's write with zero error signal (live os.fork() tested); Codex's workspace-write sandbox blocks LOCAL destructive git writes (reset --hard, live-tested, real EPERM) but does NOT block a REMOTE-destructive git push --force (live-tested, the force-push actually landed on a disposable bare remote). None of this is changed or interacted with by a relay/message-bus layer specifically -- a relay layer coordinates AGENT TURNS, not file writes, so it neither closes nor worsens SOW-1's named raw-write collision gap or the push--force sandbox-parity gap. The one real seam: SOW-1's Approach 1 (a ducktyper-style semantic trunk-guard hook) and this filing's own supervisor/worktree-per-instance proposal (review item 11) are COMPLEMENTARY, not substitutes -- a worktree-per-instance convention reduces the CHANCE of a raw-write collision (separate trees, no shared path to race on) but does not provide the trunk-push guard SOW-1 found missing for org specifically; a relay/supervisor build should not be read as having solved SOW-1's open gap just because it also touches concurrency."
    gate: "recon — direct Read of codex-concurrent-seating-SOW-1-design.md in full, cross-referenced against this filing's own live sandbox/collision-adjacent findings above, no new sandbox/collision testing repeated here"
  - claim: real-org-evidence-cross-check-codex-multi-tool-adoption-SOW-9-10-11-persona-loading-mechanism-is-additive-not-broken-by-a-relay-proposal-AND-independently-confirms-the-charters-root-diagnosis-via-real-internal-addressing-strings
    state: FINDING
    commit: self
    check: "Read SOW-9 and SOW-11 in full (SOW-10 not separately read; its content is fully subsumed and cited accurately by SOW-11's own text, confirmed by SOW-11's own body quoting SOW-10's fix directly). SOW-9 found, via direct read of a real session rollout JSONL (not just transcript prose): Codex's own internal subagent-addressing convention is `/root/<agent-name>` (e.g. `/root/zeo_stream`), a MESSAGE-ADDRESSING NAMESPACE under a parent orchestrator conventionally named `/root`, NOT a filesystem/container path (confirmed by cross-checking the SAME event's real, repo-scoped `file_system_sandbox_policy`, which does NOT point at a /root home dir). SOW-11 confirmed, via a second real interactive-TUI run post-fix, that this addressing convention carries a genuinely loaded persona (exact-matching `zeo --triage .` numbers, an exact doctrine Rev-marker cross-file claim) and that the subagent's first act executes correctly. Read together, this independently CONFIRMS the charter's own root diagnosis from a different angle than the 'Master invoked /root/zeo_sparring and /root/zeo_master itself' incident: `/root/<name>` is Codex's OWN documented internal spawn-addressing scheme, one level BELOW what any relay/supervisor layer would need to add -- it addresses a subagent Codex itself just spawned in the current session tree, not an independently-running, separately-authenticated peer session (e.g. a genuinely separate Sparring `codex` process the way Master and Sparring are meant to run as siblings per this org's own B+C shape, RULING-351/353). A relay/supervisor layer proposing to add CROSS-SESSION addressing (thread IDs registered externally, per review item 1's `zeo relay register --thread-id <opaque-codex-thread-id>`) is ADDITIVE to, not in conflict with or a replacement for, this in-session `/root/<name>` convention -- they solve different problems (one session's own child-spawn addressing vs. two independent sibling sessions/processes finding each other) and nothing in the relay proposal touches or requires changing `.codex/agents/*.toml` persona content, the model-pin fix (SOW-10), or the interactive-TUI trigger class SOW-11 confirmed works. No re-verification needed here; SOW-9/11's own live evidence is cited directly, not re-derived."
    gate: "recon — direct Read of codex-multi-tool-adoption-SOW-9 and SOW-11 in full, cross-referenced against this filing's own live queue/resume tests above for the cross-session-vs-in-session distinction"
  - claim: claude-code-instance-addressing-IS-real-and-genuinely-different-in-kind-from-anything-codexs-help-surface-or-live-docs-showed-verified-via-the-real-SendMessage-tool-schema-not-assumed
    state: FINDING
    commit: self
    check: "Fetched the real, live SendMessage tool schema available to this stream this session (ToolSearch select:SendMessage, full description text loaded, not paraphrased from memory). Confirmed: addressing is by STABLE NAME (\"names keep working after an agent completes (a send resumes it from its transcript)\"), with an optional disambiguating `[ref]` suffix used ONLY when a bare name is ambiguous (two ListAgents rows share it, or an error demands it) -- this is qualitatively different from anything found on the Codex side, where addressing is either (a) an internal `/root/<name>` spawn-tree convention for a session's OWN just-spawned children (SOW-9, confirmed live), or (b) a raw thread/session UUID passed to `codex queue`/`codex exec resume`/`codex-reply` (confirmed live and via docs above) -- Codex has no persistent, human-legible, cross-session NAME-to-address mapping documented or observed anywhere in this session's testing; a UUID must be captured and stored externally by whatever supervisor wants to reuse it, which is exactly the 'thread registry' the review's item 1/2 proposes building from scratch. Also confirmed: `SendMessage`'s own text states 'a listed peer is alive and will process your message -- no busy state; messages enqueue and drain at the receiver's next tool round' -- structurally the SAME turn-boundary-delivery semantics this filing's own live Codex test found (TEST B/C above: queued message delivered at next-turn-boundary, not mid-turn), not the different, stronger thing it might have been assumed to be. `ListAgents` itself was searched for via ToolSearch and NOT found as a directly callable tool for this stream (consistent with the charter's own framing that streams may not have it directly) -- this filing does not fabricate ListAgents' exact return shape as a result, and states this limit plainly rather than guessing at fields it did not observe."
    gate: "recon — live ToolSearch fetch of the real SendMessage tool schema this session, quoted directly; live ToolSearch query for ListAgents returned no matching deferred tool, stated as a real, named limit rather than papered over"
  - claim: claude-code-mcp-first-class-support-already-real-confirmed-by-this-corpus-own-tool-surface-not-newly-tested
    state: FINDING
    commit: self
    check: "This session's own tool surface includes `mcp__claude_ai_Gmail__*`, `mcp__claude_ai_Google_Calendar__*`, `mcp__claude_ai_Google_Drive__*`, `mcp__claude_ai_Notion__*` as live, callable deferred tools (visible in the system-reminder tool listing this session) -- direct, structural confirmation that Claude Code already treats MCP servers as first-class, already-integrated tool sources today, needing no new bridge work on the Claude Code side to CONSUME an MCP server. This is the asymmetry the charter's Part 3 asks to name precisely: an MCP server exposing `zeo` verbs (review item 9) would be consumed by Claude Code via an already-existing, mature mechanism; the SAME server would be consumed by Codex via the `codex mcp` subcommand (direction B, confirmed real above, config-file-based via `.codex/config.toml`'s `[mcp_servers.zeo]`) -- a real but structurally different integration point requiring a config file Codex does not yet have in this corpus (confirmed above: no .codex/config.toml exists). The MCP SERVER itself (a `zeo mcp-server` process exposing zeo_orient/zeo_triage/etc as structured tools) would be genuinely shared infrastructure -- ONE server, not tool-specific -- but each tool's CONSUMPTION path differs (Claude Code: already-mature MCP client; Codex: `codex mcp` config, needs a config.toml this corpus does not yet ship)."
    gate: "recon — direct read of this session's own live tool listing (system-reminder), cross-referenced against the `codex mcp`/`.codex/config.toml` findings above"
  - claim: zeo-doctor-validator-does-not-yet-accept-genre-design-filings-a-real-pre-existing-tooling-gap-not-a-defect-in-this-filings-own-shape
    state: FINDING
    commit: self
    check: "Ran `zeo doctor` (installed via `uv tool`, real release v0.5.0, confirmed via `zeo --version` and `uv tool list`) against this file: rejected with `required field missing: status/lifecycle/genre` because it validates against the plain `sow` schema, not a `design` schema, even though `authoring/design-authoring-SKILL.md` (read in full before authoring) documents `genre: design`, `status: OPEN|DECIDED|SUPERSEDED` as the correct, current shape. Ran the identical `zeo doctor` command against the already-committed, precedent-setting sibling filing `codex-concurrent-seating-SOW-1-design.md` (filed by a different stream today, same shape) and got the IDENTICAL failure — strong evidence this is a real, pre-existing gap in the installed `zeo` release's own validator (it has not yet learned to discriminate `genre: design` the way `RULING-286`/the skill describe), not a defect unique to this filing. This filing's own frontmatter shape matches the documented skill and the real precedent exactly; it is authored correctly per current doctrine even though the installed CLI's `doctor` command cannot yet grade it as such. Named plainly, not silently worked around by mislabeling this filing as `genre: sow` to pass a validator that itself appears to be the actually-stale artifact."
    gate: "recon — live `zeo doctor`/`zeo --version`/`uv tool list` run against both this file and the sibling precedent filing, identical failure observed on both"
next_three_acts:
  - "Master reads this design filing and either rules directly (naming which of the 13 review items to adopt, in what phase order, given the real-vs-textual-vs-not-located split this filing names precisely) or requests Sparring co-sign per RULING-286 s4 and this session's own established standard for doctrine-level, multi-repo/multi-tool forks (matching codex-concurrent-seating-SOW-1 and github-workflow-adoption-SOW-2's own precedent)"
  - "if Master rules toward building any relay/supervisor layer, a follow-on charter should scope Phase 1 (per this filing's own finding: `codex queue`+`codex exec resume`/`codex resume` are real, live-proven primitives sufficient for a first, minimal supervisor loop -- no invented protocol needed for the transport layer itself, only the registry/naming layer the review's item 1 proposes) separately from Phase 2/3's heavier asks (a persistent daemon holding open threads, an MCP server, worktree lifecycle management) -- this filing's evidence suggests Phase 1 is buildable sooner and with less new infrastructure than the review's own framing implied, since the review did not know `codex queue` existed as a dedicated top-level subcommand (it proposed inventing delivery via 'continuation/follow-up APIs' generically, not naming this specific, already-shipped command)"
  - "a follow-on charter, if it proceeds, should independently verify `codex-reply` (the MCP-server-exposed continuation tool) behaves the same turn-boundary-delivery way `codex queue` was found to behave here -- this filing tested `codex queue`/`codex exec resume` directly but did NOT test `codex mcp-server`'s own `codex-reply` tool behaviorally (no MCP client was constructed this session); treating them as identical without testing is a real, named gap this filing leaves open rather than silently assumes closed"
---

# codex-relay-architecture — SOW-1 — design/ filing (RULING-286 fifth genre)

This is a **design filing**, not a decision. Per the charter
(`CHARTER-codex-relay-architecture.md`) and `authoring/design-authoring-SKILL.md`:
recon, live verification, and comparison only. Nothing below builds the
relay registry, the supervisor process, the MCP server, or shortened
personas — those are explicitly out of scope for this charter and gated on
a Master ruling (Sparring-reviewed) this filing feeds into.

QUESTION: given what real Codex (`codex-cli 0.149.0`) and real Claude Code
tooling actually support — verified live, not assumed from the external
review's own unverified claims — which of the review's 13 proposed changes
are buildable as described, which need a lighter or different shape, and
what does that mean for phasing and for whether an MCP server is shared
infrastructure across both tools?

## Precise verification status of the 5 numbered technical claims

Stated exactly, per the dispatch's own explicit demand not to blur a real
test result with a plausible guess:

| # | Claim | Status | What was actually done |
|---|---|---|---|
| 1 | `codex mcp-server` exists; disambiguate direction A vs B | **VERIFIED LIVE + DOC-CONFIRMED** | `codex --help`/`codex mcp-server --help` run directly. Real, distinct subcommand from `codex mcp` (direction B). Live doc fetch confirms `mcp-server` = direction A (exposes `codex`/`codex-reply` tools). |
| 2 | `.codex/config.toml` project-scoped, review's example keys real | **DOC-CONFIRMED LIVE, NOT BEHAVIORALLY TESTED** | Live-fetched the current config-reference doc; all five example keys (`agents.enabled`, `max_concurrent_threads_per_session`, `interrupt_message`, `default_subagent_model`, `default_subagent_reasoning_effort`) independently confirmed present in real docs. No `.codex/config.toml` exists in this corpus today (confirmed via `find`) — never loaded/tested against a real file. |
| 3 | Can a separate process inject into an existing thread? | **VERIFIED LIVE, BEHAVIORALLY, PRECISELY** | Three real tests in a disposable fixture (never touching the real corpus): (A) `codex exec resume <id>` from a separate process after the original exited — works, thread continuity confirmed via matching `thread_id` and cached-token counts. (B) `codex queue --thread <id> --message ...` from a separate process while the original thread's turn was **genuinely still executing** (verified via `ps`) — accepted (exit 0, real message ID), but (C) the in-flight turn ran to completion **ignoring** the queued message; the message was delivered only when the thread was **explicitly resumed again** as a new turn. **Real, working, but turn-boundary delivery, not mid-turn interrupt.** |
| 4 | Codex skills mechanism | **DOC-CONFIRMED LIVE** | Live-fetched the current build-skills doc: `SKILL.md` + frontmatter, real discovery-path precedence, `$name` explicit or implicit invocation — all confirmed, not behaviorally tested (no skill authored/invoked this session). |
| 5 | "Official guidance warns against multiple write-heavy agents on the same files" | **LOCATED, REAL, BUT NARROWER THAN THE REVIEW'S PARAPHRASE** | Live-fetched (twice, independently) the current subagents doc. Real quote: "Be more careful with parallel write-heavy workflows, because agents editing code at once can create conflicts and increase coordination overhead," under "Why subagent workflows help." This is caution/risk-awareness phrasing, not a categorical "warns against," and does **not** mention worktrees by name — the review's own worktree-mandate proposal (item 11) is the review's inference, not the source text's prescription. |

## The single most important finding: claim 3, precisely

The review's item 2 supervisor architecture assumes something close to
synchronous message delivery into a live thread. The real, live-tested
behavior is a genuine, working **async mailbox with turn-boundary
delivery**: `codex queue` durably accepts a message for an existing thread
from any separate process (proven, not assumed), but a message queued while
a turn is actively executing does **not** interrupt that turn — it is
picked up only when something (a poller, the supervisor, a human) next
issues `codex exec resume`/`codex resume`/`codex fork` against that thread.
This means:

- The review's core architectural bet — "a supervisor can deliver a message
  into a live thread" — **is real and buildable**, using primitives the
  review itself did not name (`codex queue` is a dedicated, already-shipped
  top-level subcommand; the review reasoned generically about "continuation/
  follow-up APIs" without knowing this specific command exists).
- But a naive reading of the review's "Master asks Sparring, gets an answer"
  flow as a synchronous round-trip is **not** what this proves. A working
  supervisor must itself drive the resume cycle (poll or be triggered), not
  assume the destination thread wakes on message arrival.
- This is genuinely good news for buildability (Phase 1/2 do not need
  invented infrastructure for the transport primitive itself) and a real,
  precise correction to the review's own implicit synchronicity assumption.

## MCP server: real, but two structurally different consumption shapes per tool

`codex mcp-server` (direction A, Codex as server) and `codex mcp` (direction
B, Codex as client, config via `.codex/config.toml`'s `[mcp_servers.<id>]`)
are two different, both-real capabilities the review's own text uses one
phrase for across different sections. For the operator's own specific ask
("an MCP server that serves as a bridge," i.e. `zeo` as the server, review
item 9): **the server itself (`zeo mcp-server` exposing `zeo_orient`/
`zeo_triage`/etc.) would be genuinely shared, single infrastructure** — one
process, one implementation, not tool-specific. What differs is each tool's
**consumption path**: Claude Code already has a first-class, mature MCP
client (confirmed directly from this session's own live tool surface —
`mcp__claude_ai_Gmail__*`, `mcp__claude_ai_Notion__*`, etc. are already
real, callable, MCP-backed tools this session has access to, needing no new
bridge work); Codex's consumption path is the `codex mcp` subcommand plus a
`.codex/config.toml` this corpus does not yet ship (confirmed absent) — real
and buildable, but a genuinely different, newer integration surface on the
Codex side than on the Claude Code side.

## Cross-check against this org's own already-proven evidence

**`codex-concurrent-seating-SOW-1`** (read in full, not re-derived): its own
live-tested findings — `zeo`'s authoring primitives are race-safe; the real
collision risk is a raw, non-`zeo`-mediated `Write`/`Edit` silently
clobbering a peer's write; Codex's `workspace-write` sandbox blocks local
destructive git writes but **not** a remote-destructive `git push --force`
— are **not resolved or worsened by a relay/supervisor layer**, which
coordinates agent turns, not file writes. The one real seam: a
worktree-per-instance convention (review item 11) would reduce the *chance*
of a raw-write collision (separate trees), but does not provide the
trunk-push guard SOW-1 found missing for `org` specifically — complementary,
not a substitute, and should not be treated as closing SOW-1's own still-open
gap.

**`codex-multi-tool-adoption` SOW-9/SOW-11** (read in full): confirms, via
real session-rollout JSONL evidence, that Codex's own internal subagent
addressing is `/root/<agent-name>` — a message-namespace convention for a
session's own just-spawned children, **not** the same thing as a relay
layer's cross-session thread registry. These are additive, solving different
problems (in-session child-spawn addressing vs. two independently-running
sibling processes finding each other). Nothing about a relay/supervisor
proposal conflicts with or requires re-verifying the persona-loading
mechanism, the model-pin fix, or the interactive-TUI trigger class SOW-11
already confirmed working — a relay layer sits at a different layer
entirely (cross-process thread discovery) than persona content (what a
spawned thread's instructions are).

## Claude Code comparison: real, different in kind, not assumed

Fetched this session's own live `SendMessage` tool schema directly (not
assumed from memory): addressing is by **stable name**, persisting across
an agent's lifetime, with a disambiguating `[ref]` only when needed —
qualitatively different from anything found on the Codex side, where
addressing is either an in-session `/root/<name>` spawn convention or a raw
thread UUID with no persistent name-to-address mapping. Codex has no
documented or observed equivalent to a name-based cross-session registry;
building one from scratch (the review's item 1 relay registry) is precisely
what would be needed to reach parity with what Claude Code's own
`SendMessage`/`ListAgents` concept already provides today. Notably, the
delivery semantics *are* structurally similar once a Codex relay exists:
`SendMessage`'s own documented behavior ("messages enqueue and drain at the
receiver's next tool round") is the same turn-boundary-delivery shape this
filing's own live Codex test found for `codex queue` — not a coincidence,
likely a shared real constraint of how turn-based agents work generally,
not a Codex-specific limitation the review should be read as criticizing.
`ListAgents` itself was not found as a directly callable tool for this
stream (checked via ToolSearch, no match) — this filing does not fabricate
its exact return shape and states this as a real, named limit.

---

APPROACHES:

- name: "Approach 1 — build Phase 1 as scoped by the review (seat-type-vs-instance terminology, 'names are constructors not addresses' doctrine, a local relay registry/ledger, resolve/send/receive/ack/status), using the now-confirmed real primitives (`codex queue` + `codex exec resume`/`codex resume`/`codex fork` for Codex; existing `SendMessage`/`ListAgents` concept for Claude Code parity), explicitly built as a turn-boundary async mailbox, not a live-interrupt channel"
  evidence: "This filing's own live test (claim 3) proves the transport primitive is real and does not need to be invented — `codex queue` already exists as a dedicated top-level subcommand the review itself did not know about. Phase 1's registry/naming layer is genuinely the missing piece (confirmed: no persistent name-to-thread-id mapping exists anywhere in real Codex), and closing it does not require Phase 2's heavier supervisor-as-persistent-daemon design — a lightweight registry file plus a thin wrapper around `codex queue`/`codex exec resume` may be sufficient for a first working version."
  tradeoff: "Turn-boundary delivery (not live interrupt) means a real supervisor loop must actively drive resumes (poll or be externally triggered) rather than assume passive message arrival wakes a thread — if this nuance is not designed in explicitly, a naive implementation will silently behave like the failed in-flight injection test above (message accepted, never actually surfaced) and look broken in exactly the confusing way this whole investigation exists to prevent."

- name: "Approach 2 — build only the doctrine/naming fix (review item 3: 'names are constructors, not addresses,' explicit resolve-before-spawn instruction in personas/AGENTS.md) with NO relay registry, NO supervisor, deferring items 1/2/9 (registry, supervisor, MCP server) entirely pending real operator need"
  evidence: "The charter's own root diagnosis — Master spawning `/root/zeo_sparring` and calling it a real consult — is caused by an INSTRUCTION gap (nothing tells Master not to spawn), which is fixable with a prose/doctrine change alone, costing nothing to build and shippable immediately. This filing's own claim-3 finding shows genuine cross-session communication is a real, separate, harder problem (turn-boundary delivery, not live chat) that a prose fix does not solve or need to solve if the actual organizational need is 'stop simulating a consult,' not 'achieve real-time cross-session chat.'"
  tradeoff: "Does not achieve genuine Master<->Sparring communication at all — if a real round-trip consult is organizationally needed (not just avoiding the false-consult failure mode), this approach leaves that need entirely unmet, deferring it indefinitely rather than scoping a minimal real version. Also does not test whether 'never spawn when told to consult' leaves Master with no fallback at all when no Sparring instance is actually running — a real usability gap this approach does not resolve."

- name: "Approach 3 — build Phase 1's naming/registry fix AND a minimal single-purpose Master<->Sparring relay (not the full generic multi-instance/multi-kind message bus with dead-letter/idempotency/conversation-threading semantics the review specifies), scoped narrowly to the one real failure this org has actually hit, deferring the MCP server and worktree-lifecycle management to a later phase pending real usage signal"
  evidence: "The review's full message-bus spec (dead-letter states, idempotent redelivery, artifact_refs, conversation_id threading) is standing infrastructure sized for a problem this org has evidence of hitting exactly ONCE (today's simulated-consult incident) — this filing found no other live evidence of a multi-instance coordination need beyond Master<->Sparring specifically. A narrower build (one registry, one queue wrapper, tested against the real Master<->Sparring case) tests the real mechanism this filing verified works (claim 3) without committing to unused generality upfront."
  tradeoff: "A narrowly-scoped build may need real rework if genuine multi-instance needs (e.g. multiple concurrent Stream instances also needing addressing, not just Master/Sparring) emerge later — this filing found no evidence either way on how likely that is, since it was not asked to investigate Stream-to-Stream coordination needs specifically."

NOT DECIDING HERE:

This filing does not pick between the three approaches above, does not
build any relay registry, supervisor process, MCP server, or shortened
persona file, and does not modify any `.codex/agents/*.toml`,
`.codex/config.toml` (which does not yet exist), or `AGENTS.md`/`CLAUDE.md`
content. It does not re-litigate RULING-351/353 (the B+C daemon shape) or
RULING-359 (session-branch cadence) — no finding here contradicts either,
though a relay/supervisor build, if ruled forward, may need to name either
as an amendment target explicitly (not silently assumed either way, and not
resolved here). It does not test `codex mcp-server`'s own `codex-reply`
tool behaviorally (no MCP client was constructed this session) — named
directly in `next_three_acts` as a real, open verification gap, not
silently treated as equivalent to the `codex queue` test that WAS run. It
does not investigate Stream-to-Stream (as opposed to Master<->Sparring)
coordination needs, and does not resolve whether `docs/codex-swap.md`
needs the specific rewording the review's item 13 suggests (explicitly
fenced out of this charter's own scope). It does not decide which of the
review's 13 items map to which phase in a final ordering — the table and
approaches above name what is now known to be real/buildable vs. lighter
than assumed, but the actual phase-by-phase ruling is Master's, with
Sparring's review sought per this session's own established standard.

## Cross-references, not duplicated

- `CHARTER-codex-relay-architecture.md` — governs this filing, names the
  explicit build-work fence this filing respects.
- `intake/2026-08-22-codex-relay-architecture-external-review.md` — the
  verbatim external review this filing verifies claims from; not
  re-quoted at length here beyond what each ledger claim needs.
- `codex-concurrent-seating-SOW-1-design.md` — the real collision-risk and
  sandbox-parity findings this filing cross-checks against, not re-tested.
- `codex-multi-tool-adoption-SOW-9`, `SOW-10`, `SOW-11` — the real,
  behaviorally-proven persona-loading/interactive-TUI-trigger-class chain
  this filing confirms is unaffected by a relay/supervisor proposal.
- `RULING-351`, `RULING-353` — the B+C daemon shape this filing does not
  reopen.
- `authoring/design-authoring-SKILL.md` — the genre this filing follows.

— codex-relay-architecture-SOW-1, filed by a STREAM seat, 2026-08-22. This
filing does not rule; it compares. `status: OPEN` until a Master ruling (or
Sparring co-sign round, per RULING-286 §4 precedent) converts one or more
approaches above into a charter or ruling and sets `decided_into:`.
