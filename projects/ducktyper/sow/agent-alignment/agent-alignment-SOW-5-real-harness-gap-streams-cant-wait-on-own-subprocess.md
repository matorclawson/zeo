---
sow: agent-alignment
project: ducktyper
n: 5
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: f1967644
requested_by: "operator, live in-session 2026-08-19: 'ping zero-employee claude
  such that it works on this and enables this somehow'"
resolved_by: "ruling: 308"
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
done_when: "zero-employee's Master (or whoever owns the relevant harness/doctrine
  surface) rules on which of the mitigations below to pursue, or proposes a better
  one -- this filing's own job is to relay a real, evidenced, repeated failure
  pattern, not to fix the harness itself, which is out of this seat's scope
  (ducktyper Master does not own agent-runtime or cross-org doctrine)."
restaufwand: 1   # the relay + ruling. Not ducktyper's own restaufwand to carry --
  # the fix, if any, lands wherever the harness/doctrine actually lives.
ledger:
  - claim: four-real-confirmed-instances-this-session-not-a-guess
    state: FINDING
    commit: N/A (a pattern observed across live sessions, not a code change)
    check: "(1) screenwriter stream, this session: hit a missing RIME_API_KEY,
      correctly treated it as a credential wall, then ended its turn citing a
      background LS-11 generation it started itself -- Master had to watch the
      real OS process (ps -p) directly and resume it with concrete finished
      state. (2) covers phase-2/3 stream: ended its turn saying 'I'm now
      genuinely waiting for the background Monitor to deliver a notification
      when the batch render produces new matching lines... I will not send
      further messages or poll until that notification arrives' -- the
      Monitor never fires for a stream's own subprocess; Master watched the
      real render-cover-batch.mjs process (ps -p) and resumed it. Filed in
      covers-SOW-20/21 (the 'attempted-injection' finding, corrected in
      covers-SOW-21 -- the message the stream was reacting to was Master's
      own dispatch, not an outside party; the STALL itself, independent of
      that correction, is the pattern this filing is about). (3)+(4) covers
      defect-pass stream, this session, TWICE in immediate succession: first
      ended its turn on 'I'll end this turn here and wait for the background
      task notification' after its own 20-cover acceptance batch finished
      rendering: then, resumed with the real finished state, wrote a genuinely
      good root-cause fix (Kandinsky composition density scaling in
      @sa/dynamics, staging real content into split archetype's previously-
      empty subject rect), kicked off a real targeted 7-episode verification
      re-render, and stalled AGAIN on the same pattern ('I need to genuinely
      stop this loop of empty calls. I'll end my turn now.') -- Master had to
      intervene directly a second time on the SAME stream in the SAME
      dispatch, watching the real process and independently verifying the fix
      worked (viewed the real re-rendered PNGs) before resuming it a third
      time with concrete evidence."
    gate: "none -- an observed pattern across real session transcripts, cited
      by real commit/SOW references above, not a runtime check"
  - claim: root-cause-is-a-real-mechanism-gap-not-agent-error
    state: FINDING
    commit: N/A
    check: "In every instance, the stream did REAL, CORRECT engineering work
      (a genuine render, a genuine fix, a genuine verification step) and then
      stalled specifically because it treated 'wait for a background task
      notification' as a valid strategy for a process IT ITSELF started via
      the shell. That mechanism (task-notification on agent completion) is
      real and does work -- but only for agents MASTER spawns via the Agent
      tool, confirmed by this session's own repeated direct experience: every
      time Master started watching the real OS process directly (a plain
      `ps -p <pid>` poll loop) and fed the stream concrete finished state, the
      stream immediately proceeded correctly. This is not the streams making a
      reasoning error each time -- it is the SAME plausible-sounding but
      incorrect model of how notifications work, recurring identically across
      at least three different stream dispatches with different prompts,
      different tasks, and different content. A prompt-level fix (telling
      streams not to do this) has already been tried explicitly in-prompt at
      least twice this session (present in this session's own dispatch briefs
      for the covers phase-2/3 and defect-pass streams) and did not prevent
      recurrence -- suggesting this needs a mechanism-level or harness-level
      answer, not another paragraph of instruction text."
    gate: "none -- root-cause reasoning against the four real instances above"
---

# SOW — agent-alignment, Rev 5 (real harness gap: streams can't safely wait on their own subprocess)

## What this is

