---
sow: cli-lint
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: ACTIVE
lifecycle: DESIGN-MEMO
genre: charter
landing_commit: self
requested_by: operator-lane cursor merge 924c1d64 measured red by the governance Master in-session 2026-08-16 (no SOW exists; the merge landed outside the gated path)
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
done_when: "npx eslint packages/cli --max-warnings=0 exits 0 on the fix branch AND full make verify green, with zero eslint-disable blankets and zero rule deletions - the gate goes green because the config tells the truth about the runtime and the residual real findings are fixed or individually escalated"
restaufwand: 3
ledger:
  - claim: charter-filed
    state: FINDING
    commit: self
    check: "zeo <this file> exit 0"
    gate: "none - charter filing"
---

# CHARTER — cli-lint: un-red the ducktyper trunk gate that 924c1d64 left behind

## PROBLEM (measured, 2026-08-16)

`cursor/dt-cli-absorb-scripts` merged to main today (27a5434b, 924c1d64) outside the husky-gated
path. The pre-push gate is now RED on trunk itself: `npx eslint packages/cli` = 515 problems /
467 errors, blocking every push including a queued security fix. Histogram: 450 no-undef — of
which 446 are NODE GLOBALS (console 291, process 117, fetch 13, Buffer 11, AbortSignal 10,
setTimeout 3, minus overlaps) because `packages/cli` has NO eslint env block while sibling
packages carry per-package node-globals sections in root `eslint.config.mjs` (see the
`@sa/render-cli` block, ~line 212). Residual: 14 no-unused-vars, 3 no-empty, and 5 BROWSER
globals in a CLI (`document` x4, `getComputedStyle` x1) which may be real bugs.

## SCOPE

1. Add the missing root-config block for `packages/cli` mirroring the render-cli node-globals
   shape. Config tells the truth about the runtime; it does not blanket-disable rules.
2. Fix the residual honestly: unused vars removed or underscore-prefixed per repo convention
   (read the convention first); empty blocks filled or justified; the 5 browser-global sites
   READ before touching — if `document`/`getComputedStyle` in a node CLI is a real defect,
   record it and fix only if the fix is obvious and local; otherwise escalate the site in the SOW.
3. Prove: `npx eslint packages/cli --max-warnings=0` exit 0, then full `make verify` green.

## MUST-NOT

- No `eslint-disable` file/blanket comments; no rule removals; no touching packages/cli behavior
  beyond the named residual sites; no `--no-verify` anywhere; no pushes of any kind (the blanket
  push deny landed this hour — commit locally, Master relays).

- ducktyper Master (AGENT, RULING-206), 2026-08-16
