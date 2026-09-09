---
sow: tmux-seat-identity-runtime
n: 8
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 to make issue 602 self-contained for reviewers
  without repository access
---

# Self-contained implementation review publication

Created 2026-09-07. Continues SOW-07. Full restoration remains HELD; the
Operator's separate request to make the external review packet readable without
repository access is complete.

The Operator corrected the earlier review-channel assumption: external reviewers
cannot follow private source links. Issue 602 now carries an indexed main body,
fourteen complete inline source and evidence comments, and a host-evidence comment:
https://github.com/rodriveracom/org-zeroemployeeorg/issues/602

Review target remains aae7fb06ce0f774e843da521619ed60a3a16caf0, with base
9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. No runtime source changed for this
publication. The packet includes every one of the 57 changed files in full,
13 unchanged supporting files, exact diffs for modified existing files, complete
final local gate and live-canary logs, and the final-head CI snapshot. All enabled
checks succeeded; deep governance was skipped and is not counted as a pass.

The issue body describes the connected implementation, intended invariants,
actual state transitions, cooperative identity boundary, response to the two
design reviews, and all remaining acceptance gaps. It explicitly distinguishes
console infrastructure from actual coding-provider restoration and app dogfood.
The host-evidence comment publishes allowlisted nonsecret identity expectations,
profile hashes, reproduction instructions and limits. Credential contents, private
host manifests and key paths are not published. Test evidence is implementer-run;
reviewers are asked to distinguish inspection from independent reproduction.

Durable packet: projects/zero-employee/review-packets/issue-602-aae7fb0-v1/.
source-manifest.json identifies all source bytes, original line ranges, hashes and
comment partitioning. Every source file reconstructed from fenced segments matched
the exact Git object byte-for-byte. publication-verification-v1.json records exact
GitHub readback for the 35,284-byte issue body and all 15 comments totaling
522,573 bytes. The previous issue body/title are archived alongside the packet.
Publication is resumable with exact-content checks to avoid duplicate comments.

The previous Claude authentication checkpoint and full SOW-01 acceptance remain
unchanged. This packet-only task did not retry authentication, launch real Master
or Sparring, replace a production daemon or Principal, or retire the bridge.
Next: receive implementation review of these embedded bytes, resolve findings,
and continue the remaining provider, transport, crash/rollback, workflow-parity
and controlled cutover work recorded in SOW-06 and the issue. Actual app-based
operation remains the broader Operator goal. No omitted scope is accepted here.
