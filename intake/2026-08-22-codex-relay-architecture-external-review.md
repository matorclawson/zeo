---
intake: 2026-08-22-codex-relay-architecture-external-review
project: org
genre: intake
created: 2026-08-22
status: PROMOTED
converted_to: ruling/RULING-361-codex-relay-architecture-scoped-doctrine-fix-now-minimal-relay-deferred-mcp-later.md
---

CLOSED (2026-08-22, Master): this intake's own `DONE WHEN` -- "a Master ruling
exists (Sparring-reviewed...) naming which of the 13 proposed changes this org
adopts, in what phase order, and which it declines" -- is satisfied in full by
`RULING-361`, filed the same day via
`projects/org/sow/codex-relay-architecture/CHARTER-codex-relay-architecture.md`
and `codex-relay-architecture-SOW-01-recon-verification-design-filing-comparing.md`
(the real, live-behaviorally-verified recon this intake's own `DONE WHEN`
required before any ruling). Sparring's review preceded the ruling, per this
intake's own stated bar. No further action owed on this filing.
WHAT: an external Codex session, asked to review this org's real Codex
integration (main@e51bc74cefed42bdf6d082b9d24f19c7186b5d2f, citing the real
`codex-agents/*.toml` personas, `scaffold.py`, and `docs/codex-swap.md`),
diagnosed a structural gap this session's own live evidence independently
already surfaced today: Master "communicating with Sparring" inside one
Codex session is Master SPAWNING A NEW SUBAGENT of the `zeo-sparring` seat
TYPE, not delivering a message to an already-running Sparring INSTANCE --
because `zeo-master`/`zeo-sparring` are agent-type names, not runtime
addresses, and nothing in this org's tooling distinguishes the two. The
review proposes 13 numbered changes: a real relay/message-bus layer
(register/send/receive/ack/status), a Codex supervisor process holding
persistent thread IDs, an explicit "seat names are constructors, not
addresses" doctrine line, `.codex/config.toml`, shortened personas (moving
historical narrative to docs/rulings, keeping only identity/authority/
first-act/relay-contract in the persona itself), Codex skills for reusable
workflows, an MCP server exposing `zeo` verbs as structured tools instead
of shell calls, mechanical (not just prose) authority enforcement, one
worktree per live instance, and real behavioral (not just file-existence)
Codex integration tests. Operator asked, live, for all three: (1) file this
feedback, (2) discuss it with Sparring, (3) build it -- and separately asked
to evaluate whether the same relay/MCP-bridge idea applies to Claude Code
too, naming the MCP-server-as-bridge idea as something they like specifically.
WHY: today's session independently, behaviorally hit the exact failure this
review names -- a Codex Master transcript said "SPARRING and MASTER
converge on the same next move" after invoking `/root/zeo_sparring` and
`/root/zeo_master` itself, in one session, with no real second seat
involved. This is not a hypothetical architecture critique; it is a
diagnosis of something this org already paid for once today.
DONE WHEN: a Master ruling exists (Sparring-reviewed, given the doctrine-
level and multi-repo/multi-tool scope) naming which of the 13 proposed
changes this org adopts, in what phase order, and which it declines --
grounded in real investigation of this org's actual Codex/Claude Code
capabilities, not the external review's own claims taken uncross-checked
(some review claims cite Codex's live docs directly and should be spot-
verified the same way this session verified `codex --help`/`codex exec
--help` output all day; a few -- e.g. `codex mcp-server`,
`.codex/config.toml`'s exact schema -- were not independently confirmed by
this session before filing and need to be before anything is built on top
of them).
NOT THIS: this intake does not itself authorize building the relay layer,
the supervisor process, or the MCP server -- those are real, standing
infrastructure (a new persistent process, a new message-durability
contract) and need the same charter -> investigate -> rule -> build
sequence as everything else today, not a direct build from an unreviewed
external opinion. It also does not retroactively re-litigate anything
already ruled today (RULING-351/353's B+C shape, RULING-359's session-
branch cadence) -- if this proposal's relay layer changes what those
rulings assumed, that is named as an amendment target, not silently
overridden.

