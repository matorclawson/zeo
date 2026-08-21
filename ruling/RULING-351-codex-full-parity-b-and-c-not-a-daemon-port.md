---
ruling: "351"
title: "codex-multi-tool-adoption SOW-4 decided: full always-on-daemon parity
  for Master on OpenAI Codex is NOT achievable given Codex's documented
  subagent model (proactive/unattended delegation is Ultra-tier-only and even
  then scoped to an active conversation, not a standing daemon) -- approach A
  (direct architectural TOML port claiming daemon-equivalence) is REJECTED.
  Adopts a combination of approach B (event-triggered codex exec / GitHub
  Action sessions running the same zeo verbs a Claude Code Master session
  runs today) for scriptable/scheduled dispatch, and approach C
  (human-in-the-loop explicit Codex sessions using .codex/agents/*.toml
  personas for the explicit-request delegation standard tiers DO support)
  for the operator-triggered swap scenario that is the actual real need
  named in the operator's own ask -- 'when we hit limits in Claude Code.'
  Chartered as a follow-on build, gated on the operator provisioning a real
  Codex credential first, since the design filing's own honest limitation is
  that NOTHING here has been behaviorally verified -- textual comparison
  only. Flagged to Sparring per RULING-286 s4 precedent, same as every other
  design-genre decision this session: this changes doctrine about how this
  org's core seats could run under a second tool."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/org/sow/codex-multi-tool-adoption/codex-multi-tool-adoption-SOW-4-design-master-parity.md
  (genre: design, RULING-286's fifth genre), itself requested by
  CHARTER-codex-multi-tool-adoption-SOW-3-full-parity.md, itself requested by
  operator directive 2026-08-21 (intake/2026-08-21-codex-full-behavioral-parity.md)"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [all-streams, master]
binds-class: roster
conformance: "SOW-4's decided_into: field gets this ruling's citation. A
  follow-on charter is owed to actually build the B+C shape, but it is
  explicitly GATED on the operator provisioning a real OPENAI_API_KEY or
  Codex credential first -- named here as a hard precondition, not a
  footnote, since SOW-4's own honest limitation is that none of this has
  been behaviorally verified. Sparring's review is owed per this ruling's
  own s5, not yet obtained; filed as a MASTER-TO-SPARRING round alongside
  this ruling."
genre: ruling
---

# RULING-351 — codex-multi-tool-adoption decided: no daemon port, adopt B+C, gated on a real credential

## 0 — what this rules on

`codex-multi-tool-adoption-SOW-4-design-master-parity.md` (status `OPEN`), a
`design/` filing per RULING-286's fifth genre, investigated whether Codex's
real subagent model can carry Master's actual job (continuous, unattended,
self-triaging, self-spawning across an open-ended session) and compared
three approaches. Read to EOF before ruling. The filing is unusually direct
about its own limits — it attempted a real behavioral test, could not
complete one (no Codex credential exists in this environment), and said so
plainly rather than fabricate a result or quietly fall back to textual
comparison without naming the gap. That honesty is itself load-bearing for
this ruling: nothing below is behaviorally confirmed, and this ruling does
not pretend otherwise.

## 1 — approach A (direct architectural port): REJECTED

SOW-4's own evidence disqualifies this on the merits, not on caution alone.
Codex's documented model gates proactive, unprompted delegation to
Ultra-tier only, and even there scopes it to "when parallel agents would
materially improve speed or quality" inside an active conversation — not a
standing daemon that stays resident, triages a board unprompted, and spawns
work across an open-ended session the way Master does today. Building
`.codex/agents/{zeo-master,zeo-stream,zeo-sparring}.toml` as a literal 1:1
port and calling it done would ship something that passes a file-shape
glance (the TOML schema genuinely can hold a zeo-stream-shaped persona,
confirmed by SOW-4's own scratch check) while silently failing the one
property that actually matters — the charter's own named risk, "an
optimistic TOML file that looks equivalent but isn't." Rejected.

## 2 — approaches B and C: ADOPTED TOGETHER, not as alternatives

**Decision: both approach B (event-triggered `codex exec`/GitHub Action
sessions) and approach C (human-in-the-loop explicit Codex sessions) are
adopted, covering two different real triggers rather than competing for one
slot.**

Reasoning:

- The operator's own stated need is precise: **"at some point, we will hit
  the limits in claude code and we will need to smoothly swap all our work
  to codex."** That is an operator-triggered event — a human decides "we're
  swapping now" — not a requirement that Codex run as a silent, always-on
  background daemon indefinitely. Approach C directly matches this: a human
  starts a Codex session the same way `roles/BOOT-MASTER.md` already starts
  a Claude Code Master session today (`tmux new` + `claude --agent
  zeo-master`) — the launch step has always been human-triggered, even on
  Claude Code. What changes under Codex, per SOW-4's own honest tradeoff, is
  that the session needs more frequent human nudges to keep triaging once
  running, since standard-tier Codex doesn't do unprompted proactive
  delegation. That's a real, named cost — accepted as the price of a swap
  that's honest about what it actually does, not a silently degraded claim
  of parity.
- Approach B adds real value approach C alone doesn't: `zeo` itself is
  confirmed tool-agnostic (a standalone `uv`-installed Python CLI reading/
  writing the corpus via disk I/O, verified this session via `which
  zeo`/`zeo --help` — not a Claude-Code-specific construct). That means the
  exact same `zeo --triage`/`zeo --locate` commands a human-triggered Codex
  session would run under approach C can equally run inside a scripted
  `codex exec "<prompt>" --ask-for-approval never --sandbox workspace-write`
  invocation, on a schedule or a GitHub Action trigger — genuinely new
  ground SOW-2 didn't find, since SOW-2's own fetch scope was narrower.
  This covers the case where nobody is available to manually kick off a
  session but scheduled/CI-triggered upkeep (e.g. a periodic triage sweep)
  is still valuable.
- Neither approach claims what Codex's own documentation doesn't support.
  Both are honest about the real behavior change from today's Claude Code
  Master pattern: escalations get seen at the next triggered run (B) or the
  next human-initiated session (C), not within seconds of landing inside a
  continuously running session. This ruling accepts that tradeoff explicitly
  rather than have a later user discover it the hard way mid-swap.

## 3 — the hard precondition this ruling names, not glosses

**No follow-on build is authorized to actually START until the operator
provisions a real Codex credential (`OPENAI_API_KEY` or an interactive
ChatGPT auth) in an environment a stream can reach.** SOW-4 attempted the
charter's own requested behavioral test and could not complete it — the
credential gap is a real blocker, not a formality, and SOW-4 correctly
declined to acquire one unilaterally (an operator-only act per this
corpus's own `roles/agents/zeo-stream.md` "WHAT STILL REACHES THE OPERATOR"
list — a credential or auth wall is explicitly one of the three things that
escalates). This ruling does not authorize building `.codex/agents/*.toml`
or `.codex/config.toml` as real doctrine yet, even though it names the
direction — a follow-on charter, chartered once the credential exists, owns
the actual build and, critically, the actual behavioral test SOW-4 could
only attempt. Shipping B/C's shape without ever running it for real would
repeat exactly the "looks equivalent but isn't" risk this ruling just
rejected for approach A.

## 4 — what this means for "full replication," stated honestly

The operator asked for full behavioral replication. SOW-4's own honest
bottom line, which this ruling adopts rather than softens: **that, in the
literal always-on-daemon sense, does not look achievable given Codex's
documented model as currently published.** What this ruling delivers
instead is the practical equivalent of the operator's real underlying
goal — work continues, doctrine stays readable and writable, no process is
silently lost — through a shape (B+C) that is honest about being different
in cadence from today's Claude Code Master pattern, not a claim of
architectural sameness the evidence doesn't support. If Codex's own
documented model changes later (e.g. proactive delegation becomes available
below Ultra-tier, or a documented persistent-agent mode ships), this ruling
is revisitable — named as a real reopening trigger, not a permanent no.

## 5 — why this is flagged to Sparring rather than closed as final

Same standard applied to `github-workflow-adoption` (RULING-347) and its own
precedent (RULING-286 §4): this changes doctrine about how this org's core
seats could operate under a second tool, a real cross-repo concern once
built. Filed `ACTIVE` on this seat's own authority; not final until Sparring's
review lands, via the accompanying `MASTER-TO-SPARRING` round.

## 6 — reception

Owed by: a follow-on charter building the B+C shape — explicitly gated on
the operator provisioning a real Codex credential first, named as a hard
precondition in §3. `codex-multi-tool-adoption-SOW-4-design-master-parity.md`'s
`decided_into:` field gets this ruling's citation, `status` moves to
`DECIDED`. Sparring, via the accompanying `MASTER-TO-SPARRING` round.

## CHANNEL AUDIT

Ruled against SOW-4's own cited evidence (each approach's `evidence:`/
`tradeoff:` lines, read directly), which itself extended SOW-2's research
with three primary sources SOW-2 never fetched. Filed in the SOW/ruling
chain; Sparring review sought via a filed round, not chat.

— GOVERNANCE Master, 2026-08-21

## 7 — OPERATOR DECISION ON CREDENTIAL METHOD (2026-08-21, live in-session): ChatGPT auth, not an API key

The operator named the credential method directly: interactive ChatGPT auth,
not an `OPENAI_API_KEY`. Recorded here precisely, not overstated — checked
this session, no credential of either kind exists yet in any environment
this seat can reach (`env | grep -i -E 'openai|codex'` still empty, `which
codex` still not found, `~/.codex` still absent). This is a decision on
METHOD, not confirmation the credential is provisioned — §3's gate stands
unchanged until it actually is.

**A real open question this decision surfaces, not yet answered:** SOW-4's
own evidence (ledger, `codex-non-interactive-automation-path-exists...`)
found the documented GitHub Action path authenticates via an
`OPENAI_API_KEY` GitHub secret specifically — SOW-4 did not find
documentation that `codex exec`'s scriptable/unattended path (approach B)
works under interactive ChatGPT auth instead of an API key. If it does not,
choosing ChatGPT auth may mean approach C (human-in-the-loop sessions,
which is exactly what interactive auth is built for) is the real near-term
path, and approach B's scriptable/scheduled automation stays blocked until
either an API key is also provisioned or Codex's docs are checked again for
ChatGPT-auth support in non-interactive mode. Not resolved here — a real
recon item for whoever picks up the follow-on charter once §3's gate opens,
named plainly rather than assumed either way.

## 8 — SPARRING REVIEW LANDED (2026-08-21, cosign on file)

`SPARRING-COSIGN-RULING-351-CODEX-FULL-PARITY-2026-08-21.md`: CO-SIGNED
WITH 3 AMENDMENTS; §1-3's decisions stand unchanged. Amendment 1 (§2):
`zeo --locate` does not exist on the live tool (`zeo --locate` and
`zeo locate` both error; verified 2026-08-21) — the verb was inherited
from the SOW-3 charter's wording, never from `zeo --help`. Read every
mention as "the real zeo verbs a Master session runs (`zeo --triage`,
`zeo orient --json`, `zeo next`, `zeo work`, ...)"; the follow-on
charter must name only verbs that exist. Amendment 2 (§2, approach B):
SOW-4's own finding is carried into this ruling explicitly — neither
`codex exec` nor the GitHub Action documents selecting a
`.codex/agents/*.toml` persona; a B-invocation runs a plain prompt, so
seat discipline (write-set fences, escalation rules) must ride in the
prompt and/or AGENTS.md, not in a persona file that never loads. The
follow-on charter must assign trigger classes explicitly: scheduled/CI
upkeep → B, operator-initiated swap sessions → C. Amendment 3 (§3):
the credential gate gains a route, not just a statement — Master puts
the provisioning request in front of the operator at the next operator
contact (digest or direct), and the follow-on charter is cut only after
a credential is confirmed reachable, keeping §3's gate binary rather
than letting it idle as prose no triage ever surfaces.

Also carries forward a favorable correction Sparring's own re-fetch found,
beyond the three amendments: Codex's live docs state delegation can also
fire when "applicable project or skill instructions request it" — since
SOW-2 already shipped the `AGENTS.md` bridge, a C-session's delegation can
be instruction-triggered, not solely per-spawn human-requested. Mildly
better for approach C than §2 originally framed it; does not change any
decision.
