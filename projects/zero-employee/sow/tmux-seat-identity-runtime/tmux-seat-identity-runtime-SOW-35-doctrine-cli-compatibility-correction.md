---
sow: tmux-seat-identity-runtime
n: 35
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: native runtime alias no longer shadows Python doctrine CLI; live canaries
  execute doctrine help and native runtime; full gate passes and review packet is
  superseded with corrected source
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator finish all implementation before elders review
---

# Correct native runtime and doctrine CLI name collision

SOW34 implementation-ready statement needs this correction before seat deployment.
Final boot-path descent found cmd/zeo/main.go dispatches native commands but has no
orient or other Python doctrine commands. Makefile build-go explicitly preserves the
Python zeo installation. The generated zeo alias added in 9d1dd18 would shadow that
CLI. The previous live runtime_entrypoint test proved executable selection only,
not compatibility with the required boot commands. This is a real implementation gap.

Decision: name the pinned native entry zeo-runtime, preserve ordinary zeo lookup, and
exercise actual zeo --help in the live provider environment with an orient-command
assertion. Update native-command runbook examples. Re-run the full gate and both live
profiles, push the correction to PR95, then replace the issue602 review packet with a
new complete file. Tell the feedback issue to hold the old packet while this finishes;
no reviewer is asked to solve the gap. Principal implements the correction itself.

Packaging note: the prior apparent remote-byte mismatch was an instrument issue.
GitHub's blob bytes match the original packet exactly; gh api raw text renders its
39 ESC bytes as caret notation. Base64 blob readback verified the immutable commit
and SHA256. The actual source correction here is separate from that packaging fact.
