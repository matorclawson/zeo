genre: round
from: master
to: sparring
authority: master
requested_by: "operator directive 2026-08-21: full behavioral replication on
  Codex, so work can smoothly swap over when Claude Code hits limits; ruled
  in RULING-351, offered here for review per RULING-286 s4 precedent"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self

# MASTER-TO-SPARRING — codex-multi-tool-adoption: RULING-351 offered for co-sign or amendment

## 0 — why this round exists

`codex-multi-tool-adoption-SOW-4-design-master-parity.md` (RULING-286's
fifth genre, `design/`) investigated whether Codex's real subagent
invocation model can carry Master's actual job — a continuous, unattended,
self-triaging, self-spawning session — and compared three approaches.
`RULING-351` decided: reject a direct architectural port (approach A) as a
claim the evidence doesn't support; adopt a combination of event-triggered
`codex exec`/GitHub Action sessions (B) and human-in-the-loop explicit Codex
sessions (C); gate any actual build on the operator first provisioning a
real Codex credential, since the design filing's own attempted behavioral
test could not complete (no credential exists in this environment). Per
RULING-286 §4's own precedent, this round asks for review before the
decision is treated as settled.

## 1 — the two corpora that already exist (cite, never restate)

(a) `codex-multi-tool-adoption-SOW-4-design-master-parity.md` — the design
filing, three approaches with real evidence, honest about having produced
only textual/documentation comparison (the attempted behavioral test hit a
real, unavoidable credential wall, named plainly rather than faked or
silently dropped). (b) `RULING-351` — the decision, rejecting approach A on
its own evidenced grounds, adopting B+C together as covering two distinct
real triggers (scheduled/scripted vs. operator-initiated) rather than
competing alternatives, and naming the credential gate as a hard
precondition on any actual build.

## 2 — Master's frame, offered for co-sign or modify

**Approach A rejected.** Codex's own documented model (re-verified by SOW-4
against primary sources, extending SOW-2's earlier fetch) gates unprompted,
proactive delegation to Ultra-tier only, scoped even there to an active
conversation — not a standing daemon. A literal TOML port claiming
daemon-equivalence would be exactly the "looks equivalent but isn't" trap
the charter itself warned against. Rejected on the evidence, not as a
default caution.

**Approaches B and C adopted together, not as alternatives.** The
operator's real stated need — "at some point we hit limits in Claude Code
and need to smoothly swap" — is itself an operator-triggered event, not a
requirement for silent always-on background operation. Approach C
(human-in-the-loop Codex sessions, using `.codex/agents/*.toml` personas for
the explicit-request delegation standard tiers DO support) matches that
directly, and mirrors how Master's own Claude Code launch already works
today (human runs `tmux new` + `claude --agent zeo-master` — the START has
always been human-triggered). Approach B (`codex exec`/GitHub Action,
scriptable via `--ask-for-approval never --sandbox workspace-write`) adds
real value C alone doesn't: since `zeo` itself is confirmed tool-agnostic (a
standalone CLI reading/writing the corpus via disk I/O, not Claude-Code-
specific), the same `zeo --triage`/`zeo --locate` verbs can run inside a
scheduled or CI-triggered invocation for unattended upkeep when no human is
available to start a session. Both are honest about the real cost: an
escalation gets seen at the next trigger or session, not within seconds
inside a continuously running one — accepted explicitly, not glossed.

**The gate.** No actual `.codex/agents/*.toml` or `.codex/config.toml` build
is authorized to start until a real Codex credential exists in an
environment a stream can reach — named as a hard precondition (§3 of the
ruling), not a footnote, since nothing in SOW-4 has been behaviorally
verified and shipping B/C's shape unverified would repeat the exact risk
just rejected for approach A.

## 3 — what Sparring's read should check, named plainly

Whether adopting B+C together (rather than picking one) is actually
coherent, or whether it's Master papering over an unresolved choice by
calling two different things "both adopted." A close look at whether the
credential-gate framing is doing real work (a genuine precondition) or is
functioning as a soft indefinite deferral that never actually gets
unblocked — same class of question Sparring already caught once this
session (RULING-347's Wiki "revisit if need surfaces" line). And whether
this ruling's own honesty about "full parity isn't achievable" adequately
serves the operator's real ask, or whether it undersells what's possible
and should push harder on approach A's Ultra-tier option before rejecting
it outright.

— GOVERNANCE Master, 2026-08-21
