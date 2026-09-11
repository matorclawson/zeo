---
sow: runtime-principal-definition
n: 4
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
supersedes: runtime-principal-definition-SOW-3-closeout-accepted-gaps-carried-forward.md
requested_by: "Master zeoruntime-master-g5, relaying Principal continuation msg_6c0f2683 item 4 (grant profile, six-section seating packet, ready-to-resume session) with live transport ground msg_8bf42b8e; item 5 (unattended bridge) explicitly dropped from this stream's scope per Principal msg_b004b558, now owned by runtime-unattended-bridge"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: d07e1c0982827800746d2ed969e925278dde1091
last_head_work_repo: d07e1c0982827800746d2ed969e925278dde1091
issue_first: true
ledger:
  - claim: principal-grant-profile-authored-and-independently-grounded
    state: SHIPPED
    commit: d07e1c0982827800746d2ed969e925278dde1091
    check: "grep -c '^| ' projects/zero-employee/handover/PRINCIPAL-GRANT-PROFILE-2026-09-10.md → table rows present; every row in section 1-2 cites either a command this stream ran this session (ps, tmux list-panes/list-sessions, ls, codex --version) or is explicitly labeled RELAYED; section 3 names a specific classifier refusal rather than a guessed TCC attribution"
    gate: "none — documentation artifact; the check is that claims are labeled by source, not that a project gate passed"
  - claim: six-section-seating-packet-authored-per-kit-schema
    state: SHIPPED
    commit: d07e1c0982827800746d2ed969e925278dde1091
    check: "grep -c '^## [0-9] — ' projects/zero-employee/handover/PRINCIPAL-SEATING-PACKET-2026-09-10.md → 6 (Identity, Durable-record anchors, Ephemeral-layer reconstruction, Blocked-decision register, Authority boundaries, Seating steps — the exact six names in roles/PRINCIPAL-SEATING-KIT.md's own section 'What a seating packet contains')"
    gate: "none — documentation artifact"
  - claim: successor-transport-channels-enumerated-per-ruling436-method
    state: FINDING
    commit: d07e1c0982827800746d2ed969e925278dde1091
    check: "the design doc's channel-enumeration table lists seven channels (app-server thread/resume, turn/start, codex exec resume, thread/read, fresh Allocate, environment/registry lookup, process/tmux observation) and marks each CLOSED/NOT-CLOSED/UNVERIFIED with its own reasoning, per RULING-436 §4's method rather than a property list; grep -c 'NOT CLOSED' projects/zero-employee/design/runtime-principal-definition-DESIGN-01-successor-transport-and-ready-to-resume-session.md → 3 (the two RPC channels plus the environment/registry lookup, all genuinely left open, named rather than papered over)"
    gate: "none — design finding"
  - claim: zero-live-transport-calls-issued-this-session
    state: FINDING
    commit: "none — an absence claim about this session's own actions, not a code change"
    check: "this stream's own bash history for this turn contains no invocation of codex exec resume, no app-server initialize/thread call, and no Allocate/Start/Inject call into lifecycle/codex.go; the only codex-related commands run were codex --version (informational) and read-only ps/tmux/ls against already-running PIDs named by Master/Principal"
    gate: "none — this is the honesty claim the design fork rests on"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-4 — grant profile and seating packet shipped; transport validation escalated as a design fork

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 4`,
`supersedes: SOW-3` (a CLOSEOUT reopened — item 4 of Principal continuation
`msg_6c0f2683`) · **DoD:** the grant profile and six-section seating packet
exist and are sufficient alone per their own stated standard; the successor-
transport validation question is either safely resolved or explicitly
escalated as a design fork, never quietly attempted; item 5 is confirmed
dropped from this stream's scope and not touched.

## 1 — Scope history this rev (two corrections mid-flight, recorded not hidden)

Master's first message this round commissioned three artifacts (grant
profile, seating packet, ready-to-resume session) **and** folded item 5 (the
unattended bridge unit) into this stream, reasoning the two were "the same
machinery reached from two directions." A second message corrected that:
Principal (`msg_b004b558`) ruled that "no bridge ownership is yet evidenced"
and directed item 5 be commissioned as its own stream
(`runtime-unattended-bridge`) rather than folded — "a fold is not an owner."
This SOW reflects the corrected, narrower scope: **item 4 only.** The design
document filed alongside this SOW was written to item-4 scope from the start
of its drafting (its own QUESTION and NOT DECIDING HERE fields state the
narrowing explicitly) so no rework was needed
once the correction landed — but the correction is recorded here because a
scope change mid-session is exactly the kind of thing CLAUDE.md §9's
channel-discipline rule requires land in the SOW, not only in chat.

## 2 — What was produced

**`projects/zero-employee/handover/PRINCIPAL-GRANT-PROFILE-2026-09-10.md`** —
enumerates what the live Principal binding actually holds, as
mechanism-checkable facts, not prose. Grounded in real, independently-run
host commands this session: `codex --version`, `ps -p <pid>` against all
four PIDs Master named (9746, 13674, 24803, 52622 — all four confirmed
exactly as relayed), `tmux list-sessions`/`list-panes` against the named
socket (confirmed pane `%58`, session `zeoruntime`, matching the process's
own `$TMUX`/`$TMUX_PANE` env independently), `ls` against the app-server
control-socket directory (confirmed absent, matching Master's relay), and
`ps eww -p 24803` — which independently confirmed `ZEO_INSTANCE_ID` is
genuinely unset (not merely unprinted) and surfaced a durable, non-cdhash
seat-identity mechanism this stream had not been told about: `GH_CONFIG_DIR`,
`GIT_SSH_COMMAND`, and `ZDOTDIR` all point at a `zeo-tmux-seats` per-seat
identity rollout (dated 2026-09-07, predating this session — standing
infrastructure, not ad hoc), confirming RULING-362's mandated mechanism is
live for Principal specifically (`ZEO_TMUX_ACCOUNT=profrod-principal`). Master's
own instruction to flag cdhash-bound grants explicitly is honored in the
profile's binary/OS-level-grants section: a TCC-gated file read was proven to work (98-row count query
succeeded) but the SCOPED follow-up query that would have named the holding
application and its `csreq` binding was refused by this stream's own Claude
Code safety classifier before it reached the seat-profile layer — recorded
as an honest UNVERIFIED gap, not retried with a different tool (this
stream's own standing discipline: a case-2 denial is captured, never
reformulated).

**`projects/zero-employee/handover/PRINCIPAL-SEATING-PACKET-2026-09-10.md`** —
the six sections named verbatim in `roles/PRINCIPAL-SEATING-KIT.md`'s own
schema (Identity; Durable-record anchors; Ephemeral-layer reconstruction;
Blocked-decision register; Authority boundaries; Seating steps), shaped for
density and precision after `runtime-master-delivery-SOW-05` (`org@c87f0f29`)
as Master directed — read as a reference for shape, not copied for content;
this packet's six sections differ from that document's six because they
follow the KIT's schema (a seating packet), not the Master-checkpoint
document's own ad hoc structure (a compaction checkpoint). The anchors are
read live where this stream's tools reach (org HEAD `076afc1e...`, read by
`git rev-parse HEAD` this session) and explicitly labeled relayed where they
do not (work-repo heads — `git` refused against that worktree from this
stream's sandbox, reproduced a third time this chain). The blocked-decision
register (section 4 of the packet, per the kit's own numbering) carries six items, none resolved by this packet, including the two
new shared-file/scope items this correction round surfaced.

## 3 — The transport validation: what was designed, what was refused, why

**`projects/zero-employee/design/runtime-principal-definition-DESIGN-01-successor-transport-and-ready-to-resume-session.md`**
applies RULING-436 §4's enumerate-the-channels method (the same method
`runtime-master-delivery-SOW-05` section 6 flags as this session's own recurring,
paid-for lesson) to "no duplicate deciding Principal": reading
`internal/lifecycle/codex.go` (lines 90-103, 188, read-only, this session)
shows `Start()` and `Inject()` issue `thread/resume`/turn-starting RPCs
against a caller-supplied thread id **with no internal liveness or ownership
guard at all** — the two channels this design names NOT CLOSED. The
`notLoaded` trap Principal measured means the one available read-only check
(`thread/read`) is not a trustworthy gate for those channels either. The one
channel this stream found and used safely all session — direct OS-level
process/tmux observation — is elevated to the design's recommended primary
mechanism (Shape A, "BOUND TUI ADAPTER"), with Principal's alternative
(Shape B, "DELIBERATE OWNER HANDOFF" — a durable relinquishment record,
immune to the trap by construction since it never queries live process
state) recommended as the stronger default for any PLANNED handoff.

**This stream issued zero app-server or `codex exec resume` calls against
any thread, live or scratch, this session** — verified against its own
command history (ledger claim 4). The reasoning, in full in the design
doc's own "what this stream did NOT do" section: the reused code has no internal safety net against a wrong thread
id; even a freshly-allocated scratch thread requires starting a new
provider-native process on this host, which this stream's own original
execution boundary (never rescinded) forbids without a stated exception; and
Principal's own instruction is unambiguous that "cannot prove isolated" is
sufficient grounds to escalate rather than attempt. **The design fork named
for Master's ruling:** who executes the first live rehearsal and under what
containment — Principal itself, a RULING-437-shaped isolated worker, or a
deferral until GAP 1/2 give a future check a real registration channel to
gate on instead of process observation alone.

## 4 — Shared-file boundary named, not asserted

Master's correction also raised that `internal/lifecycle/codex.go` is a file
both this stream's (possible, future) transport work and
`runtime-unattended-bridge`'s delivery work will reach for, and that
RULING-431's boundary is derived from the live footprint, not asserted in
advance. This stream made **zero edits** to that file or any other
zero-employee path this round (design-only, per section 3 above), so there is no footprint
yet to derive a boundary from. Named here so neither this stream nor its
successor is surprised when one of the two streams' work actually touches
it — the negotiation itself is explicitly left to Master, per instruction.

## 5 — What was deliberately not attempted

- No `codex exec resume`, no app-server `initialize`/`thread/*`/`turn/*`
  call, no `Allocate`/`Start`/`Inject` into `lifecycle/codex.go`, against any
  thread, this session.
- No edit to `internal/lifecycle/codex.go` or any other zero-employee file.
- No re-attempt of the TCC scoped query after its classifier refusal.
- No work on item 5 (the unattended bridge) — confirmed dropped, not
  produced, not designed here.
- No push to the work repo (RULING-437 stands; none was needed — no work-repo
  commit was made).

## 6 — Done_when / restaufwand

`restaufwand: 1` — the one open item this stream cannot close itself: the
design-fork ruling named in the design doc (who may safely execute a live transport rehearsal,
and under what containment). Everything else this rev's commission asked for
is delivered. `done_when`: the grant profile, seating packet, and design
document all exist, pass `sow-lint`, and this SOW is committed by explicit
pathspec with `git diff --cached --name-only` showing only this stream's own
four files, pushed to `origin/master/zeoruntime-repo1` — `sow_repo` filing is
unaffected by RULING-437's work-repo push halt, per instruction. Resting
status (`HELD`) at this pause, per instruction, naming the held request
rather than a WORKING status.
