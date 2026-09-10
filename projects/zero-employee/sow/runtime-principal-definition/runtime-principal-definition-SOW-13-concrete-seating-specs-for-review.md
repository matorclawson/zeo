---
sow: runtime-principal-definition
n: 13
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
done_when: "Master reviews the prepare-console specs and the two open questions in this SOW and either approves them for prepare-console/launch execution or returns corrections -- tracked by the next SOW revision in this chain (a SHIPPED/HELD/CLOSEOUT resolution) or a superseding ruling, never by this stream launching unreviewed"
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-12-blocker-2-cleared-blocker-1-escalated-to-principal.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's location of the sanctioned managed-console-launch interface (msg_d062f575, msg_7ba6d81d) and the PATH/profile/GAP-3 corrections (msg_f8a5b0ce), with an explicit instruction to stop reconnoitring and produce concrete versioned specs for standby Principal and restored Sparring, for Master's review before any launch"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: de5f9830
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: zeo-principal-md-gap-3-closed-profile-allocation-confirmed
    state: SHIPPED
    commit: "org@de5f9830"
    check: "none -- a prose/documentation correctness claim; the real YAML parser confirms the frontmatter is still well-formed after the edit, and the profile's existence was confirmed by direct read of /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/principal.json's metadata (id, seat, account fields), not asserted"
    gate: "n/a -- documentation edit"
  - claim: managed-console-launch-interface-inspected-and-pinned-python-verified
    state: FINDING
    commit: none
    check: "PYTHONPATH=<candidate-worktree>/src /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay register --root /tmp/zeo-spec-dryrun --seat principal --instance dryrun-principal --runtime claude --thread-id t-dryrun --json -> write_authority: none, confirmed against a throwaway /tmp corpus (deleted after); relay.__file__ confirmed to resolve to the candidate worktree's relay.py, not any installed copy, via hasattr() checks for functions that only exist in the published candidate (_rebuild_decider_instance_from_record, _commit_decider_lifecycle_if_current)"
    gate: "n/a -- FINDING, not a code change; recon evidence for the specs below"
  - claim: target-collision-evidence-gathered-against-live-and-historical-ids
    state: FINDING
    commit: none
    check: "ls /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/ | grep zeoruntime -> zeoruntime-master(-g1..g5), zeoruntime-sparring(-g1..g5) exist (historical journal/spec files, not live panes per Master's pane census); no zeoruntime-principal* entries exist at all -- proposed ids zeoruntime-principal-g1 and zeoruntime-sparring-g6 collide with neither"
    gate: "n/a -- FINDING"
  - claim: prepare-console-and-launch-specs-drafted-for-review-not-executed
    state: RULING-REQUESTED
    commit: none
    check: "none -- explicitly not run; see body for the exact command lines and the two open review questions this stream will not decide unilaterally"
    gate: "n/a -- held for Master's review per instruction; neither prepare-console nor launch has been executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-13 — concrete seating specs, for review before any launch

## GAP 3 closed

`.claude/agents/zeo-principal.md` rev 4 continued (`org@de5f9830`): GAP 3's "no
console/grant-profile allocation found" is stale -- the profile exists
(`zeo-terminal-profiles-20260907/principal.json`, `seat: principal`, account
`profrod-principal`). Closed the same way as GAP 1: original text preserved and dated,
current state cited with its ground.

## What was inspected (bounded, per instruction to stop reconnoitring)

