---
design: codex-multi-tool-adoption
sow: codex-multi-tool-adoption
project: org
genre: design
n: 4
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 3
requested_by: projects/org/sow/codex-multi-tool-adoption/CHARTER-codex-multi-tool-adoption-SOW-3-full-parity.md
status: DECIDED
decided_into: "ruling: 351"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: codex-subagent-invocation-is-explicit-request-not-always-on-reconfirmed-with-more-depth-than-sow-2
    state: FINDING
    commit: self
    check: "WebFetch of learn.chatgpt.com/docs/agent-configuration/subagents (2026-08-21, same URL SOW-2 cited): 'At most intelligence levels, ask for subagents or parallel agent work directly' (explicit-request, standard tiers) vs 'Ultra enables proactive delegation, so ChatGPT can delegate suitable independent work without a separate request' (Ultra-tier only) — confirms SOW-2's finding verbatim. NEW depth SOW-2 did not capture: 'Subagents inherit your current sandbox policy' and 'Subagents inherit the permission mode selected beneath the composer' and 'Subagents use the tools available to the parent chat' — a subagent's permission/tool scope is bounded by its PARENT session, it cannot escalate beyond it. The docs do not mention nested subagent spawning (a subagent spawning a further subagent) at all — silence, not a documented 'no', but no evidence it exists either. The docs do not describe subagents as capable of unattended queue triage or scheduled/background operation independent of an active parent session — they are described purely as work-delegation constructs inside a live conversation."
    gate: "recon — WebFetch against live docs, no code gate applies"
  - claim: master-real-job-enumerated-from-boot-doc-and-seat-definition
    state: FINDING
    commit: self
    check: "Read roles/BOOT-MASTER.md and roles/agents/zeo-master.md in full (both, to EOF). Master's actual session shape: (1) launched via tmux new + keychain unlock + cd + `claude --agent zeo-master --permission-mode acceptEdits`, a ONE-TIME human-triggered start; (2) once running, operates CONTINUOUSLY and UNATTENDED for the rest of that session — first act `zeo --triage .` unprompted, reads open questions oldest-first to EOF unprompted, (3) spawns MULTIPLE zeo-stream subagents over the session's lifetime via the Agent tool, each with a stream id, without being asked per-spawn by a human; (4) rules on RULING-REQUESTED escalations as they arrive; (5) runs the merge ritual (rebase stream branch onto origin/main, gate, --no-ff merge, gate again, push to trunk) using ELEVATED permissions a stream is denied (.claude/settings.json denies git push/merge/rebase/reset --hard for a stream seat, and zeo-master.md explicitly says this is WRONG for Master — Master runs with acceptEdits and issues these itself); (6) durability audit at session close. The load-bearing shape: ONE human-triggered launch produces an ARBITRARILY LONG session doing many unprompted acts and spawning many subagents, not one launch per act."
    gate: "recon — Read against roles/BOOT-MASTER.md and roles/agents/zeo-master.md, both to EOF"
  - claim: no-codex-cli-installed-or-authenticated-in-this-environment-behavioral-test-not-possible
    state: FINDING
    commit: self
    check: "`which codex` -> not found; `codex --version` -> command not found; `ls ~/.codex` -> No such file or directory; checked brew/npm -g/pip for an existing install -> none found anywhere on this machine. `npm view @openai/codex version` -> 0.149.0 (package IS on the public registry, network IS reachable — confirmed via a 200 on a direct curl to learn.chatgpt.com), so installing the CLI itself would have been mechanically possible. The actual blocker: `env | grep -i -E 'openai|codex'` -> no OPENAI_API_KEY or any Codex credential present in this environment. Running a real codex session requires either an API key or an interactive ChatGPT auth flow — both are credential/auth-wall acquisition, named explicitly in this seat's own boot doc as one of the three things that reaches the operator, not a stream's call to obtain unilaterally. CONCLUSION: this filing's evidence is TEXTUAL/DOCUMENTATION comparison only. No real Codex subagent invocation was performed. This is named plainly per the charter's own instruction not to fabricate a test result."
    gate: "recon — Bash env/which/find checks against this live machine, no code gate applies"
  - claim: scratch-toml-schema-check-performed-structural-only-not-behavioral
    state: FINDING
    commit: self
    check: "Built a scratch, UNCOMMITTED .codex/agents/zeo-stream.toml in this session's own /private/tmp scratchpad (never inside org or any work repo's tree) carrying the documented required fields (name, description, developer_instructions) plus optional model/model_reasoning_effort/sandbox_mode, shaped after roles/agents/zeo-stream.md's real persona. This confirms the documented TOML schema CAN structurally hold a zeo-stream-equivalent persona — a textual/shape check only, since it was never invoked (see credential finding above). Removed via `rm -rf` before this filing; `git status --short` in org confirms nothing from this test leaked into any tracked tree."
    gate: "recon — file written and removed in /private/tmp scratchpad only, verified via git status --short in org afterward"
  - claim: zeo-tool-itself-confirmed-tool-agnostic-by-construction-not-by-assumption
    state: FINDING
    commit: self
    check: "`which zeo` -> /Users/rodbot/.local/bin/zeo, resolves via uv tool shim to /Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo — a standalone Python CLI installed as a uv tool, not a Claude Code plugin, hook, or slash command. `zeo --help` output lists orient/new/work/next/board/branches/triage/digest/index/mint etc. — all plain-CLI subcommands reading/writing the corpus via disk I/O (frontmatter, git), nothing in the help text or invocation shape references Claude-specific APIs, tool-use blocks, or MCP. Directly answers the charter's item 2: zeo --triage/--locate would run identically regardless of which coding agent's session invokes it, because it is architecturally outside any single tool's runtime — verified by inspecting the actual binary resolution and command surface, not assumed from 'it's a CLI' alone."
    gate: "recon — which/readlink + zeo --help against the live installed tool"
  - claim: seat-split-architecture-confirmed-live-across-three-of-four-work-repos
    state: FINDING
    commit: self
    check: "Listed .claude/agents/ in all four work repos: org has zeo-archaeology-master.md, zeo-fact-finder.md, zeo-master.md, zeo-sparring.md, zeo-stream.md (5 files); zero-employee and ducktyper each have zeo-master.md/zeo-sparring.md/zeo-stream.md (3 files); quackverse has no .claude/agents directory and no settings.json at all. Confirms the real, live shape SOW-2 called 'a genuine analogue' to Codex's per-persona .toml split: this org already runs Master/Sparring/Stream as three SEPARATE standalone persona files per repo, matching the file-per-persona shape .codex/agents/*.toml would need, structurally — the open question this filing exists to answer is INVOCATION semantics (always-on vs explicit-request), not file-shape compatibility, which is not in doubt."
    gate: "recon — ls against .claude/agents/ and settings.json presence in all four work repos"
  - claim: codex-non-interactive-automation-path-exists-and-is-more-than-sow-2-found
    state: FINDING
    commit: self
    check: "WebFetch of learn.chatgpt.com/docs/non-interactive-mode (2026-08-21, URL not fetched by SOW-2): `codex exec \"<prompt>\"` 'runs Codex in scripts and CI without opening the interactive TUI', explicitly named for 'pipelines (CI, pre-merge checks, scheduled jobs)', supports --json for machine-readable output, an --ephemeral mode with no session persistence, and --skip-git-repo-check. WebFetch of learn.chatgpt.com/docs/agent-approvals-security: `--ask-for-approval never` disables approval prompts entirely; sandbox_mode workspace-write/read-only/danger-full-access are real, settable levers; a granular approval_policy exists. WebFetch of learn.chatgpt.com/docs/github-action: a documented Codex GitHub Action exists, event-triggered (pull_request/workflow_dispatch, not continuous), with trust/credentials handled via a GitHub Actions secret (OPENAI_API_KEY) rather than an interactive per-repo trust prompt — i.e. THIS is Codex's actual documented answer to 'pre-trusting a project non-interactively for a scripted swap', which SOW-2 did not find because SOW-2's own scope did not fetch these three pages. The docs do NOT mention subagent/persona selection as part of `codex exec` or the GitHub Action — non-interactive mode runs a plain prompt, not a named .codex/agents/*.toml persona, as far as the fetched pages state."
    gate: "recon — WebFetch against three live doc pages not cited by SOW-2, 2026-08-21"
