---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 5
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "operator directive 2026-08-21 (credential now provisioned, real codex
  CLI installed and authenticated; also directs investigation of a daemon/app-server
  surface Master found in `codex --help` / `codex app-server --help` that SOW-4's
  web-docs-only recon never found)"
resolved_by: "ruling: 353"
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 56f0618
last_head_work_repo: 56f0618
issue_first: true
done_when: "Master reads this SOW's daemon finding (s1) and either (a) rules the
  finding does not change RULING-351 (in which case this stream's B+C build, s2-s4,
  stands as the follow-on charter's actual output) or (b) rules that it does, and
  reopens RULING-351 per its own s4 reopening trigger. Either way, this SOW's own
  `status: RULING-REQUESTED` clears when Master's ruling cites it."
restaufwand: 3
ledger:
  - claim: credential-gate-confirmed-open-real-codex-cli-installed-and-authenticated
    state: FINDING
    commit: self
    check: "`which codex` -> /opt/homebrew/bin/codex; `codex --version` -> codex-cli
      0.149.0; `codex doctor` -> 19 ok / 1 idle / 0 warn / 0 fail, auth mode: chatgpt,
      stored ChatGPT tokens: true; `ls -la ~/.codex` -> populated CODEX_HOME
      (auth.json, state/logs/goals/memories sqlite DBs, skills/, tmp/). RULING-351 s3's
      hard precondition is satisfied; the follow-on build is authorized to start."
    gate: "recon — which/version/doctor/ls against the live installed binary"
  - claim: app-server-daemon-is-session-connection-infrastructure-not-an-autonomous-dispatch-mode-does-not-change-ruling-351
    state: FINDING
    commit: self
    check: "Read `codex app-server --help`, `codex app-server daemon --help`, and
      every daemon subcommand's own --help (bootstrap/start/restart/stop/
      enable-remote-control/version) to EOF, plus `codex agents --help`,
      `codex queue --help`, `codex resume --help`, `codex fork --help`,
      `codex exec-server --help`, `codex remote-control --help`. Then tested
      behaviorally: `codex app-server daemon start` -> real error, not a fabricated
      guess: 'managed standalone Codex install not found at
      ~/.codex/packages/standalone/current/codex ... This command requires the
      standalone install managed by the Codex installer' (a SEPARATE installer path
      from this machine's brew-installed CLI, never run — installing it is out of
      this stream's authorized scope, same discipline as declining to install a
      second credential unilaterally). `codex app-server daemon version` (a
      non-interactive query) -> 'failed to connect to
      ~/.codex/app-server-control/app-server-control.sock: No such file or directory'
      -- it is a CLIENT that connects to an already-running daemon, it does not spin
      one up. `codex queue --thread nonexistent-thread-id --message test` ->
      'Error: No active session found matching nonexistent-thread-id.' -- queue
      requires an EXISTING human-started session/thread id; it cannot originate work
      on its own. `codex doctor --json` confirms `app_server.status: not running
      (ephemeral mode)` both before and after the failed start attempt (state dir
      left with two empty lock files, cleaned up; no stray process). CONCLUSION,
      cross-checked against the help text's own vocabulary ('durable local
      app-server management for SSH-driven use', 'browse all agent sessions on the
      SHARED local app-server daemon', 'register an existing WebSocket exec-server
      as a remote environment', 'pairing code', '--concurrent-requests default 1',
      'connect the TUI to a remote app server endpoint'): this is a CONNECTION/
      TRANSPORT MULTIPLEXING layer -- it lets multiple interactive CLIENTS (a second
      terminal, an SSH session, a phone) attach to and resume sessions a human
      already started on a shared local process. Nothing in any --help text or any
      live behavioral probe describes unprompted queue polling, autonomous triage,
      or self-directed work dispatch independent of a human-started thread. This
      does NOT contradict RULING-351's central finding (no mode at any tier stays
      resident and dispatches work on its own judgment across an open session) --
      it is orthogonal infrastructure (session persistence/remote-attach), not the
      daemon RULING-351 was asked about. Also checked: the public learn.chatgpt.com
      docs do not cover this surface at all (`.../docs/app-server-daemon` -> HTTP
      404; the install script at releases.openai.com/codex/install.sh, redirect
      target of chatgpt.com/codex/install.sh, contains no SSH/daemon/autonomous-mode
      documentation) -- SOW-4's original web-docs-only recon could not have found
      this, exactly as flagged; the CLI's own --help text is the more authoritative
      source and was used here."
    gate: "recon — --help text read to EOF for every daemon-adjacent subcommand,
      plus 4 live behavioral probes against the real installed binary (daemon start,
      daemon version, queue against a fake thread, doctor --json before/after)"
  - claim: approach-b-codex-exec-mechanism-confirmed-working-for-pure-text-turns-but-shell-command-execution-blocked-by-a-missing-local-component-not-attempted-to-work-around
    state: FINDING
    commit: self
    check: "`codex exec \"Reply with exactly the text OK...\" --sandbox read-only
      --json < /dev/null` -> clean thread.started/turn.started/item.completed
      ('OK')/turn.completed JSONL sequence -- the exec mechanism, auth, and
      non-interactive JSON output are real and working end to end. BUT: every
      attempt to have it run an actual shell command (`zeo --triage .`, plain
      `echo`) failed identically: 'ERROR codex_core::tools::router: error=timed out
      negotiating with the code-mode host', twice per attempt before the turn gave
      up honestly ('I can't truthfully report that the command printed anything' --
      the model did NOT fabricate output when its own tool failed, worth noting).
      Root-caused, not left as a mystery: `codex features list` shows
      `code_mode_host: stable, true` (the active, enforced shell-exec routing path
      on this CLI version) while `shell_tool`/`unified_exec` are also stable but not
      the active path; `--disable code_mode_host` does not fall back to a classic
      shell tool, it fails closed with an explicit message: 'Code Mode is
      unavailable because code-mode host is disabled ... enable
      features.code_mode_host and install codex-code-mode-host.' Found the actual
      binary already present on disk from the brew cask:
      /opt/homebrew/Caskroom/codex/0.149.0/bin/codex-code-mode-host -- but it is NOT
      symlinked into PATH (only bin/codex is), and adding it to PATH did not fix the
      timeout (it needs to be running as a service, not just resolvable -- launching
      it as a background service is a local-machine environment change beyond this
      stream's authorized scope, same discipline applied to the daemon's separate
      installer above). Did not force past this. This is a genuine, reproducible,
      machine-specific environment gap in shell-exec routing on this Codex install,
      SEPARATE FROM the daemon question above -- it blocks a full end-to-end 'ran a
      real zeo command via codex exec and saw real corpus output' proof tonight, but
      does not indicate approach B's documented mechanism (`codex exec` +
      `--sandbox`/`--ask-for-approval` equivalent + `--json`) is unsound -- the
      pure-text round-trip proves the invocation/auth/output pipeline works; the gap
      is narrowly in this machine's shell-command execution backend."
    gate: "recon — 6 live codex exec invocations against the real authenticated
      CLI, cross-checked against codex features list and the brew cask's own file
      layout"
  - claim: approach-c-toml-persona-does-not-actually-load-under-codex-exec-behaviorally-confirmed-not-assumed-true-interactive-tui-path-untested-because-it-requires-a-live-terminal-this-session-does-not-have
    state: FINDING
    commit: self
    check: "Built .codex/agents/zeo-stream.toml (project-scoped path confirmed
      correct per live-refetched learn.chatgpt.com/docs/agent-configuration/
      subagents: '.codex/agents/ for project-scoped agents', matches what was
      built). Tested via `codex exec \"Delegate to the subagent named zeo-stream:
      ask it what zeo verb it should run as its first action, verbatim per its
      config...\"`. Real collab_tool_call (tool: wait) events fired, proving SOME
      delegation machinery activated -- but the returned answer was 'zeo prime',
      A COMMAND THAT DOES NOT EXIST anywhere in the TOML, in real `zeo --help`
      output, or anywhere in this corpus. The TOML's actual first-act instruction is
      `zeo --triage .`. A second probe asking for the agent's own description
      verbatim returned a generic paraphrase ('ZEO stream agent'), not the real
      description string. A canary string planted at the top of
      developer_instructions was never recoverable through any indirect probe
      (direct requests to quote system/developer instructions were correctly
      refused as a safety boundary, which is not itself informative either way).
      Background code-mode-host timeout errors fired silently during one of these
      delegation attempts too. CONCLUSION: under `codex exec` specifically, naming
      this agent in a prompt does NOT load this file's real contents into the
      subagent context -- the parent model fabricates plausible-sounding answers
      associated with the agent's name/description instead of reading the TOML.
      This is the exact 'looks equivalent but isn't' risk RULING-351 s1 named for
      approach A, now caught BEHAVIORALLY for approach C's codex-exec path, where
      SOW-4 could only leave it as an open question ('neither codex exec nor the
      GitHub Action documents selecting a persona' -- confirmed true, AND now known
      to actually misbehave rather than just being undocumented). Separately
      attempted the TRUE interactive TUI path (`codex` with no subcommand, piped
      stdin) since that IS approach C's real documented trigger class per RULING-351
      s2/s8 Amendment 1 (a human starts an interactive session) -- it refused
      immediately and cleanly with 'Error: stdin is not a terminal', an honest,
      structural limitation of this non-interactive tool environment, not a fudged
      or fabricated result. The TOML's real interactive-session behavior remains
      UNTESTED, named plainly as a gap rather than assumed either way. Fixed the
      TOML afterward to record this exact gap in its own developer_instructions
      (self-documenting, so a future operator invoking it interactively is warned
      not to trust codex-exec-mode delegation claims about it) rather than silently
      shipping a file that looks correct but was shown to misbehave in the one mode
      actually testable tonight."
    gate: "recon — 4 live codex exec delegation probes plus 1 live interactive-TUI
      probe against the real installed binary, canary-string method"
  - claim: zeo-verb-list-reconfirmed-against-live-zeo-0.4.4-with-one-honest-discrepancy-from-sparrings-same-day-finding
    state: FINDING
    commit: self
    check: "`zeo --help` -> orient/new/work/next/board/branches/triage/digest/
      index/mint/hooks/init/scaffold/bridges/equip/cold-start/sow/intake/doctor/
      artifact, no --locate listed as a first-class verb (matches Sparring's
      Amendment 1). BUT: `zeo --locate codex-multi-tool-adoption` run live this
      session on `zeo --version` 0.4.4 -> WORKS, produces the same real orientation
      output `zeo --locate` produced at this session's own FIRST ACT boot step --
      differs from Sparring's same-day cosign which found it erroring. Not chased
      further (out of this SOW's charter; git log shows a same-day `v0.4.4` release
      landed after Sparring's probe, most likely explanation but not confirmed).
      Named honestly rather than silently trusting either finding. Does not change
      anything below: this SOW follows Amendment 1's instruction regardless and
      names only verbs independently confirmed live -- `zeo --triage .`,
      `zeo orient --json`, `zeo next --json`, `zeo work`, `zeo --inbox <stream>` --
      all re-run clean this session."
    gate: "recon — zeo --help / --version / live verb re-runs this session"
  - claim: approach-c-toml-persona-built-and-committed-to-real-doctrine-first-time-this-stream-is-authorized-to-ship-it
    state: SHIPPED
    commit: self
    check: ".codex/agents/zeo-stream.toml exists at
      /Users/rodbot/code/zeroemployeeorg/org/.codex/agents/zeo-stream.toml,
      project-scoped per the confirmed-correct path convention, carrying the real
      zeo-stream seat discipline (FIRST ACT verb, escalation rule, explicit-pathspec
      commit discipline, write-set/sandbox-inheritance note) translated from
      roles/agents/zeo-stream.md, PLUS this session's own known-gap disclosure
      (s4's finding, above) written into its own developer_instructions so a future
      reader is warned in-file, not just in this SOW. Trigger class assigned
      explicitly per RULING-351 s8 Amendment 2: human-in-the-loop, operator-
      initiated swap sessions only -- named in both the TOML's own description
      field and this ledger entry. `check: none — this is a config file shipped as
      doctrine, not a code path with an automated gate; its own FINDING entry above
      is the check on whether it actually works as intended, and that check is
      negative for codex-exec mode, unconfirmed for true interactive mode.`"
    gate: "none — config file; behavioral verification is s4's FINDING entry above,
      not a separate automated gate"
next_three_acts:
  - "Master reads s1 (the daemon finding) and rules whether it changes RULING-351;
    if Master agrees it does not, this SOW's B+C build (s2-s4) stands as the
    follow-on charter's actual delivered output and this SOW's status can close"
  - "if a real end-to-end 'ran a live zeo command through codex exec, saw real
    corpus output' proof is still wanted, whoever picks this up next needs either
    this machine's code-mode-host component actually running as a service (a
    local-environment change, not a doctrine change, likely a short `brew`/launchd
    fix) or a different machine where it already works -- named as the concrete
    remaining gap, not vague 'more testing needed'"
  - "the .codex/agents/zeo-stream.toml persona's TRUE interactive-session behavior
    (as opposed to the codex-exec misbehavior confirmed this session) remains
    genuinely untested -- needs a human at a real terminal running `codex`
    interactively and mentioning zeo-stream by name, watching whether the real
    FIRST ACT verb and escalation rule actually surface, not a non-interactive
    stand-in"
---

# codex-multi-tool-adoption — SOW-5 — daemon recon (does not change RULING-351) + B/C build, both behaviorally tested for real, one real gap found in each

## 0 — what changed, stated first

The operator provisioned a real Codex credential since RULING-351 (§3's hard
precondition). Verified this session: `codex-cli 0.149.0`, `codex doctor` 19 ok /
1 idle / 0 warn / 0 fail, `auth mode: chatgpt`, `stored ChatGPT tokens: true`. The
follow-on build RULING-351 gated is authorized to start.

Before building anything, this SOW was directed to investigate a daemon/app-server
surface Master found live in `codex --help` / `codex app-server --help` — genuinely
not in SOW-4's own recon, because SOW-4's scope was the public
`learn.chatgpt.com/docs/*` pages, which do not document this layer at all (`.../docs/
app-server-daemon` returns HTTP 404, confirmed live this session). The CLI's own
`--help` output is the more authoritative source here, and was used directly.

## 1 — the daemon investigation: does NOT change RULING-351's finding

Read every `--help` page in the `codex app-server daemon` family and its neighbors
(`agents`, `queue`, `resume`, `fork`, `exec-server`, `remote-control`) to EOF, then
tested behaviorally rather than trusting the text alone:

- `codex app-server daemon start` fails immediately, honestly: it requires a
  **separate, standalone Codex installer** (`curl -fsSL https://chatgpt.com/codex/
  install.sh | sh` → redirects to `releases.openai.com/codex/install.sh`), distinct
  from this machine's brew-installed CLI. Not run — installing a second Codex
  distribution to chase this further is outside this stream's authorized scope,
  the same discipline SOW-4 applied to not acquiring a credential unilaterally.
  Left two empty lock files behind (`app-server.pid.lock`, `daemon.lock`); cleaned
  up, confirmed via `codex doctor` that `app_server.status` still reads "not
  running" afterward.
- `codex app-server daemon version` (a query, not a start) fails trying to connect
  to a control socket that doesn't exist — it is a **client**, not something that
  spins up a daemon implicitly.
- `codex queue --thread nonexistent-thread-id --message test` → `Error: No active
  session found matching 'nonexistent-thread-id'.` **Queue requires an existing,
  human-started session/thread to attach a message to.** It cannot originate work.
- The help text's own vocabulary is consistently about **connection/transport**,
  not dispatch: "durable local app-server management for **SSH-driven use**"
  (bootstrap), "browse all agent sessions on the **shared** local app-server
  daemon" (agents), "register an existing WebSocket exec-server as a **remote
  environment**" (exec-server forward), "create and print a short-lived **manual
  pairing code**" (remote-control pair), "**connect the TUI** to a remote app
  server endpoint" (--remote), `--concurrent-requests` defaulting to 1.

**Conclusion:** this is a **connection-multiplexing layer** — it lets multiple
interactive clients (a second terminal, an SSH session, a phone, VS Code) attach to
and resume sessions a human already started on one shared local process, the same
practical shape as `tmux attach` for Codex sessions rather than a new invocation
paradigm. Nothing found — not in the help text, not in four live behavioral probes —
describes unprompted queue polling, autonomous unrequested triage, or self-directed
work dispatch independent of a human-started thread. **This does not contradict
RULING-351's central finding** (no mode at any tier stays resident and dispatches
work on its own judgment across an open session); it answers a different question
("can multiple clients share one Codex session," not "can Codex run unattended").
Per the operator's own instruction: this is reported as new evidence, not silently
built around — but the finding is that it does NOT move RULING-351, so per the
operator's own branching instruction (§2 vs §3 of the dispatch), this SOW proceeds
to build B+C rather than opening a fresh design/ fork. Filed `RULING-REQUESTED`
regardless (see §4) so Master reviews this reasoning rather than trusting this
stream's own unilateral judgment on a question this corpus's own doctrine treats as
Master's to close.

