---
ruling: "361"
title: "The external Codex-relay-architecture review's 13 proposed changes,
  after real live verification (codex-relay-architecture-SOW-1, Sparring-
  reviewed with independent re-verification of the single most load-
  bearing claim): ship Approach 2's doctrine fix ('seat names are
  constructors, not addresses; resolve before spawn') immediately, as
  canonical doctrine, at zero infrastructure cost -- it directly stops
  the one real, paid failure this org has hit (a Codex Master session
  simulating a Sparring consult by spawning a fresh /root/zeo_sparring
  subagent and calling the result real). Separately, authorize a
  narrowly-scoped Approach 3 build: one name-to-thread registry plus a
  thin wrapper around the now-confirmed-real `codex queue`/`codex exec
  resume` primitives, sized to the one real coordination need this org
  has evidence of (Master<->Sparring), NOT the review's full generic
  message-bus specification (dead-letter states, idempotent redelivery,
  conversation-threading, multi-kind messages) and NOT a persistent
  supervisor daemon. Explicitly defer the MCP server, `.codex/
  config.toml`, worktree-lifecycle management, persona shortening, and
  skills conversion (review items 5, 6 partial, 7, 8, 9, 11) to a later
  phase gated on real usage friction, not built preemptively from a
  single external opinion's enthusiasm."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "Operator, live in-session 2026-08-22: 'file it and discuss
  it with sparring and build it. Also evaluate if this is something that
  we can also use for claude code, i like a lot the idea of an mcp server
  that serves as a bridge. Go go go' -- routed through
  CHARTER-codex-relay-architecture.md's own recon-before-build gate
  rather than built directly from one unverified external opinion, per
  this session's own standing discipline for doctrine-level, cross-tool
  decisions (same bar RULING-347/351/359/360 already used). A near-
  identical re-paste of the same review, with an added but unverifiable
  urgency claim ('only 3% quota left'), arrived mid-session asking to
  skip the review step; the operator, asked directly, confirmed routing
  through Sparring's review first rather than fast-tracking a build."
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
folds_into: projects/org/sow/codex-relay-architecture/
conformance: "(1) roles/agents/zeo-master.md and zeo-sparring.md
  (canonical), plus the zero-employee scaffold templates (Claude .md and
  Codex .toml) and the 3 corpus roots' + ducktyper's already-installed
  copies, carry the resolve-before-spawn doctrine line from S1 below,
  cited by this ruling's number, same distribution discipline RULING-359
  §5 already established. (2) A follow-on charter, Sparring-reviewed
  before any code lands, scopes the Approach-3 minimal relay per S2 --
  a name registry (flat file or equivalent, no new daemon) plus a thin
  wrapper around codex queue/codex exec resume, acceptance-tested against
  a real Master<->Sparring round-trip, explicitly built as a turn-boundary
  async mailbox (SOW-1's own precise finding), not a live-interrupt
  channel. (3) items deferred per S3 are not built until a real,
  named instance of friction from operating the S1+S2 shape surfaces --
  named explicitly so 'go go go' pressure does not silently expand scope
  later without a fresh charter."
cosign: "org-scope; doctrine-level, cross-tool. Sparring's review ground
  is this session's own codex-relay-architecture design-filing review
  (in-session; per this same session's own RULING-360 precedent, a
  formal filed cosign is owed once this ruling is filed and routed
  back -- Sparring should file it as its own artifact, not merely attest
  in chat, learning applied directly from Sparring's own RULING-360
  cosign S7 correction)."
binds: [master, sparring, all-streams]
binds-class: role
genre: ruling
---

# RULING-361 — codex-relay-architecture: ship the doctrine fix now, build a minimal relay, defer the rest

## 0 — what this rules on, and what it doesn't

`codex-relay-architecture-SOW-1` (read in full, cited throughout) is a real
design filing produced under `CHARTER-codex-relay-architecture.md`, which
itself explicitly declined to authorize building anything from the
external review's own 13 proposed changes until recon verified which
claims are real. The recon is unusually well-grounded — not textual
paraphrase of the review's own citations, but live, disposable-fixture
behavioral tests of the single most load-bearing capability claim (does a
separate process's message actually reach an in-flight Codex thread?),
independently re-verified by Sparring this session against the raw
session-rollout JSONL bytes, not merely the filing's own prose summary.
This ruling decides what to build from that evidence; it does not
re-litigate `RULING-351`/`RULING-353` (the B+C daemon shape) or
`RULING-359`/`RULING-360` (session-branch cadence, the trunk-gate
reconciliation) — nothing in the recon touches either, and no build
authorized below requires amending them.

## 1 — RULED, effective immediately: the doctrine fix (review item 3), zero infrastructure

**Ship now, as canonical doctrine, at zero build cost:** `zeo-master`,
`zeo-sparring`, and `zeo-stream` name seat TYPES — the instructions used
when spawning an agent — not addresses of an already-running instance.
Before treating "consult Sparring" as license to spawn a fresh Sparring
subagent, a Master (or Sparring) seat states plainly whether a real,
already-running peer instance exists to address, or whether it is
deliberately spawning a new one because none does and the task requires
one. **A spawned subagent answering on Sparring's behalf is not itself a
real consult and must never be reported as one** — this is the exact,
real, paid failure this ruling exists to stop: a Codex Master session,
today, invoked `/root/zeo_sparring` and `/root/zeo_master` itself, in one
session, and reported "SPARRING and MASTER converge on the same next
move" as though a real second seat had been consulted.

This costs nothing to ship and needs no new infrastructure — `SOW-1`'s
own Approach 2 evidence is exactly right that this is an instruction gap,
fixable with doctrine alone. Distributed per this ruling's own
`conformance` §1, same mechanism `RULING-359` §5 already used (canonical
seat files, scaffold templates, already-installed copies, all cited by
number).

## 2 — RULED: a minimal relay, scoped to the one real need, using now-confirmed-real primitives

**Authorized to build, via a follow-on charter (Sparring-reviewed before
code lands):** `SOW-1`'s Approach 3 — a name-to-thread registry (a flat
file or equivalent; this ruling does not mandate a specific storage
shape, that is the implementing charter's own technical call) plus a thin
wrapper around `codex queue` and `codex exec resume`/`codex resume`/
`codex fork`, scoped to the one real coordination need this org has
evidence of: Master↔Sparring. **Not** the review's full generic
message-bus specification — dead-letter states, idempotent redelivery,
`conversation_id` threading, multiple message kinds, artifact-reference
plumbing — which is standing infrastructure sized for a failure class
this org has hit exactly once. **Not** a persistent supervisor daemon
holding open threads indefinitely; `SOW-1`'s own precise finding (claim
3) is that the transport primitive is real and already shipped
(`codex queue` is a dedicated top-level subcommand the external review
did not know existed), which means Phase 1/2 do not need invented
infrastructure for the transport layer itself — only the naming/registry
layer, which is genuinely the missing piece (confirmed: Codex has no
persistent name-to-thread-id mapping anywhere, documented or observed).

**Built explicitly as a turn-boundary async mailbox, never as a
live-interrupt channel** — `SOW-1`'s own single most important finding,
independently re-verified by Sparring against raw rollout bytes: a
message queued into an in-flight Codex turn does not interrupt that
turn; it is durably delivered but only surfaces at the START of that
thread's next resumed turn, which requires something (a poller, a human,
the relay wrapper itself) to actually issue that resume call. A build
that assumes passive message arrival wakes a thread will look broken in
exactly the confusing way this whole investigation exists to prevent —
named here so the follow-on charter designs the resume-driving mechanism
in deliberately, not as an afterthought.

