---
sow: runtime-principal-definition
n: 11
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-10-ownership-binding-and-recovery-hardening.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's isolated recovery review v3 follow-up msg_fbd15386 (the discriminator's other branch: resolve() only established effective identity in the seat_type==principal path, so a corrupted row could resolve correctly as principal and incorrectly as master -- a dual identity across seats), the ten-check full-gate PASS and publication of 50d28c5 (receipt sha256:11df852c...), the stale-cadence finding on .claude/agents/zeo-principal.md's GAP 1 text, and the authorization to prepare and execute a live restoration sequence (real Claude provider startup, orientation, ResumeReceipt, native discovery/readiness, then registration) for standby Principal and restored Sparring"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 5b0706e3
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: cross-seat-resolve-discriminator-fixed-and-obsolete-fixture-repaired
    state: SHIPPED
    commit: zero-employee@50d28c501cba6d462797796259ab9178c6908128
    check: "python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0; uv run ruff format --check / ruff check -> clean; grep -n 'def resolve' -A5 src/zero_employee/relay.py shows ONE unified path (no seat_type==principal branch) that loads the canonical record once, projects every candidate, THEN filters by the requested seat -- for every seat, not only principal"
    gate: "Principal's isolated recovery review v3 follow-up (msg_fbd15386): ten independent behavioural authority checks PASS at this exact head; full make verify PASSED and the commit was PUBLISHED (receipt digest sha256:11df852c01a593ba665b988cefd727f5ab8963efd9307737486df567eeefc861, pre-publication ancestor b9dc5788 verified, post-publication head verified) -- not run on this host by this stream, reported by Master"
  - claim: zeo-principal-md-gap-1-cadence-defect-closed-role-text-matches-committed-implementation
    state: SHIPPED
    commit: "org@5b0706e3"
    check: "none -- a prose/documentation correctness claim, not a behavior; the real YAML parser confirms the frontmatter is still well-formed (python3 -c \"import yaml; yaml.safe_load(open('.claude/agents/zeo-principal.md').read().split('---',2)[1])\" -> parses) and grep confirms the stale sentence is gone and the dated closure text is present, but neither is a behavioral proof that the prose is ACCURATE -- that is a human read, flagged here rather than dressed up as a gate"
    gate: "none -- a documentation/role-text edit, verified by direct read and the real YAML parser, not a behavioural gate"
  - claim: live-restoration-sequence-real-provider-startup-through-registration
    state: HELD
    commit: none
    check: "none -- explicitly not attempted; see Findings below for the evidence this hold is grounded in, not asserted"
    gate: "n/a -- held pending Master/Operator disposition, not gated"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-11 — published, role text repaired, live seating execution HELD

## What shipped

`zero-employee@50d28c5` is committed, gated (ten independent behavioural authority
checks, full `make verify`), and **published** (Master's report: receipt digest
`sha256:11df852c01a593ba665b988cefd727f5ab8963efd9307737486df567eeefc861`,
pre-publication ancestor `b9dc5788` verified, post-publication head verified). This
closes the discriminator's second branch: `resolve()` is now one unified path for every
seat — the canonical record loads once, every candidate is projected against it, and
**only then** is the result filtered by the requested seat. A corrupted row can no
longer resolve correctly as principal and incorrectly as whatever its raw `seat_type`
claims. One obsolete test-fixture precondition (`test_principal_resolve_corrects_a_stale_row_via_projection`,
`tests/test_relay.py:604`) was also repaired — it used the now-effective `load_instance`
to both corrupt a row and confirm the corruption "took hold," which the fix correctly
refused to do; repaired to corrupt via the raw accessor and assert the public reader's
correction, per Master's exact three-point instruction.

`**relay.py RELEASED**` — stated explicitly, not left to inference from this filing, as
instructed. The bridge stream's canonical resolver and receiver-bound `ack` are
unblocked.