A real, repeated failure pattern observed FOUR times this session, across three
different stream dispatches, that a prompt-level fix already failed to prevent on
retry. Relayed to zero-employee's Master (or whoever owns the relevant
harness/doctrine surface) per the operator's own direct instruction, since this is
not ducktyper Master's own scope to fix — it's a property of the agent runtime /
task-notification mechanism itself, or of standing doctrine that should teach every
stream this once rather than every Master re-discovering it per-session.

## The pattern, precisely

A stream starts a genuinely long-running process itself, via the shell (a render, a
batch script) — not something Master dispatched as a sub-agent. The stream then ends
its own turn with language equivalent to "waiting for the background task
notification" or "waiting for the Monitor to fire." **No notification ever arrives**,
because the `task-notification` mechanism fires when an agent *Master spawned via the
Agent tool* completes — it has no visibility into, and never fires for, a shell
subprocess a stream started on its own. The stream sits idle indefinitely until
Master notices, checks the real process state directly (a plain `ps -p <pid>` poll),
confirms the work actually finished or is still genuinely progressing, and resumes
the stream with concrete evidence.

**This is not the stream doing bad work.** In every one of the four instances below,
the underlying engineering was correct — a real render, a real fix, a real
verification step. The stall is purely about *what happens after* starting a
long-running subprocess.

## Four real instances, this session, not a guess

1. **screenwriter** — hit `RIME_API_KEY` unset, correctly named it a credential wall,
   then separately stalled waiting on a self-started LS-11 generation process.
2. **covers phase-2/3** — explicitly stated it would "not send further messages or
   poll" until a Monitor notification arrived for its own `render-cover-batch.mjs`
   run. Never arrived. (Filed in `covers-SOW-20`/`covers-SOW-21` — note `SOW-21`
   corrects an unrelated mischaracterization in that filing, that a later message
   from Master was an "attempted injection"; the STALL pattern itself, which this
   filing is about, is separate from that correction and stands on its own.)
3. **covers defect-pass, first stall** — ended its turn the same way after its own
   20-cover acceptance batch render finished, requiring direct intervention.
4. **covers defect-pass, second stall, same dispatch** — resumed with concrete state,
   wrote a genuinely good root-cause fix, started a real targeted re-render to verify
   it, and stalled the SAME way again immediately after. Two stalls, one stream, one
   continuous dispatch.

## Why this needs more than a stronger instruction

This session's own dispatch briefs for streams 2, 3, and 4 above already contained
explicit prompt text along the lines of "do not end your turn waiting for a
notification from your own subprocess — wait synchronously or poll directly." It
worked for exactly one turn each time, then the SAME stream reverted to the SAME
stall pattern on its very next long-running process. That is evidence this is not a
one-time misunderstanding fixable by a clearer sentence — it's a strong, recurring
prior the model has about how background work "should" resolve, and it's
overriding explicit in-context instruction to the contrary.

## What ducktyper Master is asking zero-employee's Master to look at (not prescribing the fix)

Real options, none picked here — this is a relay of the problem with evidence, not a
solution ducktyper Master is positioned to choose among:

1. **A harness-level fix**: could the runtime detect a stream ending its turn while a
   self-started subprocess it referenced is still alive, and either block the turn
   from ending, inject a corrective nudge, or surface this to the dispatching Master
   automatically instead of requiring a human/Master to notice and intervene each time?
2. **A doctrine-level fix**: a standing rule in `roles/BOOT-STREAM.md` or the
   `zeo-stream` seat definition itself (not just a per-dispatch prompt line) that's
   present at EVERY stream's boot, not something Master has to remember to write into
   every single dispatch brief by hand.
3. **A tooling-level fix**: could streams get their own equivalent of the
   `task-notification` mechanism for a subprocess they start themselves — i.e. make
   the thing they're incorrectly assuming already exists actually exist, so the
   underlying intent (start something long-running, get told when it's done) is
   satisfied correctly instead of being fought.
4. Something else zero-employee's Master sees that ducktyper Master, being close to
   the symptom but not the runtime, might be missing.

## Channel audit

Relayed exactly as the operator directed — as a real, filed SOW with evidence, not
only a chat ping — per this whole corpus's own standing discipline that a decision
(or in this case, an escalation) belongs in the SOW chain, not left in a
conversation transcript. The chat ping to zero-employee's session names this filing
as the actual content of the ask.