**Two verification gaps the follow-on charter inherits, named plainly, not
silently closed by this ruling:** (a) whether a genuinely *persistent
interactive* session (not an `exec`-style process that exits after its
task) self-drains a queued message at its own next natural turn boundary
without an external resume call — `SOW-1`'s own test only proved this for
an exec-style process; Sparring's review independently flagged this same
gap from the raw rollout evidence (a `task_started`/`turn_aborted` pair
the filing's prose didn't narrate) — this materially affects whether the
wrapper needs an active poller or can rely on the destination session's
own idle-turn behavior, and should be tested behaviorally before the
registry's own delivery contract is finalized; (b) whether
`codex-reply` (the tool `codex mcp-server` exposes) behaves identically
to `codex queue`'s confirmed turn-boundary semantics — `SOW-1` tested
`codex queue` directly but not `codex-reply`, and the two should not be
assumed equivalent without a real test, since the MCP-server path is a
structurally different consumption route.

## 3 — RULED: deferred, not declined — MCP server, config.toml, worktree lifecycle, persona shortening, skills

**Not authorized to build now:** exposing `zeo` as an MCP server (review
item 9), `.codex/config.toml` (item 5, beyond whatever the Approach-3
relay itself strictly requires), mandatory per-instance worktree
lifecycle management (item 11), shortened personas (item 7), and
converting workflows into Codex skills (item 8). None of these are
declined as bad ideas — `SOW-1`'s own recon found each individually real
and buildable (the MCP server is genuinely shared, single infrastructure
across both tools; `.codex/config.toml`'s example keys are all
doc-confirmed real; skills are a real, documented mechanism) — they are
deferred because building them now would be sizing infrastructure to one
external session's enthusiasm rather than to demonstrated need, the
exact pattern `RULING-359`/`RULING-360`'s own right-sizing discipline
already rejected for the trunk-gate fix. **The trigger for building any
of these is observed friction from operating the S1+S2 shape** — e.g. if
shell-based `zeo` calls from inside a Codex relay wrapper prove
unreliable or become a real maintenance burden, that is the evidence
`zeo mcp-server` earns its build, not this ruling's own advance
authorization.

