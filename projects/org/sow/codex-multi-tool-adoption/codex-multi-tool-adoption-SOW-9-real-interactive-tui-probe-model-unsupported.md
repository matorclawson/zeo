---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 9
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 8
requested_by: "RULING-353 s5's own named remaining act: 'a human runs `codex`
  interactively at a real terminal and invokes zeo-stream by name to test
  the persona's true, documented trigger class, which this session's
  non-interactive environment structurally could not do' -- dispatched as
  stream codex-multi-tool-adoption-interactive-tui-probe after the operator
  ran that exact test today, for the first time in this org's history, and
  pasted the real transcript for this stream to record precisely."
status: FINDING
lifecycle: RECON-RECORD
issue_first: true
done_when: "the operator's real interactive-TUI transcript is recorded
  verbatim, the persona-file-content-loaded claim is independently
  re-verified against the real TOML and the real session rollout JSONL (not
  just the pasted transcript), the root cause of the 'unsupported model'
  failure is identified from a real, machine-sourced error string (not
  guessed), and what remains genuinely open (the persona's first act
  actually executing under a live interactive session) is named honestly as
  still unanswered"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: the-operators-real-transcript-is-recorded-verbatim
    state: DONE
    commit: self
    check: "Verbatim transcript below, quoted exactly as pasted by the
      operator from a real `codex` TUI session (standalone install
      0.149.0, real ChatGPT auth, confirmed healthy via `codex doctor`
      immediately before the run, per the dispatch)."
    gate: "recon -- transcript reproduced verbatim in this SOW body"
  - claim: persona-file-content-genuinely-loaded-CONFIRMED-independently-two-ways
    state: DONE
    commit: self
    check: "(1) Read the real file at
      /Users/rodbot/code/zeroemployeeorg/org/.codex/agents/zeo-stream.toml
      line 57: `model = \"gpt-5.1-codex\"` -- an exact match to the string
      the parent model's error cited as unsupported. A fabricated response
      (the SOW-5 class of failure, where the parent model invented a
      plausible but nonexistent `zeo prime` command instead of reading the
      file) would have no way to produce this exact, correct, real string.
      (2) Went further than the dispatch's own evidence: found and read the
      REAL session rollout JSONL for this exact run at
      ~/.codex/sessions/2026/08/21/rollout-2026-08-21T21-51-15-01a02617-972b-78a1-b097-2357df4e93ac.jsonl
      (the subagent thread, forked_from_id matching the parent thread's
      rollout). Line 11's `thread_settings_applied` event shows
      `\"thread_settings\":{\"model\":\"gpt-5.1-codex\", ...}` --
      the real Codex runtime itself, not just the parent model's prose,
      applied gpt-5.1-codex as this subagent thread's configured model,
      genuinely reading it from the TOML. This is machine-sourced
      confirmation, not just re-trusting the parent model's own account of
      what it read."
    gate: "recon -- direct Read of the live .codex/agents/zeo-stream.toml,
      cross-checked against the real session rollout JSONL's own
      thread_settings_applied event for the exact subagent thread"
  - claim: the-unsupported-model-failure-root-cause-CONFIRMED-not-guessed
    state: DONE
    commit: self
    check: "Read the real rollout JSONL's `task_complete` event (ordinal 18
      and, on the retry, ordinal 23) for the exact subagent thread. Real
      API error, verbatim: `{\"type\":\"error\",\"status\":400,\"error\":
      {\"type\":\"invalid_request_error\",\"message\":\"The 'gpt-5.1-codex'
      model is not supported when using Codex with a ChatGPT account.\"}}`.
      This is a genuine 400 invalid_request_error from the real API, not a
      guess or inference -- it states plainly that gpt-5.1-codex is
      categorically not offered to ChatGPT-auth accounts on this account/
      session, distinct from (not the same class of problem as) a
      temporarily-unavailable or rate-limited model. The parent session's
      own active model, confirmed via both the TUI banner ('Model changed
      to gpt-5.6-terra medium') and this machine's
      `~/.codex/config.toml` (`model = \"gpt-5.6-terra\"`, line 1) and
      `codex doctor`'s Configuration section (`model  gpt-5.6-terra ·
      openai`), is a newer/different model tier than the TOML's pinned
      gpt-5.1-codex -- consistent with, though not textually proven
      identical to, an account/session tier where the older pinned string
      has been retired for ChatGPT-auth use."
    gate: "recon -- direct read of the real subagent thread's rollout
      JSONL task_complete error payload; cross-checked against
      ~/.codex/config.toml and `codex doctor` output on the live machine"
  - claim: the-root-zeo-stream-path-is-an-addressing-convention-not-a-container-CONFIRMED
    state: DONE
    commit: self
    check: "Read the same rollout JSONL's session_meta (ordinal 0) and the
      agent_message events (ordinals 17, 22). `source.subagent.
      thread_spawn.agent_path` is literally the string
      `/root/zeo_stream`, and the agent_message events show
      `\"author\":\"/root\"` / `\"recipient\":\"/root/zeo_stream\"` -- this
      is Codex's own internal multi-agent message-addressing namespace
      (parent orchestrator conventionally named `/root`, subagent addressed
      as a child path under it), NOT a filesystem or container path. Direct
      counter-evidence against a container/sandbox reading: the SAME event's
      `permission_profile.file_system` and the turn_context's
      `file_system_sandbox_policy` both show real, specific, restricted
      entries scoped to the REAL on-disk repo path
      `/Users/rodbot/code/zeroemployeeorg/org` (read/write per-path grants,
      plus /tmp and tmpdir) -- not a /root home directory, not a generic
      container filesystem. `codex --help`'s own `agents` subcommand
      description ('Browse all agent sessions on the shared local
      app-server daemon') and `codex doctor`'s Background Server section
      (`app-server  not running (ephemeral mode)`) were checked as a
      possible sandboxing explanation and found NOT to apply here --
      no daemon was running during this session, so the subagent thread
      ran in-process/ephemeral, not via any daemon-mediated remote
      execution."
    gate: "recon -- direct read of the real rollout JSONL's session_meta,
      agent_message, and turn_context events; cross-checked codex --help
      and codex doctor's Background Server section on the live machine"
  - claim: bug-is-systemic-not-isolated-to-zeo-stream-CONFIRMED
    state: DONE
    commit: self
    check: "Grepped all three shipped persona files for the model pin:
      `.codex/agents/zeo-master.toml:60`, `.codex/agents/zeo-sparring.
      toml:66`, `.codex/agents/zeo-stream.toml:57` all read
      `model = \"gpt-5.1-codex\"` -- identical string, all three. Also
      checked the scaffold template source in the zero-employee repo
      (`src/zero_employee/scaffold_templates/codex-agents/*.toml`) -- same
      `gpt-5.1-codex` pin in all three template files, confirming this is
      one stale value at the template source, propagated to every shipped
      copy, not a one-off typo in zeo-stream's file alone."
    gate: "recon -- grep across all three live .codex/agents/*.toml files
      and their scaffold_templates source in the zero-employee repo"
  - claim: whether-the-personas-first-act-actually-executes-under-a-live-session-is-STILL-UNANSWERED
    state: FINDING
    commit: self
    check: "The subagent thread never produced a `last_agent_message`
      (null in both task_complete events) and never ran `zeo --triage .`
      or any tool call -- the 400 error fired before any model turn
      began. RULING-353 s5's named remaining act was two-part: (a) does
      the persona file's real content load under a genuine interactive
      session, and (b) does its first act then actually execute. This SOW
      answers (a) with real, machine-sourced, two-way-confirmed evidence
      (the TOML's own model string plus the rollout JSONL's
      thread_settings_applied event both show gpt-5.1-codex was read and
      applied). This SOW does NOT answer (b) -- the persona's first act,
      `zeo --triage .`, never ran, because the model-selection failure
      blocked every turn before content generation began. Conflating (a)
      with (b) would overclaim; both are stated separately and precisely
      here rather than folded into one 'trigger class verified' claim."
    gate: "recon -- direct read of both task_complete events' null
      last_agent_message field and absence of any tool_call/command_
      execution event in the subagent thread's rollout JSONL"
next_three_acts:
  - "the likely-simple, nameable next act: re-point the `model` field in
     all three .codex/agents/*.toml files (and their scaffold_templates
     source in zero-employee) away from the hardcoded, now-rejected
     `gpt-5.1-codex` string -- either to a model string confirmed valid for
     ChatGPT-auth accounts on the current Codex version, or (more robustly,
     since account-level model availability is observed here to change
     over time / by tier and this org has no single source of truth for
     which model strings are currently valid) by omitting the `model` key
     entirely so the persona inherits the parent session's active model
     default, the same way this session's own parent thread used
     gpt-5.6-terra without any explicit pin. This SOW did not find a
     documented `codex` command that enumerates valid/supported model
     strings (checked `codex --help`, `codex exec --help`, `codex features
     list` -- none list a model registry; -m/--model takes free text with
     no enum validation surfaced client-side, so the org has no local way
     to pre-validate a pinned model string against current account
     entitlements). Naming the fix direction with this uncertainty stated,
     not silently picking one -- the unpin-and-inherit-default approach
     reads as materially more robust given today's real evidence of the
     pinned-string approach breaking, but a stream doing this work should
     re-check current account model availability before assuming
     gpt-5.6-terra (or any other specific string) is the right thing to
     hardcode as a replacement."
  - "re-run the identical delegation test after whichever model fix lands,
     to finally close the one item RULING-353 s5 and this SOW both still
     leave open: does the persona's first act (`zeo --triage .`) actually
     execute correctly once the subagent thread can start a model turn at
     all, under a genuine interactive TUI session (not codex exec). This
     SOW's evidence is real and is progress -- it proves the file's content
     genuinely loads under the true interactive trigger class -- but it is
     not that final proof, and should not be cited as though it were."
  - "no ruling fork found here -- this reads as a bug report (a stale
     hardcoded config value hitting a real account-side rejection), not a
     design question needing Master's judgment between competing
     approaches, so filed as status: FINDING per RULING-353 s5's own
     framing of both remaining items as 'environment/verification work, not
     decisions needing a further ruling.' If a future stream disagrees
     after investigating the model-string question further, escalate with
     status: RULING-REQUESTED at that point, not here."
---

# codex-multi-tool-adoption — SOW-9 — the real interactive-TUI probe: persona content loads, blocked by an unsupported model pin

## What was asked

RULING-353 §5 named exactly one item as the last genuinely untested piece of
the entire `codex-multi-tool-adoption` chain: "a human runs `codex`
interactively at a real terminal and invokes zeo-stream by name to test the
persona's true, documented trigger class, which this session's
non-interactive environment structurally could not do." Every prior test in
this chain, including SOW-5's and SOW-8's `codex exec` probes, ran in a
non-interactive environment where `stdin is not a terminal` — an honest,
structural inability to test the real trigger class, not a skipped test.

Today the operator ran this exact test for the first time in this org's
history: a real human, at a real terminal, in a genuine interactive `codex`
TUI session (standalone install 0.149.0, real ChatGPT auth, confirmed
healthy via `codex doctor` immediately before the run), typing a direct
delegation instruction naming `zeo-stream`. This SOW's job is to record what
happened precisely — not to inflate a partial result into full closure, and
not to understate real, novel, machine-sourced evidence just because the
test didn't finish end to end.

## The real transcript, verbatim

From the operator's real terminal, `cd /Users/rodbot/code/zeroemployeeorg/org && codex`:

```
Tip: Try the Desktop app. Run 'codex app' or visit https://chatgpt.com/codex?app-landing-page=true

• Model changed to gpt-5.6-terra medium


› Delegate to the subagent named zeo-stream and have it run its first act.


• I'll delegate the requested first act to the zeo-stream subagent, with its scope limited to onboarding/orientation.

• Started `/root/zeo_stream`

• Interacted with `/root/zeo_stream`

• I delegated to zeo-stream, but its runtime is unavailable in this account: the assigned gpt-5.1-codex model is unsupported. I retried once; it failed identically, so its first act could not run.
```

## What this SOW independently verified, beyond trusting the transcript's own prose

The dispatch named two things already checked by Master before dispatch (the
TOML's model string, and the odd `/root` path) and asked this stream to
re-verify both independently rather than trust that report, plus dig for the
root cause of "unsupported." All of it re-checked against real, primary
evidence — the live file and the live session's own rollout JSONL, not just
the transcript text:

**1. The persona file's real content genuinely loaded — confirmed two
independent ways.** Read the real file directly:
`/Users/rodbot/code/zeroemployeeorg/org/.codex/agents/zeo-stream.toml` line
57 reads `model = "gpt-5.1-codex"` — an exact match to the string the
error cited. A fabricated response (the exact SOW-5 failure class, where the
parent model invented a plausible but nonexistent `zeo prime` command
instead of reading the file) has no mechanism to produce this specific,
correct, real string by chance. Went further than re-reading the TOML: found
and read the actual session rollout JSONL for this exact run,
`~/.codex/sessions/2026/08/21/rollout-2026-08-21T21-51-15-01a02617-972b-78a1-b097-2357df4e93ac.jsonl`.
Its `thread_settings_applied` event shows the real Codex runtime itself —
not just the parent model's self-report — applied
`"model":"gpt-5.1-codex"` as this subagent thread's configured model. This
is machine-sourced confirmation that the file was genuinely read, not a
second-hand account of it.

**2. The exact root cause — a real, verbatim API error, not a guess.** The
same rollout JSONL's `task_complete` event carries the genuine failure,
verbatim:

```
{"type":"error","status":400,"error":{"type":"invalid_request_error","message":"The 'gpt-5.1-codex' model is not supported when using Codex with a ChatGPT account."}}
```

This is a real 400 `invalid_request_error` from the API, stating plainly
that `gpt-5.1-codex` is categorically not offered to ChatGPT-auth accounts —
not a rate limit, not a transient outage. The parent session's own active
model (per the TUI banner, `~/.codex/config.toml`'s `model =
"gpt-5.6-terra"`, and `codex doctor`'s Configuration section) is a
different, newer model string than the persona's pinned one. This is
consistent with an account/session tier where `gpt-5.1-codex` has been
retired for ChatGPT-auth use, though this SOW did not find a documented,
authoritative model-registry source (`codex --help`, `codex exec --help`,
and `codex features list` were all checked; none enumerate valid model
strings, and `-m/--model` takes free text with no client-side validation) —
named as a real limit on how far this can be confirmed, not papered over.

**3. The `/root/zeo_stream` path — an addressing convention, not a
container.** The rollout JSONL's `session_meta` and `agent_message` events
show `agent_path: "/root/zeo_stream"`, `author: "/root"`, `recipient:
"/root/zeo_stream"` — this is Codex's own internal multi-agent
message-addressing namespace (the parent orchestrator is conventionally
named `/root`; a subagent is addressed as a child path beneath it), not a
filesystem or container path. Direct counter-evidence against a
container-sandboxing reading: the same event's `permission_profile.
file_system` and the turn's `file_system_sandbox_policy` both grant real,
specific, restricted access scoped to the actual on-disk repo path
`/Users/rodbot/code/zeroemployeeorg/org` — not a `/root` home directory. Also
checked `codex doctor`'s Background Server section: `app-server  not
running (ephemeral mode)` — no daemon was mediating this session, so the
subagent ran in-process/ephemeral, ruling out daemon-mediated remote
execution as the explanation too.

**4. This is a systemic template bug, not isolated to zeo-stream.** All
three shipped persona files (`zeo-master.toml:60`, `zeo-sparring.toml:66`,
`zeo-stream.toml:57`) pin the identical `gpt-5.1-codex` string, and the
scaffold template source in the `zero-employee` repo
(`src/zero_employee/scaffold_templates/codex-agents/*.toml`) carries the
same value in all three files — one stale pin at the template source,
propagated everywhere, not a one-off.

## What is now confirmed vs. still genuinely open

**Confirmed, for the first time in this chain, with real evidence from an
actual interactive TUI session:** the `.codex/agents/zeo-stream.toml`
persona's real file content genuinely loads under Codex's documented
interactive-TUI subagent-delegation trigger class. This is real, novel,
machine-sourced (not transcript-text-only) evidence, and it is meaningfully
different from — better than — SOW-5's old finding, where the file did not
appear to load at all under `codex exec` on a brew install.

**Still genuinely open, not closed by this SOW:** whether the persona's
first act (`zeo --triage .`) actually executes correctly once a subagent
thread can start a model turn at all, under a live interactive session. The
subagent thread in this run never got past model selection — both
`task_complete` events show `last_agent_message: null` and no tool call of
any kind fired. RULING-353 §5's named remaining act is not fully answered by
this SOW; a real blocker, new and different from anything found before in
this chain (an account-side model-availability rejection, not a
persona-loading failure), stopped it one step short. This SOW does not claim
otherwise.

## Likely fix, named with its own honest limit

The nameable, likely-simple next act: stop hardcoding `gpt-5.1-codex` in the
three `.codex/agents/*.toml` files and their scaffold template source.
Either repoint to a model string independently confirmed valid for
ChatGPT-auth accounts on the current Codex version, or — more robustly,
since this SOW observed account-level model availability apparently
changing over time/tier and found no local, authoritative way to
pre-validate a pinned string (`codex --help`, `codex exec --help`, `codex
features list` all checked, none enumerate supported models) — omit the
`model` key entirely so the persona inherits the parent session's active
default, the same way this session's own parent thread ran on
`gpt-5.6-terra` with no explicit pin needed. This direction is named, not
guessed at blindly, but a stream doing the actual fix should re-check
current account model availability rather than assume any specific
replacement string is correct without re-verifying.

## Channel audit

Every claim re-verified against real primary sources this session: the live
`.codex/agents/zeo-stream.toml` file (direct Read), the live session's own
rollout JSONL for the exact subagent thread (`thread_settings_applied` and
`task_complete` events, both read directly, not summarized from the parent
model's own account), `~/.codex/config.toml`, `codex doctor`'s live output,
and `codex --help`/`codex exec --help`/`codex features list` for the model-
registry question (checked, found absent, named as a real limit rather than
guessed past). RULING-353 cited by name as the ruling this test answers.
Filed as `status: FINDING`, not `RULING-REQUESTED` — this reads as a bug
report (a stale hardcoded config value hitting a real account-side
rejection) with a nameable likely direction, not a design fork needing
Master's judgment between competing approaches; escalation stays available
if a future stream finds otherwise while doing the actual fix.