next_three_acts:
  - "Master reads this design filing and either rules directly or requests Sparring co-sign per RULING-286 s4 before converting any DECIDED approach into a charter"
  - "if Master rules toward approach B (event-triggered non-interactive Codex sessions) or C (thin per-persona TOML with human-in-the-loop dispatch), a follow-on charter would need to name which zeo verb sequence (triage/inbox/locate) a codex exec invocation runs, mirroring how roles/agents/zeo-stream.md names it for Claude Code today"
  - "the credential/auth gap (no OPENAI_API_KEY in any environment this stream could reach) means an actual behavioral test of any approach below remains undone — whoever picks this up next, if a real swap-drill is still wanted, needs the operator to provision a credential first, which is exactly the operator-only act this stream correctly declined to attempt unilaterally"
---

# codex-multi-tool-adoption — SOW-4 — design/ filing (RULING-286 fifth genre)

This is a **design filing**, not a decision. Per the charter
(`CHARTER-codex-multi-tool-adoption-SOW-3-full-parity.md`) and
`authoring/design-authoring-SKILL.md`: recon and comparison only. Nothing
below ships any `.codex/agents/*.toml` or `.codex/config.toml` as real
doctrine. See `NOT DECIDING HERE:` at the end.

## What was actually tried, stated plainly before the analysis

