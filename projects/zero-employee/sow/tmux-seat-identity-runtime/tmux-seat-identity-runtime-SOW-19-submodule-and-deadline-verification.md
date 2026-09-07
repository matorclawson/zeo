---
sow: tmux-seat-identity-runtime
n: 19
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 on merged PR 88 and external issue 602
  reviews
---

# Submodule and deadline correction verification

Created 2026-09-07. Continues SOW-18. Full restoration remains HELD.
Correction commit: 0daebe352c3d8df31109833b018ac16881040407, ten files.
The runtime worktree is clean. Both reviewers' tag-fix acceptance remains closed;
this new correction is not self-accepted and must remain separately reviewable.

M-D and L-C are corrected by constructed --no-recurse-submodules argv for push
and fetch. Existing assigned branch and --no-follow-tags rules remain. The fetch
normalizer is invoked in terminalTool after existing verification and immediately
before exec. Config keys remain permitted under the explicit execution policy.
M-C is corrected by a remaining-time check before every activation attempt,
requiring the existing two-second dial plus ten-second call window. Shared budget
constants also drive the actual service call and handler. Timeouts are unchanged.

Focused tests reproduced seven behavioral failures at the prior implementation:
two push configuration cases, three default/configured fetch cases and two late
activation call cases. Corrected tests pass, including explicit recursive-fetch
and full finite activation-budget positive controls, dial/reply margin refusal
and caller recursion-flag rejection. Synthetic deadline advancement is labeled;
it is not a live crash or scheduling-stall reproduction.

Full make verify passed: 1156 Python tests, one existing skip, Go vet and uncached
race tests. Both isolated console canaries passed with expected/recorded runtime
SHA 0daebe352c3d8df31109833b018ac16881040407. Binary SHA-256:
c1141dc35b26a89ecfcd83b6631b69b9b4a05590690e14f9cd5d854d56995a8d.
They exercise interactive input, exec process continuity, coordinator SIGKILL and
reconnect, repeated launch, server-loss no-respawn, all ten observed wrapper
regressions and Principal preservation enabled/unchanged. This is an interactive
probe, not a real coding provider. No production actor or credentials changed.

Evidence logs in the preserved 20260907-runtime-outage recovery directory:
recursion-deadline-red-v1.log, recursion-deadline-green-v2.log,
recursion-deadline-verify-v1.log, recursion-deadline-canary-0daebe3.log and
recursion-deadline-org-verify-v1.log. Corpus gate also passed using the existing
runtime Python environment. Normal checked runtime push is running at this filing.

Next acts: verify remote containment and open correction PR; wait for its CI;
run review-packets/issue-602-recursion-deadline-v1/build-packet-v1.py with the full
commit and PR number; commit/push the generated full-source single Markdown file
and manifest, read back the remote bytes and publish the immutable download link
to issue 602 and the PR. The packet's later CI snapshot supersedes this pending
observation; no acceptance is inferred from self-verification.

The preflight refuses knowingly late attempts; it cannot guarantee scheduling,
fsync, reply delivery or survival. Persistent slowness and local preflight refusal
can still strand a reservation. Post-acknowledgement pre-exec failure, actual
provider/auth operation, full crash matrix and production cutover retain SOW-01's
holds. All findings and decisions this session are filed in the SOW chain: yes.
