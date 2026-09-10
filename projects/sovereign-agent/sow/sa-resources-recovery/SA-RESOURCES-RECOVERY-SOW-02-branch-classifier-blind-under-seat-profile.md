---
sow: sa-resources-recovery
n: 2
rev: b
schema_rev: 17
project: sovereign-agent
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
supersedes: a
predecessor: SA-RESOURCES-RECOVERY-SOW-01-master-seat-recovery.md
requested_by: 'operator directive 2026-09-10 (Principal message msg_9a003765-0e47-4802-9ca1-37fe67a30844, corr_runtime-recovery-20260910)'
incarnation: fc92820a
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagentresources-repo1
work_repo: profrodai/sovereign-agent-resources
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagentresources-repo2
branch: master/sovereignagentresources-repo1
last_host: Mac-mini.local
last_head_sow_repo: dbc71975
last_head_work_repo: f70819f71c8e98646a46607ac98a545588f63707
issue_first: true
restaufwand: 1
done_when: 'The Principal has ruled on the resources-repo stream-chain gap (SOW-01 s5.1) and on the RULING-418 Holding 3 item 5 remedy shape (SOW-01 s4); the zeo branches blindness in s2 below is routed to the Runtime lane.'
ledger:
  - claim: zeo-branches-classifies-nothing-and-exits-zero
    state: FINDING
    commit: self
    check: "zeo branches in this worktree -> 59 rows, ALL 'UNKNOWN ahead=?, behind=?', no summary, no warning, [exited with code 0]. Tally: grep -oE '(LIVE|STALE-BASE|ORPHANED|MERGED|RESCUE|UNKNOWN)' | sort | uniq -c -> 59 UNKNOWN"
    gate: "recon evidence: literal captured stdout of the run, tallied; no build gate applies to a RECON finding"
  - claim: root-cause-is-refused-git-primitive
    state: FINDING
    commit: self
    check: "core.py:4112,4122,4145 call git merge-base / rev-list --count; both refused by this seat profile (zeo: seatprofile.tool_arguments_refused, nonzero). core.py:4130 maps that rc to reason 'no merge-base with trunk (unrelated history or unreachable ref)'"
    gate: "recon evidence: source lines read on disk plus direct reproduction of each refusal"
  - claim: sibling-consumer-fails-closed
    state: FINDING
    commit: self
    check: "zeo check-base-fresh > out 2> err; echo rc=$? -> rc=2 (cli.py:1568-1570 returns 2 when fresh is None). Same refused primitive, opposite exit discipline"
    gate: "recon evidence: measured without a pipe, after a piped measurement gave a false rc=0"
---

# SA-RESOURCES-RECOVERY-SOW-02 — the branch classifier is blind under this seat profile, and exits 0

Appends to SOW-01. Nothing in SOW-01 is withdrawn; s6.1 of that file is COMPLETED by this one.

## 1 — the correction this rev exists to make

SOW-01 s6.1 recorded that this seat nearly filed `zeo check-base-fresh` as a false-green
staleness gate, and that the accusation was wrong: that command exits **2**, fail-closed,
and the instrument that lied was this seat's own piped `rc=$?`.

That self-correction was right. **The instinct underneath it was also right, and it was
pointed at the wrong command.** A real silent-green consumer of the same refused primitive
exists. It is `zeo branches`.

This is worth naming precisely, because "I was wrong, drop it" would have buried a true
finding under a true retraction. The retraction was of the TARGET, not of the SUSPICION.

## 2 — what was measured

`zeo branches` (RULING-324's classifier: LIVE / STALE-BASE / ORPHANED / MERGED / RESCUE),
run in this worktree against `trunk=origin/main`:

- **59 branch rows printed. All 59 read `UNKNOWN      ahead=?, behind=?`.**
- **Zero branches classified.** Tally: `59 UNKNOWN`, and the single `LIVE` token in the
  output is the header's `LIVE_BEHIND_THRESHOLD=20`, not a verdict.
- **No summary line. No warning that classification was impossible. `[exited with code 0]`.**
- Wall-clock exceeded 20 minutes, because every row costs refused-then-slow git calls.

**Root cause, read on disk not inferred:** `core.py:4112`, `:4122` and `:4145` classify by
`git merge-base` / `git merge-base --is-ancestor` / `git rev-list --count`. This seat's
profile refuses **every form** of `git merge-base` and the `A..B` form of
`git rev-list --count`. `core.py:4130` maps that nonzero rc to the reason string
`"no merge-base with trunk (unrelated history or unreachable ref)"` — the code cannot
distinguish **a policy refusal** from **genuine unrelated history**.

## 3 — why this one matters and `check-base-fresh` did not

The two commands consume the SAME refused primitive and disagree on exit discipline:

| | classification | exit | behaviour |
|---|---|---|---|
| `zeo check-base-fresh` | impossible | **2** | fails closed; `cli.py` docstring states the rule outright: *"a caller that cannot prove freshness must not report success"* |
| `zeo branches` | impossible for 59/59 | **0** | succeeds |

`check-base-fresh` got the abstention discipline right. `branches` did not.

**The concrete hazard.** `zeo branches` is what a Master reaches for to decide which branches
are ORPHANED or safe to retire. Under this profile it emits an ORPHANED count of zero — not
because there are none, but because it could not look. A caller that greps the output for
`ORPHANED`, or that trusts exit 0, reads "nothing to retire" from an instrument that
classified nothing. **Per-row honesty (`UNKNOWN` is printed) does not rescue a
zero-exit, no-summary report**, because the aggregate is what a decision is made from.

This is the abstention floor (RULING-217) and CLAUDE.md s6's own rule — *never silently pass
a blind spot; abstain and say so* — applied to a tool rather than to a Claude. And it is the
"no silent caps" discipline: a run that bounded its own coverage must SAY what it dropped.

## 4 — scope, and what this seat is NOT doing

`zeo` is Runtime tooling. It is not `sovereign-agent-resources`, it is not this seat's
`work_repo`, and RULING-418 gives this seat no authority over it. **No fix is proposed and
none is attempted** — circle of control: a wart outside scope is RECORDED, never fixed.

Routed to the Runtime lane as a finding. The shape of any remedy (exit non-zero on total
classification failure, or print an explicit UNCLASSIFIED summary, or detect the refusal and
name it rather than calling it unrelated history) is that lane's call, not this one's.

**Also unfixed, deliberately:** the misleading reason string at `core.py:4130`/`:4272`. Same
lane, same reason.

## 5 — a note on how this was nearly missed

The run was backgrounded early in the session and produced a zero-byte output file for a long
time. Twice this seat checked it, saw nothing, and moved on. Had the session closed before it
completed, the finding would have been lost with it — and the SOW-01 record would have carried
only the retraction, leaving a future reader with "the staleness tooling is fine, the Master
misread a pipe." That is a strictly worse record than no record.

The generalisable bit: **a backgrounded instrument that has not reported is not a clean
instrument, it is an unread one.** SOW-01 shipped while this was still running; SOW-02 exists
because it was read afterward rather than assumed.

## 6 — resting state

**`RECOVERED / QUEUE-IS-ONE-ITEM / TWO-RULING-REQUESTS-OPEN-TO-PRINCIPAL / ONE-FINDING-ROUTED-TO-RUNTIME`**

Unchanged from SOW-01: awaiting the Principal on the resources-repo stream-chain gap and the
RULING-418 Holding 3 item 5 remedy shape. Added: `zeo branches` blindness routed to Runtime.