FULL TEXT, verbatim, preserved for the record (do not paraphrase from this
copy in any later filing -- re-fetch or re-quote from here, this is the
primary source):

---BEGIN VERBATIM EXTERNAL REVIEW---
I inspected the current `main` branch at commit `e51bc74`. You have already
made a meaningful start—`AGENTS.md` scaffolding, `.codex/agents/*.toml`,
Codex swap documentation—but the current implementation still treats Codex
too much like Claude Code with different file formats.

The most important finding is:

> `zeo-master` and `zeo-sparring` are currently Codex agent types, not
> persistent agent identities.

When Master says "communicate with `zeo-sparring`," Codex correctly
interprets that as:

> Spawn a new subagent using the `zeo-sparring` configuration.

It has no basis for interpreting it as:

> Find the already-running independent Sparring session and deliver this
> message to it.

That distinction is the root of your problem.

## What you have now

The repository currently provides:

* An `AGENTS.md` bridge to `CLAUDE.md`.
* Three custom Codex agent definitions:
  * `zeo-master`
  * `zeo-stream`
  * `zeo-sparring`
* Doctrine describing their authority.
* An artifact-based inbox through SOWs, rulings and `zeo --inbox`.
* A Codex swap guide built around interactive Codex and `codex exec`.

Relevant files:
* Codex Master persona:
  src/zero_employee/scaffold_templates/codex-agents/zeo-master.toml
* Codex Sparring persona:
  src/zero_employee/scaffold_templates/codex-agents/zeo-sparring.toml
* Codex Stream persona:
  src/zero_employee/scaffold_templates/codex-agents/zeo-stream.toml
* Codex swap guide: docs/codex-swap.md
* Scaffolding implementation: src/zero_employee/scaffold.py

## 1. Build a real relay layer

This should be your highest priority.

You need to distinguish three concepts explicitly:

| Concept         | Example                 | Meaning                                   |
| --------------- | ----------------------- | ------------------------------------------|
| Seat type       | `zeo-sparring`          | Instructions used when creating an agent  |
| Seat instance   | `sparring-20260822-01`  | One running instance of that seat         |
| Runtime address | Codex thread/session ID | Where a message can actually be delivered |

Right now, only the first exists.

I would add a first-class relay protocol:

```bash
zeo relay register \
  --seat sparring \
  --instance sparring-20260822-01 \
  --runtime codex \
  --thread-id <opaque-codex-thread-id>

zeo relay send \
  --from master-20260822-01 \
  --to sparring-20260822-01 \
  --kind review-request \
  --body-file request.json

zeo relay receive --instance sparring-20260822-01
zeo relay ack --message <message-id>
zeo relay status
```

Each message should carry something like:

```json
{
  "message_id": "msg_01",
  "conversation_id": "round_351",
  "from_instance": "master-20260822-01",
  "to_instance": "sparring-20260822-01",
  "kind": "review-request",
  "created_at": "2026-08-22T04:30:00Z",
  "reply_to": null,
  "requires_ack": true,
  "artifact_refs": [
    "ruling/RULING-351.md"
  ],
  "body": "Review the proposed ruling against doctrine."
}
```

Important properties:
* Atomic writes.
* Unique message IDs.
* Delivery acknowledgement.
* Idempotent redelivery.
* `reply_to` and `conversation_id`.
* Named sender and recipient instances.
* Artifact references rather than copying large files.
* A dead-letter state after repeated delivery failures.
* A complete audit trail.

Your current SOW/ruling inbox is valuable, but it is an artifact inbox—not
a runtime message bus. Keep both:
* Relay messages coordinate active agents.
* SOWs and rulings remain durable organizational truth.

## 2. Add a Codex supervisor

A filesystem mailbox alone will not wake or steer two Codex sessions.
Something still needs to deliver messages to the live threads.

For actual Master <-> Sparring communication, create a small supervisor
around the Codex App Server, SDK, or MCP server:

```
ZEO supervisor
  -> Master Codex thread (send review request) -> ZEO relay ledger
  -> ZEO relay ledger -> Sparring Codex thread (deliver follow-up)
  -> Sparring Codex thread (return verdict) -> ZEO relay ledger
  -> ZEO relay ledger -> Master Codex thread (deliver response)
```