`.claude/agents/zeo-principal.md`'s GAP 1 and the "exactly one live deciding binding"
paragraph were stale — written before `SeatKind` carried `"principal"` at all, they
said `zeo relay resolve --seat <type>` could not check Principal and that confirmation
was manual only. Corrected in place (rev 4, this is a fixed-name index file per CLAUDE.md
s5's own exception), original text preserved and dated as CLOSED rather than deleted,
citing the actual committed mechanism. Left uncorrected, a newly seated Principal reading
its own role definition would have demanded manual Operator confirmation for a launch
already mechanically checkable — an interrupt manufactured by a stale sentence, exactly
as named.

## What is HELD, and why — grounded, not asserted

Authorized to prepare and execute: real Claude provider startup, exact executable/
profile/worktree/session binding, orientation packet delivery, a filed ResumeReceipt,
native discovery/readiness, then registration with `runtime=claude` (Principal at
`none`, Sparring at `ruling-only`).

I did not execute step 1. Before mutating anything, I did the read-only investigation
the instruction itself required ("any topology fork ... must be concretely dispositioned
BEFORE any mutation") and found two things that, together, make this a STOP-and-escalate
case under the instruction's own terms, not a judgment call I'm declining to make:

**1. The topology fork is real, and both branches touch what I was told not to route
around.** `pyproject.toml` (`zeo = "zero_employee.cli:cli_entry"`) confirms the Python
CLI I've been editing has no daemon/signing dependency for `register`/`resolve`/`whoami`
— it's a stateless-per-invocation file reader/writer. But *starting a real seat*
(step 1) is not that CLI; the evidence for how a real, discoverable seat gets bound
(`internal/service/terminal.go`'s tmux `@zeo_launch_id`/`@zeo_launch_nonce_hash` pane
options, `internal/seatprofile.ValidatePrivateDirectory`, the separate `cmd/zeo-native-runner`
binary) all point at the **Go daemon's own managed-launch path** — a live, currently
running, accepted process (`zeo-35b7d99`, PID 89190, 319 minutes uptime) — or the
**native runner**, which is the held native-custody component by name. I have no
sanctioned tool or documented interface for driving the Go daemon's launch mechanism
from this session, and guessing at one against a live, accepted, PID-verified daemon is
exactly the irreversible-and-consequential category this org's doctrine gates.

**2. A direct process census (read-only: `ps aux`, `ps -p 24803`) found something the
instruction's framing did not anticipate, and I am not able to resolve it myself.**
Root (PID 24803) is confirmed and untouched: `codex --model gpt-6-astra ...` — matching
"root retains deciding authority... runs on Codex." Master (PID 93826) is confirmed and
untouched: `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude --agent
zeo-master ...`, specifically bound to this project's own runtime-root. Neither was
touched, per the hard constraint.

But the same census also found, bound to this **exact same runtime-root**
(`runtime-operating-20260909/bin/claude`), **eighteen** `--agent zeo-master` processes
and **seventeen** `--agent zeo-sparring` processes — not spread across obviously distinct
projects, but essentially identical in binary path, `--allowedTools` flags (real
`gh pr create`/`gh issue create`/`git merge` capability), and start time (a ~12-minute
window, all but PID 93826). I do not have grounds from inside this task to determine
whether that is a live incident (a genuine EXCLUSIVE_SEATS violation, the exact failure
class this whole session's work exists to prevent, just one layer up — master/sparring
instead of principal), an intentional pooling pattern I don't have visibility into, or
something else entirely. Starting one more live, autonomous, write-capable Claude
process into an environment already showing this many processes I cannot account for is
not a call I will make unilaterally, regardless of the standing authorization — this is
squarely an Operator's-eyes-and-judgment question (CLAUDE.md s8, checkpoint 1: a
perceptual/judgment call only a human can make; the "Master's ruling" checkpoint, since
what I'm observing may itself need Master's own verification before anything proceeds),
not something to route around by proceeding anyway.

**What I recommend, explicitly, without deciding it myself:** Master or the Operator
confirm what those 35 processes are (a live incident vs. an expected pool) before any
new seat is started against this runtime-root, and separately confirm the sanctioned
interface for a managed-Go-launch (or explicitly rule that a standalone native launch is
authorized despite the held native-custody boundary, which the instruction says requires
stopping and escalating rather than my inferring it). Steps 6 (registration) of the
restoration sequence remain fully prepared and ready — the exact `zeo relay register`
commands for standby Principal (`write_authority: none`) and restored Sparring
(`write_authority: ruling-only`) were given in full in the prior turn's report, unchanged,
and require no code work; they are the one step in the sequence I could execute safely,
and the one step whose correctness depends entirely on a real session already existing
to register, which is exactly what steps 1-5 have not yet produced.

## Standing FINDING, unfixed, carried forward as instructed

`EXCLUSIVE_SEATS`' raw-row peer scan (master/sparring exclusivity) has no canonical
source and no defense against a non-principal row's `seat_type` being spoofed or
corrupted — RULING-440's canonical-record mechanism covers principal only. Not fixed
this session; recorded here for a later ruling, per instruction.

## Location and commit record

Code: `zero-employee@50d28c501cba6d462797796259ab9178c6908128` (work_repo, worktree
`master-zeoruntime-repo2`, branch `master/zeoruntime-repo2`) — published, per Master's
report. Role text: `org@5b0706e3` (sow_repo, this worktree). No process was started, no
PID was touched, no Go/native-runner code was invoked. Local commits only; nothing
pushed by this stream, per RULING-437.
