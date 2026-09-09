---
sow: tmux-seat-identity-runtime
n: 36
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete all implementation before elders review
---

# Corrected restoration implementation completed

Created: 2026-09-08. Status: HANDOVER. Supersedes SOW35 and corrects the CLI
entry claim in SOW34. Runtime implementation is complete at
75135463172c7b161e2a97fdbc06caea818746a0, pushed to PR95:
https://github.com/rodriveracom/zero-employee/pull/95
Base is accepted PR93 main 185e37fdc4c1b74bd9e8d889497fe791470d42c1.
All four required CI checks passed at this exact head. Review remains required.

The generated native entry is zeo-runtime; ordinary zeo remains the Python doctrine
CLI. The new unit test executes the doctrine entry and verifies repeated setup. Both
live profile tests execute zeo orient --help and verify pinned zeo-runtime lookup.
This resolves the actual shadowing defect found after SOW34. No unverified CLI alias
claim remains in the current runbook docs/operator-seat-restoration-v2.md.

All lifecycle, allocation, multi-workspace, workflow, conflict recovery, provider
preflight and restoration functionality recorded in SOW34 remains implemented.
The final full gate is restoration-doctrine-cli-verify-v2.log: 1156 Python passes,
one existing skip, full Go vet/race. restoration-complete-live-v2.log passes both
Master and Sparring profile tests at the exact SHA, including doctrine_entrypoint,
additional workspace commit, reconnect, coordinator crash, tmux server loss,
retirement, reservation reuse and repeated stop. Both preserve Principal unchanged.
restoration-complete-launchd-v2.log passes the actual macOS launchd service test.
These logs live under recovery/20260907-runtime-outage and are copied into the new
review packet with a source/binary receipt.

The old issue602 packet at 9d1dd18 is superseded; its review hold stays until the new
complete file is verified and published. New packet directory:
projects/zero-employee/review-packets/issue-602-restoration-corrected-v1.
It embeds the entire cmd/internal/contracts trees, both runbook revisions, changed
baseline bytes, diff, raw tests, exact CI receipt, requirements, SOW35/36 and offline
source attribution verification. Publication records will carry the final file hash
and immutable download URL. No elder review is needed to finish this implementation.

Live tests use a deterministic provider probe, not a Claude model. Actual Claude
login is unconfirmed after the earlier failed check; there was no blind auth retry.
No authorized remote canary repository was supplied. Model execution, remote
SSH/HTTPS write/readback and review attribution, credential availability in the final
launch context, and controlled production admission remain execution evidence.
This handover does not claim production Master/Sparring replacement, organization
authority, accepted work, descendant termination, or bridge retirement. Principal and
other actors/worktrees are preserved. Follow-up is independent implementation review
and the explicit provider/remote/cutover checkpoints, not reimplementation of PR93.