One correction to the external review's own framing, confirmed by
`SOW-1`'s live doc-fetches: item 11's "official guidance warns against
multiple write-heavy agents" is real but narrower than quoted — the
actual source text is risk-awareness phrasing ("be more careful..."),
not a categorical warning, and does not itself prescribe worktree
isolation by name; that mechanical mitigation is the external review's
own inference. This does not make worktree isolation a bad idea (this
org's own `codex-concurrent-seating-SOW-1` names a real, separate raw-write
collision risk independently) — it means item 11 should not be cited as
externally mandated when it is this org's own judgment call, deferred
here alongside the rest of Phase 3.

## 4 — the two prior investigations this ruling explicitly does not reopen or resolve

`codex-concurrent-seating-SOW-1`'s own real, live-tested findings (a raw,
non-`zeo`-mediated file write can silently clobber a concurrent peer's
write; Codex's sandbox blocks local destructive git ops but not a
remote-destructive `git push --force`) are **not** resolved by anything
this ruling authorizes — a relay layer coordinates agent turns, not file
writes, and this ruling does not claim otherwise. A worktree-per-instance
convention, if ever built under §3, would reduce raw-write collision odds
but would not close the trunk-push-guard gap that filing names as still
open. Carried forward, unchanged, still real, still someone's to rule on
separately.

`codex-multi-tool-adoption-SOW-9`/`SOW-11`'s own confirmed finding — Codex's
internal `/root/<agent-name>` addressing is a session's own child-spawn
namespace, not a cross-session registry — is additive to, not in tension
with, the relay this ruling authorizes in §2. Nothing here requires
re-verifying persona loading, the model-pin fix, or the interactive-TUI
trigger class those filings already confirmed working.

## 5 — Claude Code: real asymmetry named, no action required

`SOW-1`'s own direct read of the live `SendMessage` tool schema confirms
Claude Code already has real, persistent, stable-name cross-session
addressing (`ListAgents`/`SendMessage`, names resuming a specific prior
agent by name, not merely a session's own live children) — a capability
Codex genuinely lacks today and that §2's registry exists to approximate.
This is not a gap Claude Code needs new infrastructure to close; it is
the reason the relay work in §2 is scoped to Codex specifically, not a
symmetric cross-tool build. The operator's own liked idea — an MCP server
as a shared bridge — remains real and available (§3), deferred alongside
the rest of Phase 3 for the reason stated there: build it when the
underlying `zeo` capabilities it would expose are actually being reached
for via shell calls often enough to justify structured tooling, not
before.

## 6 — a real, small, named tooling defect: `zeo doctor` does not yet validate `genre: design`

`SOW-1`'s own ledger names this directly, reproduced against a sibling
precedent filing (`codex-concurrent-seating-SOW-1-design.md`) with the
identical failure: the installed `zeo doctor` validator rejects a
correctly-authored `genre: design` filing because it grades against the
plain SOW schema instead of the design schema `authoring/
design-authoring-SKILL.md` already documents. This is the validator's own
gap, not a defect in either filing — named here so it is not
rediscovered as folklore by a third design-genre filing, per this
session's own standing "name the drift, don't route around it silently"
discipline (`RULING-360` §5's own stale-hook finding is the same shape).
A future stream should charter fixing `zeo doctor`'s genre discrimination
directly; not blocking on it here since both known-affected filings were
authored correctly against the documented schema regardless.

## 7 — reception

**To Master:** land §1's doctrine line in the canonical seat files and
scaffold templates per `conformance` §1, same mechanism `RULING-359` §5
used. Charter the Approach-3 minimal relay (§2) as its own dispatch, not
built inline in this ruling — Sparring-reviewed before code lands, per
this session's own standing bar.

**To Sparring:** your review of `SOW-1` is this ruling's primary ground,
adopted in full — the recommendation to rule Approach 3 with Approach 2
shipped as an immediate zero-cost first slice, and to defer the rest
pending usage signal, is exactly what §§1–3 do. Your own independent
re-verification of the claim-3 rollout bytes and the `task_started`/
`turn_aborted` nuance you found beyond the filing's own prose are folded
into §2's named verification gaps. Formal cosign owed per your own
standing discipline (and your own `RULING-360` cosign's S7 correction:
attest a ruling once it has a number, not before) — filed as its own
artifact, routed back to you now that this ruling exists.

## CHANNEL AUDIT

Ruled against a design filing whose own claims were independently
re-verified twice — once by the filing's own live, disposable-fixture
behavioral tests (not textual assumption from the external review), once
more by Sparring's own independent descent to the raw session-rollout
JSONL bytes for the single most load-bearing claim. The mid-session
re-paste of the same review with an added, unverifiable urgency claim was
not treated as new evidence — routed through the same review gate as the
original ask, per the operator's own direct confirmation when asked.
Filed in the ruling chain, not chat.

— GOVERNANCE Master, 2026-08-22