This stream attempted the charter's item 3 (a genuine swap-drill, not just a
paper comparison). **It could not be completed as a real behavioral test.**
No `codex` binary is installed anywhere reachable from this machine, and — the
actual blocker, since the npm package itself is installable
(`npm view @openai/codex version` → `0.149.0`, registry reachable) — **no
`OPENAI_API_KEY` or any Codex credential exists in this environment**
(`env | grep -i -E 'openai|codex'` → empty). Acquiring one is a credential/
auth-wall act, named explicitly in this seat's own boot doc as one of the
three things that escalates to the operator rather than something a stream
obtains on its own initiative. This stream did NOT attempt to install or
authenticate Codex to work around that. What it did instead: built a scratch,
uncommitted `.codex/agents/zeo-stream.toml` in `/private/tmp` scratchpad
(never inside `org` or any work repo), confirmed the documented schema can
structurally hold a `zeo-stream`-shaped persona, then deleted it —
**a schema/shape check, not an invocation**. Everything else below is
textual/documentation comparison, re-verified against primary sources
live this session, extended past what SOW-2 fetched, but textual all the
same. This limitation is itself a finding, not a footnote: this org currently
has no way to behaviorally verify a Codex swap claim without an operator
first provisioning a credential.

---

## THE FORK

QUESTION:
can Codex's real subagent invocation model carry Master's
always-on, continuously-triaging, self-spawning session pattern, or does a
Codex-side "swap" actually require a structurally different invocation shape
to achieve the same practical outcome (streams get worked, rulings get made,
without losing real behavior)?

**Master's real job, enumerated from `roles/BOOT-MASTER.md` +
`roles/agents/zeo-master.md`, both read to EOF this session:**
1. One human-triggered launch (`tmux new` + keychain unlock + `cd` +
   `claude --agent zeo-master --permission-mode acceptEdits`) starts an
   **arbitrarily long, continuous session** — not a one-shot invocation.
2. Inside that one session, Master performs many acts **unprompted**: first
   act `zeo --triage .`, reads open questions oldest-first to EOF, all
   without a human asking for each step.
3. Master **spawns multiple `zeo-stream` subagents over the session's
   lifetime**, each scoped to a stream id, via its own initiative — not
   because a human asked it to spawn each one.
4. Master rules on `RULING-REQUESTED` escalations as they surface during the
   session, files rulings, relays them.
5. Master runs the merge ritual (rebase, gate, `--no-ff` merge, gate again,
   push to trunk) using **elevated permissions a stream seat is explicitly
   denied** (`.claude/settings.json` denies `git push`/`merge`/`rebase` for a
   stream; `zeo-master.md` states plainly this denial is wrong for Master and
   Master runs with `acceptEdits` instead, issuing trunk operations itself).
6. Durability audit at session close.