The supervisor should:
1. Start or attach to one persistent Master thread.
2. Start or attach to one persistent Sparring thread.
3. Store their thread IDs against ZEO instance IDs.
4. Read outbound relay messages.
5. Deliver them into the destination thread as follow-up input.
6. Record acknowledgement and response.
7. Restart or resume a thread safely after failure.

Codex can be exposed as an MCP server with `codex mcp-server`, and its
documented orchestration surfaces support continuing existing Codex
conversations. That is much closer to the architecture you need than
relying on natural-language references to an agent name. (Official Codex
MCP-server guidance: developers.openai.com/codex/mcp-server)

A potential UX:

```bash
zeo relay start \
  --master zeo-master \
  --sparring zeo-sparring \
  --project org
```

This should be the preferred way to run the two durable seats.

## 3. Explicitly prohibit "spawn by destination name"

Add this to the root `AGENTS.md` and both personas:

> `zeo-master`, `zeo-sparring`, and `zeo-stream` name seat types. They are
> not addresses of already-running instances. If a destination instance is
> registered in `zeo relay status`, send through `zeo relay`; do not spawn
> another agent with the destination's seat name.

For Master:
```
Before spawning zeo-sparring:
1. Run `zeo relay resolve --seat sparring --json`.
2. If an active instance exists, send to that instance.
3. Spawn a new Sparring instance only when none exists and the task
   explicitly requires creating one.
4. Never interpret "ask Sparring" as permission to spawn an additional
   Sparring.
```

For Sparring:
```
Never spawn Master.
Resolve the active Master instance and reply through the relay. If no
Master instance is registered, file the message as undeliverable and stop.
```

This alone will prevent the specific failure you are seeing—but it will
not create live communication until the supervisor exists.

## 4. Do not run Master and Sparring as siblings without an orchestrator

Codex's native multi-agent workflow is hierarchical: a parent spawns
subagents, routes follow-ups, waits for results; agent names select
configurations for spawned threads. That is useful for Master -> temporary
Stream delegation. Codex officially describes custom agents as
configurations loaded into spawned sessions, and the parent handles
routing and steering. (Official subagent documentation:
developers.openai.com/codex/agent-configuration/subagents)

Two valid execution models:

Model A -- one Codex orchestrator: a root orchestrator with persistent
Master child, persistent Sparring child, temporary Stream children. Easy
with native subagents, but the root orchestrator -- not Master -- is
technically the highest runtime authority.

Model B -- ZEO supervisor: a ZEO supervisor with independent Master thread,
independent Sparring thread, independent Stream threads. Better matches
this org's organizational theory. Recommended.

## 5. Add `.codex/config.toml`

You install `.codex/agents/*.toml`, but no project-scoped Codex
configuration. At minimum:

```toml
[agents]
enabled = true
max_concurrent_threads_per_session = 8
interrupt_message = true
```

You may also want sensible default models and efforts, though omitting
model pins from distributable templates is reasonable if entitlement
portability matters:

```toml
[agents]
default_subagent_model = "gpt-5.6-terra"
default_subagent_reasoning_effort = "medium"
```

Then give important reasoning seats their own settings: Master (stronger
model, high/xhigh reasoning), Sparring (strong model, high reasoning,
preferably read-only where possible), Stream (medium/high depending on
task), Explorer/verifier (faster model). Codex officially supports
project-level `.codex/config.toml`, concurrency settings, and custom-agent
settings such as model, effort, sandbox, MCP servers and skills. (Official
configuration reference: developers.openai.com/codex/config-reference)

## 6. Make `AGENTS.md` genuinely Codex-native

The current implementation symlinks `AGENTS.md -> CLAUDE.md`. That obtains
basic instruction parity, but it perpetuates Claude as the canonical
runtime abstraction. Instead:

```
governance/GOVERNANCE.md       tool-neutral doctrine
AGENTS.md                      concise Codex entrypoint
CLAUDE.md                      concise Claude entrypoint
GEMINI.md                      concise Gemini entrypoint
```

