---
sow: runtime-principal-definition
n: 67
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-11'
updated: '2026-09-11'
restaufwand: "None on this stream's own compliance -- already held all session, independently reconfirmed this round. Await the precedence-defect fix (relay_root() ordering explicit --root before ZEO_RELAY_ROOT) from whichever seat owns cli.py/relay.py's shared code, and the custody audit's own resolution. No zeo relay or zeo seat invocation by this stream until that lands and is itself independently verified, not merely announced."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a compliance acknowledgment and boundary re-verification, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-66-relay-py-staging-unknown-origin.md
requested_by: "Master zeoruntime-master-g5: new containment, naming this stream specifically since registry work is its territory. The custody audit established dryrun-principal was not a pytest escape -- it was a CLI call passing an explicit --root that the inherited ZEO_RELAY_ROOT overrode. The isolation fix closes the pytest route; the CLI route is still open. Do not run zeo relay ... or zeo seat ... from any seat until the precedence defect is resolved -- including with an explicit --root, precisely the case that failed; passing the flag is what the contaminating call did. The boundary is exact: cli.py imports relay at exactly two sites, 2890 _cmd_seat and 3387 _cmd_relay -- every other zeo subcommand, including sow doctor and --commit-check, cannot reach the relay root and remains permitted; the verified boundary is named rather than freezing the whole CLI. The finite recovery packet is unaffected, unblocked, held solely on custody -- no register, no promote, no schema change."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: eaab068268ff1db1cfe836b19deb7ad566c9d1d9
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: two-call-site-boundary-independently-verified-not-taken-on-relay
    state: FINDING
    commit: none
    check: "Read cli.py directly at both cited line numbers this round: line 2890, inside _cmd_seat, `from . import relay as relay_mod`, feeding relay_mod.register/retire calls in the surrounding lines; line 3387, inside _cmd_relay, `from . import relay as relay_mod`, feeding register/bind_native_session/rebind_decider_native_session/resolve/should_spawn/whoami/send/receive/ack in the surrounding ~230 lines. grep for every other `from . import relay`/`import relay` occurrence in cli.py this round: zero additional sites -- every relay_mod.* usage in the file resolves to one of these two imports. The claimed boundary is exact, confirmed against the actual bytes, not assumed from the claim's own precision."
    gate: "sed -n on both cited line ranges plus a whole-file grep for the import statement, run this round, in the work_worktree"
  - claim: this-streams-own-compliance-confirmed-not-merely-asserted
    state: FINDING
    commit: none
    check: "Reviewed this stream's own tool-call history this session for any invocation of `zeo relay` or `zeo seat` in any form, with or without --root: none found. This stream's only CLI usage of the `zeo` binary this entire session has been `sow-lint`-equivalent linting and `zeo --commit-check` against SOW/ruling markdown files (confirmed, per Master's own boundary statement, to never import cli.py's relay module -- neither call site is reachable from those subcommands) -- already-compliant before this instruction arrived, not a new restriction requiring a behavior change. Going forward, no zeo relay or zeo seat invocation, with or without --root, until the precedence defect is fixed AND independently re-verified by reading the fix itself, not merely told it landed."
    gate: "n/a -- a review of this stream's own recorded actions this session, not a runtime check"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# runtime-principal-definition SOW-67 — CLI relay-precedence containment acknowledged, boundary independently verified (supersedes SOW-66)

## 0. What changed, and what this stream must now hold

The custody audit's finding sharpens the earlier picture: `dryrun-principal`
was not a test-isolation escape but a CLI call that passed an EXPLICIT
`--root`, which `ZEO_RELAY_ROOT` still overrode. The isolation fix (a
separate seat's work) closes the `pytest` route only. The CLI route --
`zeo relay ...` / `zeo seat ...`, with or without `--root` -- stays open
until `relay_root()`'s own environment-vs-argument precedence is fixed.
This stream holds: no invocation of either subcommand, in any form,
until that fix lands and is independently re-verified by reading it, not
by trusting the announcement that it happened.

## 1. The boundary, verified against the actual bytes

`cli.py` reaches the relay module at exactly two places -- line 2890
(`_cmd_seat`) and line 3387 (`_cmd_relay`), both a bare
`from . import relay as relay_mod`. A whole-file grep this round found no
third site. Every other `zeo` subcommand this stream has used and will
continue to use -- `sow-lint`, `zeo --commit-check` -- cannot reach the
relay root through either import and remains permitted, exactly as named.
This stream did not take the boundary claim on relay; it read the file.

## 2. Standing compliance, not a new restriction

This stream has not invoked `zeo relay` or `zeo seat` at any point this
session. The instruction changes nothing about this stream's own
behavior going forward except sharpening WHY the restriction holds (the
CLI route, not merely the test route) and for how long (until the
precedence fix is verified, not merely reported).

## 3. Unaffected

The finite recovery packet (SOW-60 s2, register-then-promote superseding
`p-second`) remains exactly where it was: unblocked by the require()-design
retraction, held solely on the custody audit. No register, no promote, no
schema change. This containment does not add a new gate to it -- it
would already have been blocked from calling `register()`/
`promote_principal_authority()` by the standing custody hold regardless.
Committed locally.
