---
sow: tmux-seat-identity-runtime
n: 4
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 and issue 602 design reviews
---

# Live inventory correction and external review

Created 2026-09-07. Continues SOW-03. Restoration is not complete.

## Durable implementation

Runtime 311da97 adds inspect/plan/status. Runtime 0562e95 adds maintained host
credential and workspace verification. Both commits are pushed on the Principal
branch. Full make verify passed for each increment, with 1156 Python tests and
one documented skip plus Go race tests. Logs remain in the existing recovery
folder, terminal-cli-verify-02.log and seat-profile-verify-01.log.

The clean 0562e95 binary verified all three configured accounts through separate
API and SSH requests. Master matorclawson/261499607; Sparring
profrod-sparring/210677307; Principal profrod-principal/325801611. Receipts explicitly
leave HTTPS and provider-side attribution unverified and authority NONE.
Host profiles reference the existing provider-owned stores; secrets were not copied
into the corpus. A pinned gh executable was copied into a private versioned host
directory because the original Homebrew ancestor failed the new permission policy.
No original configuration, live actor or daemon was changed.

## Live failure and correction

The first real terminal inspect failed with terminal.tmux_pane_created_invalid.
Direct tmux 3.7b output confirmed pane_created is empty. The recovered fixture had
provided a value for a format tmux does not expose. The previous green package
suite proved fixture handling, not live inventory. No observation was persisted
from that failed command, and no process was changed.

The current repair replaces that assumption with OS process-start evidence and
brackets tmux/process collection to reject changed ground. It versions observations
and plans as v2, preserving old schemas and records rather than relabeling evidence.
The dedicated real tmux canary passed four-role observation and same-pane process
replacement refusal. This second-precision observation is not the authenticated
kernel-birth activation fence required for launch. The correction is still pending
its full gate and commit at this writing; do not treat it as shipped.

## External design reviews

https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5570911400
https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5570959714

Both are design-only reviews relayed by the Operator, not byte reviews or deployment
approvals. They require atomic nonce consumption, authenticated peer/process birth,
unique reservations, no ambiguous respawn, mutation-boundary checks, repository and
worktree identity, action-time credential checks, and exclusive bridge transfer.
The response and per-operation transition table are in runtime
 docs/terminal-restoration-transitions-20260907.md and posted to issue 602.
A second account is not independent review provenance; gh api user alone is not
HTTPS Git-transport identity. Restoration and bridge retirement remain unclaimed.
