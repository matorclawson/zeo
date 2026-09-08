---
sow: tmux-seat-identity-runtime
n: 39
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Canonical macOS Make target supplies expected clean checkout SHA; exact
  target and CI pass and final packet is regenerated at corrected head
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator finish every required implementation
---

# Wire source attribution into the canonical macOS gate

Created: 2026-09-08. Status: DESIGN. Corrects SOW38 implementation-complete state.
PR96 job102189603529 failed at real_darwin_test.go source attribution assertion.
The test now requires ZEO_TEST_EXPECTED_SHA, but Makefile go-unit1-gate-macos still
passes only ZEO_RUN_LAUNCHD_TEST and ZEO_TEST_BINARY. Local explicit tests passed
because the attribution runner supplied the missing variable. This is a confirmed
integration gap, not a flaky CI runner or grounds to bypass the new assertion.

RETRY with correction: pass git rev-parse HEAD from the checkout into the canonical
Make target, then run that exact target on the final clean commit. GitHub checks out
a PR merge commit, so use the actual checkout HEAD rather than inventing a PR-head
expectation for the binary built there. Falsification: a failure remains when the
canonical target supplies the correct clean build SHA. Preserve strict attribution.

Push the one-line Make correction to PR96; rerun clean-source full/live/service tests
and regenerate the final evidence under a new packet directory/version. CI must pass
before publication. The previous ffa5379 evidence remains valid for what it ran and
is retained; it is not relabeled as the new head. No elder review request or production
seat replacement is made while completing this fix.