**Codex's real subagent model, per primary sources fetched live this
session** (`learn.chatgpt.com/docs/agent-configuration/subagents`,
`.../non-interactive-mode`, `.../agent-approvals-security`,
`.../github-action` — the first was SOW-2's own citation, re-verified; the
other three were not fetched by SOW-2 and add real depth):
- Subagent invocation is **explicit-request at standard tiers**; proactive,
  unprompted delegation is **Ultra-tier only** — SOW-2's finding, confirmed
  verbatim again this session.
- A subagent's tool/permission scope is **bounded by its parent session**
  ("Subagents inherit your current sandbox policy," "...the permission mode
  selected beneath the composer," "...use the tools available to the parent
  chat") — it cannot escalate beyond its parent, structurally different from
  Master's own elevated-vs-stream permission split, which depends on the
  SEAT (Master vs stream), not nesting depth.
- Nested subagent spawning (a subagent spawning a further subagent) is
  **undocumented** — not confirmed to exist, not confirmed absent, silence.
- **A genuine, previously-unfound non-interactive automation path does
  exist**: `codex exec "<prompt>"` runs headless "in scripts and CI without
  opening the interactive TUI," explicitly named for "pipelines (CI,
  pre-merge checks, scheduled jobs)"; `--ask-for-approval never` and
  `--sandbox workspace-write` remove the interactive approval loop; a
  documented GitHub Action exists, event-triggered (`pull_request`,
  `workflow_dispatch`) with credentials via a GitHub secret rather than an
  interactive per-repo trust click. This directly answers the charter's item
  4 (a scriptable, non-interactive trust/dispatch path DOES exist, contrary
  to what SOW-2's narrower fetch left open) — but it is **event-triggered
  per invocation**, not a single session that stays up and self-triages
  indefinitely the way a live Master session does. Neither `codex exec` nor
  the GitHub Action docs mention selecting a named `.codex/agents/*.toml`
  persona as part of the non-interactive call — as documented, non-interactive
  mode runs a plain prompt, not an explicitly-dispatched persona.

**The divergence, named plainly, not papered over:** Master's defining
behavior is ONE launch producing MANY unprompted acts (triage, spawn, rule,
merge) across an open-ended session. Codex's documented mechanisms give two
things that are each real but neither of which is that: (a) an
explicit-request subagent inside an interactively-open session (a human or a
Claude-Code-style harness has to be there driving it turn by turn), or (b) a
non-interactive `codex exec`/GitHub-Action invocation that runs ONE task to
completion per trigger, then exits — closer to a single stream's SOW than to
a standing Master session. Neither documented mechanism, as fetched and read
this session, describes a subagent or `codex exec` call that stays resident,
polls a queue, and dispatches further work on its own judgment the way
Master does today.

---

APPROACHES:

- name: **A — Direct architectural port**: build `.codex/agents/{zeo-master,zeo-stream,zeo-sparring}.toml` mirroring `.claude/agents/*.md` 1:1, run Master as a long-lived interactive Codex session the same way it runs in Claude Code today.
  evidence: "The TOML schema structurally CAN hold a zeo-stream-shaped persona (this session's own scratch-file check, deleted after). The seat-split file-per-persona shape already exists live in 3 of 4 work repos (org/zero-employee/ducktyper each carry zeo-master.md/zeo-sparring.md/zeo-stream.md as separate files) — Codex's per-persona TOML convention is a genuine structural analogue, not a stretch. BUT: nothing in the fetched subagent docs describes a subagent as capable of unattended queue triage or self-directed spawning across a long session independent of continuous human/harness interaction the way Claude Code's Agent tool + this seat's own always-on instructions do; the docs explicitly scope proactive delegation to Ultra-tier and even then only 'when parallel agents would materially improve speed or quality' within an active conversation, not as a standing daemon."
  tradeoff: "If built as literally proposed, this approach may not actually produce Master's real behavior even though the file format looks equivalent — the charter's own explicit warning ('do not paper over it with an optimistic TOML file that looks equivalent but isn't') applies directly to this approach. It also could not be behaviorally verified in this session (no credential) — if chosen, whoever builds it should expect the first real test to be the first time anyone learns whether it actually holds up, not before."

- name: **B — Event-triggered non-interactive sessions** (`codex exec` / GitHub Action), each running the same `zeo --triage`/boot-doc flow a live Master session runs today, dispatched per-event or on a schedule rather than staying resident.
  evidence: "`codex exec` is real, documented, explicitly built for 'pipelines (CI, pre-merge checks, scheduled jobs),' supports `--json` for machine-parseable output a wrapper script could act on, and `--ask-for-approval never` + `--sandbox workspace-write` remove the interactive trust/approval loop entirely — this is Codex's actual documented answer to the charter's item 4 (scriptable trust), which SOW-2 did not find. Because `zeo` itself is confirmed tool-agnostic (a standalone uv-installed Python CLI reading/writing the corpus via disk I/O, not a Claude-Code-specific construct — verified this session via `which zeo`/`zeo --help`), the SAME `zeo --triage .` / `zeo --locate` commands a Master session runs today would run identically inside a `codex exec` invocation."
  tradeoff: "This is the charter's own named 'realistic shape' possibility, and this recon's evidence points toward it being the closer match: it trades continuous unattended operation for periodic, triggered runs (a cron schedule, a GitHub event, or a human explicitly kicking one off) — real work still gets done and real doctrine still gets read/written, but the SPECIFIC behavior of Master noticing a fresh escalation minutes after it lands and reacting inside the same open session is lost; escalations would only get seen at the next triggered run. This is a genuine behavior change, not just an implementation detail, and should be named as such rather than sold as full parity."

- name: **C — Human-in-the-loop Codex sessions**, explicitly invoked per work session (much like how a Claude Code Master session itself starts today, per `roles/BOOT-MASTER.md`'s own `tmux new` + `claude --agent` launch sequence), using `.codex/agents/*.toml` personas for the explicit-request delegation Codex's standard tiers do support, without claiming the always-on daemon behavior.
  evidence: "This does not require Ultra-tier proactive delegation, which the docs gate off from standard tiers entirely — it only needs the explicit-request subagent behavior, which IS documented and available today at standard tiers ('ask for subagents or parallel agent work directly'). It also matches how THIS ORG'S OWN Claude Code Master session already starts (a human runs `tmux new` + unlock + `claude --agent zeo-master`) — the launch step has always been human-triggered even on Claude Code; what changes under Codex is that the SESSION ITSELF, once running, would need more frequent human nudges to keep triaging/spawning, rather than doing so unprompted for the session's full duration."
  tradeoff: "Closest to 'just use Codex like a human uses Claude Code interactively today,' but does not achieve the specific always-on triage/spawn/rule loop that makes a Master session valuable between human check-ins — it shifts more of the cadence burden onto a human operator's attention than Claude Code's current Master pattern requires, which may or may not be an acceptable cost depending on how much unattended time this org actually relies on today (a question this filing does not attempt to answer quantitatively)."

---

## Honest bottom line on "full architectural parity"

Given what this recon found — textual only, no completed behavioral test,
named plainly above — **full architectural parity (an unattended, continuously
self-triaging Codex Master session, identical in cadence to today's Claude
Code Master) does not look achievable given Codex's documented invocation
model as currently published.** Every real automation path found (`codex
exec`, the GitHub Action, explicit-request subagents) is either
per-invocation/event-triggered or requires an active interactive session with
a human or harness present. The practical shape a "smooth swap" more likely
takes, per this recon, is approach B or C — periodic or human-triggered Codex
sessions running the same `zeo` verbs Claude Code uses today — achieving the
operator's real underlying goal (work continues, doctrine stays readable and
writable, no data or process is lost) without claiming an unattended-daemon
equivalence the docs do not support. This is named honestly per the charter's
own DoD, not softened to please the "full replication" framing in the
original ask.

---

NOT DECIDING HERE:

This filing does not ship any `.codex/agents/*.toml` or `.codex/config.toml`
as real, committed doctrine — only a subsequent Master ruling does. It does
not choose between approaches A/B/C above; that is a Master's ruling (with
Sparring co-sign per RULING-286 s4 if the ruling is org-scope). It does not
resolve the undone behavioral test — no `OPENAI_API_KEY` or Codex credential
was available in this environment, and this stream correctly did not attempt
to acquire one unilaterally, since that is an operator-only act. It does not
touch Claude Code's own seat definitions (`.claude/agents/*.md` /
`roles/agents/*.md`) in any repo. It does not migrate any actual ongoing work
to Codex. It does not modify the AGENTS.md bridge SOW-2 shipped — recon found
no reason to.