## 2 — approach B: mechanism confirmed real, shell-exec blocked by a local gap

`codex exec` genuinely works end-to-end for pure-text turns: clean `thread.started`
→ `turn.started` → `item.completed` → `turn.completed` JSONL, correct model
response, real auth. **But every attempt to have it run an actual shell command —
including the exact read-only `zeo --triage .` command RULING-351 names as B's
target verb — failed** with `timed out negotiating with the code-mode host`,
reproducibly, across six separate invocations.

Root-caused rather than left as a mystery: this Codex version routes all shell
execution through a `code_mode_host` feature (`stable: true`, the active enforced
path — `shell_tool`/`unified_exec` are also `stable` but not what's wired up).
`--disable code_mode_host` doesn't fall back to a classic shell tool; it fails
closed: `Code Mode is unavailable ... install codex-code-mode-host`. The binary
already exists on disk from the brew cask
(`/opt/homebrew/Caskroom/codex/0.149.0/bin/codex-code-mode-host`) but isn't
symlinked to PATH and isn't running as a service; adding it to PATH alone didn't
fix the timeout, and actually launching it as a background service is a
local-machine change this stream did not make, for the same reason it didn't
install the daemon's separate installer above — out of authorized scope for a
stream investigating and building doctrine, not administering this machine's
service layer.

**Net finding:** approach B's documented mechanism is sound and its non-shell
invocation path is behaviorally proven; a full "ran the real triage command and
saw real corpus output" proof is blocked tonight by a reproducible, named,
machine-specific gap — not a defect in the approach itself. No result was
fabricated to paper over this; the model itself declined to claim fake output when
its own tool failed ("I can't truthfully report that the command printed
anything"), which is worth recording as a small positive data point about honesty
under tool failure, though not load-bearing for this SOW's own claims.

## 3 — approach C: the persona file does not load under `codex exec` — caught behaviorally, not left as a documentation gap

Built `.codex/agents/zeo-stream.toml` (path confirmed correct against a live
re-fetch: `.codex/agents/` for project-scoped agents) carrying the real
`zeo-stream` seat discipline translated from `roles/agents/zeo-stream.md` — the
real FIRST ACT verb (`zeo --triage .`), the escalation rule, explicit-pathspec
commit discipline, and a write-set note that Codex subagents inherit their parent
session's sandbox/permissions (cannot escalate beyond it, per the live docs).
Trigger class assigned explicitly per RULING-351 §8 Amendment 2: human-in-the-loop,
operator-initiated swap sessions, not scheduled/CI dispatch — stated in the TOML's
own `description` field, not left implicit.

Then **tested it for real**, which SOW-4 could not do (it only confirmed the schema
could structurally hold a persona, never invoked one). Delegating to `zeo-stream`
by name via `codex exec` did activate real delegation machinery (`collab_tool_call`
events, tool `wait`) — but the returned content did not match the file. Asked what
its first-act verb was, it answered **`zeo prime`** — a command that does not exist
anywhere in the TOML, in real `zeo --help` output, or anywhere in this corpus. A
second probe for its own description returned a generic paraphrase, not the real
string. **Conclusion: under `codex exec` specifically, naming this agent in a
prompt does not load this file's real contents — the parent model fabricates
plausible answers associated with the agent's name instead.** This is exactly the
"looks equivalent but isn't" risk RULING-351 §1 named for approach A, now caught
behaviorally for approach C's `codex exec` path, where SOW-4 could only leave it as
an open documentation question. This finding is written into the TOML's own
`developer_instructions` so a future reader is warned in-file.

**What remains genuinely untested, named plainly rather than assumed:** approach
C's real, documented trigger class is a human at an *interactive* Codex TUI
session, not `codex exec`. This session tried that too (`codex` with piped stdin)
and got an honest, structural refusal — `Error: stdin is not a terminal` — because
this tool environment has no live terminal to drive a TUI with. The persona's
actual behavior under a genuine interactive session is unverified. This is stated
as a gap, not silently assumed to work because the file exists, and not silently
assumed to fail because `codex exec` misbehaved — those are two different
invocation paths and this SOW does not conflate them.

## 4 — why this files `RULING-REQUESTED` rather than just `SHIPPED`

Per the operator's own branching instruction: a daemon finding that changes
RULING-351's picture is Master's to rule on, not this stream's to decide
unilaterally. §1's conclusion is that it does *not* change the picture — but that
conclusion is itself the kind of judgment this corpus's own discipline (RULING-286,
applied identically to every design-genre fork this session) reserves for
Master, not a stream escalating only when it thinks something changed and staying
silent otherwise. Filing `RULING-REQUESTED` puts the daemon reasoning (§1) and the
two behavioral gaps found while building (§2, §3) in front of Master explicitly,
with this stream's own lean stated plainly: **the daemon does not warrant reopening
RULING-351; the B+C artifacts built and tested this session (the TOML at §3, the
confirmed-working non-shell `codex exec` pipeline at §2) are the follow-on
charter's real delivered output, with two honestly-named remaining gaps (shell-exec
routing, true-interactive-TUI persona loading) rather than a false claim of
complete parity.**

## 5 — what was NOT done, matching the dispatch's own boundaries

No credential was acquired (already provisioned). No daemon/standalone installer
was installed. No `code-mode-host` service was launched in the background to force
past the shell-exec gap. No production work was migrated to Codex — every
invocation this session was a throwaway test against read-only or pure-text
prompts. Claude Code's own seat definitions (`.claude/agents/*.md`,
`roles/agents/*.md`) were read but not touched. No fabricated test result appears
anywhere above — every FINDING names either a real success, a real reproducible
failure with its root cause, or an honestly-stated "untested, here is exactly why."

## Channel audit

All decisions and the one ruling-request this session are filed in this SOW; no
side-channel chat decision exists outside it.
