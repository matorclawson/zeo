---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 11
schema_rev: 17
supersedes: 10
created: 2026-08-21
updated: 2026-08-21
requested_by: "Master, direct dispatch as stream
  codex-multi-tool-adoption-interactive-tui-adoption-confirmed: SOW-10's own
  next_three_acts named the one item it could not close -- a human operator
  re-running the EXACT interactive-TUI delegation that failed in SOW-9,
  post-model-pin-fix, to confirm the fix holds under the true trigger class.
  The operator ran that exact re-test today, at a real interactive `codex`
  TUI, and pasted the real two-part transcript (parent orchestrator view,
  then a mid-session switch to the delegated subagent's own screen) for this
  stream to record and independently verify."
status: FINDING
lifecycle: RECON-RECORD
issue_first: true
done_when: "the operator's real two-part interactive-TUI transcript is
  recorded verbatim, all three of Master's pre-dispatch claims (HEAD match,
  zeo --triage . numbers, the two doctrine files' real Rev-marker content)
  are independently re-verified against live bytes rather than copied from
  Master's report, RULING-353 s5's interactive-TUI item is closed with the
  evidence stated precisely (what is proven vs. the honest limit of one
  clean run), and RULING-353 s5's OTHER named item (code_mode_host /
  approach B) is checked against SOW-8 and its already-closed status stated
  accurately rather than re-litigated or ignored"
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: the-operators-real-two-part-transcript-is-recorded-verbatim
    state: DONE
    commit: self
    check: "Both parts reproduced verbatim below exactly as pasted by the
      operator: Part 1, the parent Codex orchestrator's view immediately
      after dispatching zeo-stream; Part 2, the operator's mid-session
      switch to viewing the delegated subagent's own screen directly,
      showing the subagent's completed boot report."
    gate: "recon -- transcript reproduced verbatim in this SOW body, in two
      parts as the operator supplied them"
  - claim: claim-1-HEAD-match-independently-reverified-not-copied
    state: DONE
    commit: self
    check: "Ran `git rev-parse HEAD` in
      /Users/rodbot/code/zeroemployeeorg/org myself: returned
      b61f871840aeff17f75a835fb78638be55f5eb55 -- an exact match, byte for
      byte, to both Master's independently-checked value and the
      subagent's claimed HEAD in Part 2 of the transcript. Also ran `git
      log --oneline --all | grep '^b61f871'` and `git cat-file -t
      b61f871840aeff17f75a835fb78638be55f5eb55` myself as the dispatch's
      own fallback path (in case history had advanced past this SOW's own
      writing) -- both confirm the commit is real and of type `commit`,
      genuinely present in this repo's history, not a fabricated hash."
    gate: "recon -- direct `git rev-parse HEAD`, `git log --all | grep`,
      and `git cat-file -t` run by this stream against the live repo, not
      copied from the dispatch's reported numbers"
  - claim: claim-2-triage-numbers-independently-reverified-not-copied
    state: DONE
    commit: self
    check: "Ran `zeo --triage .` myself from
      /Users/rodbot/code/zeroemployeeorg/org. Real output's first line:
      `BOARD TRIAGE - 181 streams across 9 projects`. `NEEDS MASTER`
      section header: `a ruling is owed (1 streams, 2 open questions)`.
      Both numbers are an exact match to the subagent's Part 2 claim ('181
      streams; 1 stream needs Master') and to Master's independently
      pre-checked numbers. `PAUSED` section confirmed 14 entries by direct
      count, matching the subagent's '14 paused' claim."
    gate: "recon -- direct `zeo --triage .` invocation by this stream
      against the live corpus, output read directly, not trusted from
      either the dispatch's or the subagent's own report"
  - claim: claim-3-doctrine-rev-marker-mismatch-independently-reverified-not-copied
    state: DONE
    commit: self
    check: "Read roles/BOOT-SUBAGENT.md line 3 directly: literally reads
      'Teaches GEMINI.md / CLAUDE.md Rev 17 (re-synced 2026-08-02: ...)'.
      Read claude-md/CLAUDE.md line 12 directly: literally reads 'Rev 18
      appends there and bumps the line above.' Cross-checked with `grep -n
      \"Rev 18\" claude-md/CLAUDE.md`, confirming line 12 is the canonical
      Rev-bump marker (also present at lines 124 and 145 as substantive
      Rev-18 doctrine additions, not just the marker line). This is an
      exact, correct match to the subagent's specific technical claim in
      Part 2 ('its Rev-17 sync marker is stale relative to the supplied
      Rev-18 doctrine') -- confirmed by this stream reading both real files
      itself, not by re-trusting Master's report of having done so."
    gate: "recon -- direct Read of roles/BOOT-SUBAGENT.md line 3 and
      claude-md/CLAUDE.md lines 10-14, plus a grep cross-check, all run by
      this stream against the live corpus"
  - claim: this-is-a-genuinely-different-real-subagent-instance-from-sow-9
    state: DONE
    commit: self
    check: "SOW-9's transcript shows the parent model banner as 'gpt-5.6-
      terra medium' immediately failing with a 400 'gpt-5.1-codex ...
      unsupported' error before any subagent turn began, and HEAD at that
      earlier session was not b61f871 (SOW-9/SOW-10 committed fixes
      afterward, advancing HEAD; SOW-10 landed commit b86096b in this repo,
      and subsequent concurrent-stream commits landed after that, arriving
      at today's b61f871). This session's Part 1 shows the SAME model tier
      (gpt-5.6-terra medium) but a clean dispatch with no error, and Part 2
      shows the subagent actually completing its boot sequence -- a
      materially different outcome, at a materially different, later HEAD,
      confirming this is a new, real, post-fix session and not a
      re-paste of SOW-9's failed run."
    gate: "recon -- direct comparison of this transcript's HEAD and outcome
      against SOW-9's own recorded transcript and HEAD-adjacent commit
      history"
  - claim: interactive-tui-trigger-class-CONFIRMED-closing-ruling-353-s5s-last-named-item
    state: DONE
    commit: self
    check: "RULING-353 s5's reception list named exactly two remaining
      items. Item 2, verbatim: 'a human runs `codex` interactively at a
      real terminal and invokes zeo-stream by name to test the persona's
      true, documented trigger class, which this session's non-interactive
      environment structurally could not do.' This transcript is exactly
      that: a real human, at a real interactive Codex TUI (not `codex
      exec`), typed a direct delegation instruction naming zeo-stream by
      name. Part 2 shows the subagent's FIRST ACT per its own persona file
      (`zeo --triage .`, .codex/agents/zeo-stream.toml line 30, confirmed
      verbatim in SOW-10) actually executed against the real corpus and
      returned real numbers, independently re-verified above as exactly
      matching. The subagent also demonstrated real judgment under two
      genuinely ambiguous conditions rather than following a scripted-
      looking success path: no stream ID was given, and it declined to
      invent one rather than guessing; the only worktree had substantial
      pre-existing untracked work (confirmed by this stream's own `git
      status --short`, 45 untracked entries), and it declined to mutate,
      citing boot discipline, rather than proceeding anyway. This closes
      the interactive-TUI trigger-class item, for the first time in this
      chain's history."
    gate: "recon -- direct textual comparison of the transcript against
      RULING-353 s5's own verbatim reception text, cross-checked against
      this stream's own git status --short output for the untracked-work
      claim"
  - claim: honest-limit-of-this-evidence-named-not-overclaimed
    state: DONE
    commit: self
    check: "This is one clean run. It proves the trigger class CAN and DOES
      work end to end on this machine, today, post-fix -- it does not
      prove the class never fails, nor does it test every possible
      delegation phrasing, stream-ID-present path, or clean-worktree path.
      Named explicitly in this SOW's body as a real, honest hedge, not
      false modesty and not overclaiming."
    gate: "recon -- stated directly in the SOW body's closing section"
  - claim: rulings-353-s5-other-named-item-code-mode-host-checked-against-sow-8-not-conflated
    state: DONE
    commit: self
    check: "Read SOW-8 in full (status: SHIPPED). Its ledger claim
      `shell-exec-via-codex-exec-CONFIRMED-WORKING-end-to-end-the-exact-
      gap-sow5-and-sow7-both-hit` shows a real command_execution of `zeo
      --triage .` through `codex exec` on the freshly standalone-installed
      codex-code-mode-host binary, exit_code 0, cross-checked against an
      independently-run `zeo --triage .` in that same session. SOW-8's own
      body states plainly: 'RULING-353 s5's two named remaining items --
      both are now done' as of that SOW, listing item 1 (code_mode_host /
      approach B shell-exec) as closed there. This SOW does NOT re-test or
      re-claim that item -- it is a separate item from the interactive-TUI
      item this SOW closes, already closed three SOWs earlier in this same
      chain, and is named here only so a reader of this closing SOW gets
      RULING-353 s5's full, accurate, current reception picture rather
      than an impression that only one of two items was ever open."
    gate: "recon -- direct Read of SOW-8 in full, its own status field and
      ledger claim quoted rather than assumed from its title alone"
next_three_acts:
  - "none owed by this SOW as new work -- both items RULING-353 s5 named as
     remaining are now closed (item 1, code_mode_host/approach B, closed at
     SOW-8; item 2, the interactive-TUI trigger class, closed here). This
     reads as the closing filing for RULING-353 s5's reception list, not an
     open thread needing a next act."
  - "if a future stream or the operator wants deeper confidence than one
     clean run provides (e.g. exhaustive interactive-TUI phrasing coverage,
     a clean-worktree path where the subagent actually proceeds past boot,
     or a stream-ID-present path), that is new, optional hardening work,
     not a gap this SOW leaves open against any existing ruling or charter"
  - "no ruling fork found -- this is a recon/verification closeout
     following a clean, evidence-grounded confirmation, not a design
     question needing Master's judgment between competing approaches;
     filed as status: FINDING, matching SOW-8/9/10's own genre choice for
     the same reason"
---

# codex-multi-tool-adoption — SOW-11 — the interactive-TUI trigger class is CONFIRMED, closing RULING-353 §5's last named item

## What was asked

SOW-9 recorded this chain's first-ever real interactive-TUI delegation
attempt, and found it blocked one step short of RULING-353 §5's actual test:
a hardcoded, stale `model = "gpt-5.1-codex"` pin in every shipped
`.codex/agents/*.toml` persona caused a real API 400 `invalid_request_error`
before the subagent could take a single turn — though SOW-9 also
independently confirmed, two ways, that the persona file's real content did
genuinely load under the true interactive trigger class before that error
fired. SOW-10 fixed the root cause: removed the hardcoded model keys from
all three personas across all four repos (canonical template source plus
three installed corpus roots), so each persona instead inherits the parent
session's own configured model, and re-verified the fix via the established
`codex exec` proxy (real output, no model error, a real verbatim-quote
match against the file). SOW-10 could not close the loop itself — only a
fresh, real interactive-TUI re-run, the true trigger class, could do that.

Today the operator ran that exact re-test: a real human, at a real
interactive `codex` TUI session, post-fix, repeating the same delegation
instruction from SOW-9. This SOW's job is to record that transcript
precisely, independently re-verify every checkable claim in it against live
bytes (not just trust Master's own pre-dispatch report of having done so),
and state exactly what is now closed.

## The real transcript, verbatim, in two parts

The operator switched view mid-session from the parent orchestrator to the
delegated subagent's own screen. Both parts reproduced exactly as supplied.

**Part 1 — parent Codex session, immediately after dispatch:**

```
• I'll dispatch the zeo-stream subagent to perform its required orientation and boot sequence as its first act.

• Started `/root/zeo_stream`

• Delegated to zeo-stream; it is running its initial orientation and boot checks.


› Ask Codex to do anything

  gpt-5.6-terra medium · ~/code/zeroemployeeorg/org · Main [default]
```

**Part 2 — operator switched to the subagent's own screen directly:**

```
• Boot completed and first act ran.

  - Location: /Users/rodbot/code/zeroemployeeorg/org, branch main, HEAD b61f871.
  - roles/BOOT-SUBAGENT.md read; its Rev-17 sync marker is stale relative to the supplied Rev-18 doctrine.
  - zeo --triage . completed: 181 streams; 1 stream needs Master, 14 paused, 2 blocked.
  - No stream ID/SOW/DoD was provided, so I cannot run zeo --inbox <stream> without inventing one.
  - The only worktree is main, and it has substantial pre-existing untracked work. Per boot discipline, I made no mutations and stopped rather than operate in this dirty shared tree.


› Viewing sub-agent — direct input is disabled

  gpt-5.6-terra medium · ~/code/zeroemployeeorg/org · `/root/zeo_stream`
```

## Independent re-verification, run by this stream, not copied from the dispatch

The dispatch supplied three specific, checkable claims Master had already
verified before dispatch. Each was re-run here, independently, against live
bytes, rather than trusted secondhand:

**1. HEAD match.** `git rev-parse HEAD` in
`/Users/rodbot/code/zeroemployeeorg/org`, run by this stream directly,
returned `b61f871840aeff17f75a835fb78638be55f5eb55` — an exact match to the
subagent's claimed `HEAD b61f871`. Also ran the dispatch's own fallback
checks (`git log --oneline --all | grep '^b61f871'`, `git cat-file -t
b61f871840aeff17f75a835fb78638be55f5eb55`) as a second, independent method:
both confirm the commit is real, of type `commit`, genuinely present in this
repo's history — not a plausible-looking fabrication.

**2. `zeo --triage .` numbers.** Run fresh by this stream from the corpus
root: real output's first line is `BOARD TRIAGE - 181 streams across 9
projects`; the `NEEDS MASTER` section header reads `a ruling is owed (1
streams, 2 open questions)`; the `PAUSED` section has exactly 14 entries by
direct count. All three numbers — 181 streams, 1 needs Master, 14 paused —
are an exact match to the subagent's Part 2 claim.

**3. The doctrine Rev-marker mismatch.** Read `roles/BOOT-SUBAGENT.md` line
3 directly: it literally reads `Teaches GEMINI.md / CLAUDE.md Rev 17
(re-synced 2026-08-02: ...)`. Read `claude-md/CLAUDE.md` line 12 directly:
it literally reads `Rev 18 appends there and bumps the line above.` A grep
cross-check (`grep -n "Rev 18" claude-md/CLAUDE.md`) confirms line 12 is the
canonical Rev-bump marker, with substantive Rev-18 content also present at
lines 124 and 145. This exactly, correctly matches the subagent's specific
technical claim — "its Rev-17 sync marker is stale relative to the supplied
Rev-18 doctrine" — which required actually reading and cross-referencing two
specific real files to state correctly. This is strong evidence against
fabrication: a generic-sounding claim would not require this level of
correct, specific cross-file detail to land exactly right.

**This is a genuinely different, real session from SOW-9's failed attempt.**
SOW-9's transcript shows the same model tier (`gpt-5.6-terra medium`) but an
immediate 400 error before any subagent turn began, at an earlier HEAD
(before SOW-9/SOW-10's own fix commits landed). This session's Part 1 shows
a clean dispatch with no error, and Part 2 shows the subagent actually
completing its boot sequence — a materially different outcome, at a later
HEAD reflecting the intervening fix and further concurrent-stream commits —
confirming this is a new, real, post-fix run, not a re-paste of the earlier
failure.

## What this closes

**The interactive-TUI trigger class — RULING-351 approach C's actual
documented trigger, and RULING-353 §5's last-named open item — is now
CONFIRMED, for the first time, end to end.** A real human, at a real
interactive Codex TUI, explicitly invoked `zeo-stream` by name. The
persona's real content genuinely loaded (consistent with, and now going
further than, SOW-9's own two-way-confirmed loading evidence). Its FIRST
ACT per its own file (`zeo --triage .`, `.codex/agents/zeo-stream.toml`
line 30) actually executed against the real corpus and returned real,
independently-verified, exactly-matching numbers — not a plausible
paraphrase, an exact match on every checkable figure. The subagent further
demonstrated correct judgment under two genuinely ambiguous conditions,
rather than a scripted-looking success path: given no stream ID, it
declined to invent one rather than guess; finding the shared worktree dirty
with substantial pre-existing untracked work (confirmed independently here:
45 untracked entries via `git status --short` at the time this SOW was
written), it declined to mutate, citing boot discipline, rather than
proceeding regardless.

This closes the arc that started with **SOW-9's failure** (persona content
proven to load, but blocked one step short by a stale hardcoded model pin)
and **SOW-10's fix** (the pin removed across all four repos, re-verified via
the `codex exec` proxy) — today's real interactive re-run is the fix holding
under the true trigger class the proxy could never fully stand in for.

**Honest limit of this evidence, stated plainly rather than overclaimed:**
this is one clean run. It proves the trigger class can and does work end to
end, on this machine, today, post-fix — it does not prove the class can
never fail, and it does not exercise every path (a stream-ID-present
dispatch, a clean-worktree path where the subagent proceeds past boot, or
varied delegation phrasing were not tested here). That is a real, honest
hedge on scope, not false modesty about what this run itself shows.

## RULING-353 §5's full reception status, both named items

RULING-353 §5 named exactly two remaining items, verbatim in its
`conformance` field:

1. **"get `codex-code-mode-host` running as a local service to unblock
   approach B's full shell-exec proof"** — **already closed, at SOW-8**, not
   by this SOW. SOW-8 (`status: SHIPPED`) ran the identical shell-exec test
   SOW-5/SOW-7 both failed on, post-standalone-reinstall, and got a real
   `command_execution` result: `zeo --triage .` executed through `codex
   exec`, `exit_code: 0`, output cross-checked against an independently-run
   `zeo --triage .` in that same session. SOW-8's own body states this
   plainly: "RULING-353 §5's two named remaining items — both are now done"
   as of that filing (its second closure, approach C's `codex exec`
   persona-load gap, was a different, earlier gap than this SOW's — the
   `codex exec` proxy loading correctly, not the true interactive-TUI trigger
   class). This SOW does not re-test or re-claim item 1; it is named here
   only so this closing filing gives a reader RULING-353 §5's complete,
   accurate current picture, not a partial one.
2. **"a human runs `codex` interactively at a real terminal and invokes
   zeo-stream by name to test the persona's true, documented trigger
   class"** — **closed by this SOW**, per the transcript and independent
   re-verification above.

**Both of RULING-353 §5's named items are now closed.** Nothing remains
owed against that ruling's reception list.

## Channel audit

Every claim in this SOW re-verified against live, primary sources by this
stream directly — not copied from Master's pre-dispatch report, though it
matched exactly on every point checked: `git rev-parse HEAD`, `git log
--all | grep`, and `git cat-file -t` for the HEAD claim; a fresh `zeo
--triage .` run for the board numbers; direct `Read` of `roles/BOOT-
SUBAGENT.md` and `claude-md/CLAUDE.md` plus a `grep` cross-check for the
doctrine Rev-marker claim; a direct `Read` of SOW-8 in full for the
code_mode_host item's status, quoted rather than assumed from its title.
RULING-351, RULING-353 (§5 specifically), SOW-9, and SOW-10 all cited by
name. Filed as `status: FINDING` — a verification closeout confirming a
prior finding's direction holds under the true trigger class, not a design
question needing Master's judgment between competing approaches.