`AGENTS.md` should contain: exact first command, repository map,
role/relay selection rules, build and verification commands, worktree
rules, "done" definition, routing to longer doctrine documents, explicit
warning that custom-agent names are constructors, not addresses. Keep it
compact -- Codex concatenates applicable `AGENTS.md` files and has a
default instruction-byte ceiling, so loading operational history into
every session eventually becomes counterproductive. (Official AGENTS.md
guidance: developers.openai.com/codex/agent-configuration/agents-md)

## 7. Shorten the Codex personas substantially

The current TOML personas contain large amounts of historical explanation:
RULING-351 background, SOW-5/SOW-8 installation history, brew versus
standalone findings, trigger-class caveats, repeated statements about
human-in-the-loop operation. That history belongs in documentation and
rulings, not every spawned agent's developer instructions.

A persona should mostly contain: identity, authority, first action,
allowed work, forbidden work, relay behavior, exit/delivery contract,
verification contract. Example reduced Sparring persona:

```toml
name = "zeo-sparring"
description = "Independent doctrine reviewer. Reviews rulings and Master
decisions; never implements or spawns work."
sandbox_mode = "read-only"
model_reasoning_effort = "high"

developer_instructions = """
You are the Sparring seat.

FIRST ACT:
1. Run `zeo orient --json`.
2. Run `zeo relay whoami --json`.
3. Run `zeo relay receive --instance $ZEO_INSTANCE_ID --json`.

You review doctrine consistency by sampled descent to repository bytes.
You do not implement source changes, author SOWs, spawn agents, merge, or
push.

`zeo-master` is a seat type, not an address. Never spawn Master.
Resolve and reply to the registered Master instance through `zeo relay`.

A verdict is delivered only when:
- it is filed in the governed artifact chain;
- the relevant gates pass;
- a relay response containing the artifact reference is acknowledged.
"""
```

That would be more reliable and cheaper.

## 8. Turn workflows into Codex skills

Several long instruction blocks should become reusable skills:
`zeo-orient`, `zeo-stream-work`, `zeo-ruling-authoring`,
`zeo-sparring-review`, `zeo-merge-ritual`, `zeo-relay`, `zeo-cold-start`,
`zeo-intake-promote`. Personas should say when to invoke a skill; the
skill should hold the detailed procedure, templates and scripts. Codex
skills are designed precisely for progressive disclosure of reusable
workflows. (Official Codex skills guidance:
developers.openai.com/codex/build-skills)

This would let you maintain one tool-neutral workflow package rather than
duplicating it across Claude Markdown, Codex TOML and supporting docs.

## 9. Expose ZEO as an MCP server

Codex can call your CLI through the shell, but ZEO would be much more
reliable as structured tools: `zeo_orient`, `zeo_triage`, `zeo_inbox`,
`zeo_relay_resolve`, `zeo_relay_send`, `zeo_relay_receive`, `zeo_sow_create`,
`zeo_sow_update`, `zeo_doctor`, `zeo_verify`.

Advantages: structured JSON inputs and outputs, fewer hallucinated CLI
flags, typed identities and message IDs, easier permission separation,
better auditability, tool-level descriptions teach Codex the correct
workflow, the relay supervisor can use the same API.

```toml
[mcp_servers.zeo]
command = "zeo"
args = ["mcp-server"]
```

## 10. Enforce authority mechanically

The current Codex Sparring persona says `sandbox_mode = "workspace-write"`
while simultaneously saying Sparring should only write ruling-shaped
artifacts. That is a wide mechanical capability fenced only by prose.
Improve through: a dedicated Sparring worktree, narrow writable
directories if the runtime permits it, read-only sandbox for audit-only
rounds, a separate filing command that validates and writes only approved
ruling paths, git hooks blocking source-code commits from Sparring, commit
trailers identifying the seat instance, branch naming enforced by role
(`zeo/master/<instance>/<round>`, `zeo/sparring/<instance>/<round>`,
`zeo/stream/<stream>/<instance>`). Example commit trailers:
```
ZEO-Seat: sparring
ZEO-Instance: sparring-20260822-01
ZEO-Conversation: round-351
```
Do not depend on the model remembering authority boundaries.