`cmd/zeo/terminal.go`, `terminal_prepare.go`, `terminal_console.go`, and the pointed-to
`terminal_tool.go:170`'s `consoleEnvironment`, all read at `35b7d99` (accepted-35).
`internal/seatprofile/profile.go`'s `Seat` field validates a generic name pattern
(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`), confirmed by direct read -- not an enum, matching
Master's framing. The two reference specs (`zeoruntime-master-g5.spec`,
`zeoruntime-sparring-g5.spec`) were read in full (hash/digest lines excluded from what's
quoted here) to get the real shape: `session` stays stable across generations while `id`
carries the generation suffix; `provider`/`tmux` are pinned executable references;
`workspace` is a dedicated git worktree of the canonical `org` repo.

**The PATH hazard, confirmed concretely, not assumed:** `consoleEnvironment` places
`<runtime-root>/python/bin` on `PATH` ahead of anything an operator's shell would
normally resolve, and that directory is NOT this candidate. Verified the fix: the
pinned-Python invocation below was run against a throwaway `/tmp` corpus (deleted after)
and its `relay` module confirmed to resolve to `zero-employee@50d28c5`'s own file, by
checking for functions (`_commit_decider_lifecycle_if_current`) that exist only in the
published candidate:

```
PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2/src \
  /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay <subcommand> ...
```

This exact invocation form is what the orientation packet must instruct the new seat to
use for every `zeo relay ...` call -- never bare `zeo`, which resolves through
`consoleEnvironment`'s `PATH` to the old install.

## Target-collision evidence

`ls terminal-activation/ | grep zeoruntime` shows `zeoruntime-master`/`-g1`..`-g5` and
`zeoruntime-sparring`/`-g1`..`-g5` (spec + journal files -- historical launch
generations, not live panes; Master's pane census already established there is no live
`zeoruntime-sparring` pane today). **No `zeoruntime-principal*` entry exists at all.**
Proposed new ids below collide with neither the live fleet nor these historical entries.

## Proposed specs (NOT executed -- for review)

**Principal** (id `zeoruntime-principal-g1`, first generation -- nothing to collide
with):
```
zeo terminal prepare-console \
  --profile /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/principal.json \
  --workspace /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-repo1 \
  --branch principal/zeoruntime-repo1 \
  --provider /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude \
  --tmux /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/bin/tmux-d2c8cff1aeba41d4 \
  --id zeoruntime-principal-g1 \
  --session zeoruntime-principal \
  --output /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-principal-g1.spec \
  -- --agent zeo-principal
```
Deliberately NO `--workflow-grants`: standby, `write_authority: none`, issuing nothing --
there is no propose/review/advance/integrate capability to grant.

**Sparring restore** (id `zeoruntime-sparring-g6`, continuing the existing g1-g5
sequence; session proposed as `zeoruntime-sparring`, matching master's own
stable-session-across-generations convention -- **flagged as an open question below,
not decided silently**):
```
zeo terminal prepare-console \
  --profile /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/sparring.json \
  --workspace /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-repo2 \
  --branch sparring/zeoruntime-repo2 \
  --provider /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude \
  --tmux /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/bin/tmux-d2c8cff1aeba41d4 \
  --id zeoruntime-sparring-g6 \
  --session zeoruntime-sparring \
  --workflow-grants review \
  --output /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-sparring-g6.spec \
  -- --agent zeo-sparring
```

**Then, after Master's review and only then**, for each: `zeo terminal launch
--runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 --spec <output
path above>`.

**Step 6, unchanged from prior rounds, run only after the real session exists and is
discoverable/ready:**
```
zeo relay register --seat principal --instance zeoruntime-principal-g1 --runtime claude --thread-id <REAL thread id, observed at launch, never invented> --root <CORPUS_ROOT>
zeo relay register --seat sparring --instance zeoruntime-sparring-g6 --runtime claude --thread-id <REAL thread id, observed at launch, never invented> --root <CORPUS_ROOT>
```
via the SAME pinned-Python invocation form above, never bare `zeo`.

## Two things this stream is not deciding unilaterally

1. **Sparring's session name for the restore.** Proposed `zeoruntime-sparring`
   (matching master's stable-session convention), but "nothing reused" was stated as a
   hard constraint and this stream cannot tell from the two reference specs alone
   whether that constraint was meant to include the session name for a genuine restore
   of the same logical seat. Flagging rather than guessing.
2. **`additional_workspaces` for Principal.** The reference master/sparring specs carry
   a multi-project `additional_workspaces` list (truncated in what was read here); this
   draft omits it entirely for Principal, reasoning that a `write_authority: none`
   standby issuing nothing has no write-access need across the fleet yet. If orientation
   or the transport canary needs read access to something specific, name it and it goes
   in the reviewed spec, not assumed now.

Also unresolved and out of this stream's authority to decide: whether `git worktree add`
against the canonical `/Users/rodbot/code/zeroemployeeorg/org` repo (creating the two new
worktrees above) happens before or as part of `prepare-console`'s own workspace capture
-- `prepare-console`'s `CaptureWorkspace` call reads an EXISTING worktree, it does not
create one. Neither worktree has been created by this stream.

## Native discovery, readiness, orientation, ResumeReceipt -- named, not yet executed

Per the restoration sequence's steps 3-5: the orientation packet handed to the new
Principal seat must include (a) the pinned-Python invocation above, verbatim, as the
FIRST instruction; (b) the existing Operator authorization for this exact restoration,
carried into the packet rather than left for the seat to infer or re-request; (c) an
explicit boot-time check that `Read, Grep, Glob, Bash, Write, Edit` (the tools
`zeo-principal.md` declares) are the tools ACTUALLY available at boot, not merely
declared -- a tool list in a file is not a behavior; (d) instructions to send and confirm
receipt of a transport canary via `zeo relay send`/`receive`, and to file a
ResumeReceipt on acceptance, both through the pinned invocation. None of this has been
executed; it is the content this stream proposes for the packet, for review alongside
the specs above.

## Location and commit record

`.claude/agents/zeo-principal.md` rev 4 continued at `org@de5f9830`. No `prepare-console`
or `launch` command has been run. No worktree created. No process started. No PID
touched. Local commit only, nothing pushed by this stream, per RULING-437.