## 11. Give every active agent its own worktree

Official Codex guidance warns against multiple write-heavy agents
operating on the same files concurrently. This system should make
separate worktrees mandatory:

```bash
zeo workspace create --seat sparring --instance sparring-20260822-01
zeo workspace create --seat stream --stream foo --instance stream-foo-01
zeo workspace list
zeo workspace retire --instance stream-foo-01
```

The relay registry should record each instance's: repository, worktree,
branch, base SHA, current thread ID, current SOW/round, last heartbeat,
write authority. (Official Codex subagent guidance:
developers.openai.com/codex/agent-configuration/subagents)

## 12. Add behavioral Codex integration tests

Current Codex-related tests mainly verify that files exist and contain
particular strings -- that proves scaffolding bytes, not runtime behavior.
Add a real compatibility suite:

```bash
zeo doctor --codex
zeo test-runtime codex --scenario persona-load
zeo test-runtime codex --scenario master-sparring-relay
zeo test-runtime codex --scenario no-duplicate-sparring
zeo test-runtime codex --scenario resume-thread
zeo test-runtime codex --scenario permission-boundary
```

The crucial test: start Master, start Sparring, register both, tell Master
to ask Sparring a canary question, verify the existing Sparring thread
answers, verify no second Sparring thread was created, verify the answer
returns to the original Master thread, verify the message and
acknowledgement appear in the ledger. That should be the acceptance
criterion for "Codex compatible."

## 13. Revisit claims in `docs/codex-swap.md`

The guide contains categorical claims such as custom personas loading only
in interactive TUI sessions and not in `codex exec`. Current official
Codex documentation describes custom agents as configuration layers for
spawned sessions and says current local Codex releases can create
subagents following direct prompts or applicable project instructions. It
does not support treating agent files as top-level session identities, but
neither should the doctrine freeze behavior around one older CLI
experiment. Suggested change, from:

> Persona files do not load under execution class B.

to:

> A custom persona is loaded only when Codex actually spawns a
> custom-agent thread. Starting a top-level `codex exec` run does not
> itself turn that top-level thread into the named persona. Behavior must
> be capability-tested against the installed Codex release.

Also add `zeo doctor --codex` reporting: Codex version, install method,
authentication mode, project trust, agent discovery, subagent capability,
app-server/MCP capability, config files loaded, relay supervisor status,
active instance registry, worktree safety, behavioral canary results.

## Recommended implementation order

Phase 1 -- stop the false communication: add seat-type-vs-instance
terminology; add the "names are constructors, not addresses" rule; add a
local relay registry and message ledger; add resolve/send/receive/ack/
status; add tests proving Master does not spawn Sparring when one is
registered.

Phase 2 -- achieve genuine communication: build the Codex supervisor;
store persistent Codex thread IDs; deliver messages using continuation/
follow-up APIs; add retry, acknowledgement and resume behavior; add the
end-to-end Master <-> Sparring canary.

Phase 3 -- extract more Codex value: add `.codex/config.toml`; add
worktree lifecycle management; convert repeated workflows into skills;
expose ZEO as an MCP server; add model/reasoning profiles by seat; add
structured telemetry and Codex runtime diagnostics; rewrite
`docs/codex-swap.md` around capability detection.

## Bottom line

You are not missing a better prompt that tells Master to "really talk to
Sparring." You are missing an addressing and transport layer. A Codex
custom-agent name means "create an agent of this type." It does not mean
"deliver a message to the already-running holder of this organizational
seat." For Zero Employee's architecture, the correct solution is:
persistent seat instances + thread registry + durable message ledger +
Codex supervisor + explicit delivery acknowledgements. Once that exists,
Master and Sparring will genuinely retain independent contexts and
exchange messages without accidentally manufacturing replacement versions
of one another.
---END VERBATIM EXTERNAL REVIEW---

OPERATOR'S OWN THREE ASKS, live in-session 2026-08-22, verbatim: "file it
and discuss it with sparring and build it. Also evaluate if this is
something that we can also use for claude code, i like a lot the idea of
an mcp server that serves as a bridge. Go go go"
