---
sow: docs-tutorial
project: zero-employee
n: 2
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 6c5fed2
done_when: "test_digest_matches_the_real_bash_script_on_the_same_commit_range no longer compares the digest header's raw timestamp, proven by a falsification check that the exact 07:18/07:19 strings from the live incident compare equal after normalization and unequal before -- met this filing"
restaufwand: 0
carry_forward: []
ledger:
  - claim: "digest-header-timestamp-race-fixed-in-the-comparison-test"
    state: SHIPPED
    commit: zero-employee@6c5fed2
    check: >-
      Picked up DOCS-TUTORIAL-SOW-1's own carry_forward item. The bash
      zeo-digest.sh script and the Python --digest port each stamp the
      header line with their own independent datetime.now() call, one
      subprocess apart -- near a minute boundary they legitimately differ
      (measured live during SOW-1's push: 07:18 vs 07:19, passed clean on
      retry). Extended the test's existing _norm_ruling_cites helper
      (renamed _norm_for_comparison, since it now does more than
      ruling-citation normalization) to also collapse the header
      timestamp before the byte-identical assert, the same pattern
      already used for RULING-NNN vs "doctrine" differences. Falsified
      first: confirmed in isolation that the literal 07:18/07:19 header
      strings from the incident compare unequal without the fix and
      equal with it, before trusting the fix. make verify: 690 passed.
      Pushed clean through pre-push's own full-suite gate.
    gate: "make verify"
---

# DOCS-TUTORIAL-SOW-2 — the flaky digest-comparison test, fixed

## 0 — what this is

DOCS-TUTORIAL-SOW-1 recorded a flaky test caught live (not invented): the
pre-push gate went red once on
`test_digest_matches_the_real_bash_script_on_the_same_commit_range`,
comparing a `07:18` header timestamp against a `07:19` one from two
subprocess calls a moment apart on the identical commit range. Retried and
passed clean, confirming it was a timing race, not a regression — noted as
`carry_forward` rather than fixed on the spot, since it was unrelated to
that session's documentation scope.

This filing picks that item up, small and self-contained enough to fix
directly with tests per the standing loop instruction (no ruling/charter
needed).

## 1 — the fix

The test already normalizes one legitimate source-vs-source difference
(RULING-NNN citations vs. the public package's generalized "doctrine")
via a small helper before asserting byte-identical output. Extended the
same helper to also strip the header's `HH:MM` timestamp, rather than
inventing a second mechanism.

Falsified before trusting it: reproduced the exact `07:18`/`07:19` header
strings from the live incident in isolation, confirmed they compare
unequal pre-fix and equal post-fix. Then ran the real test (8/8 pass,
including the fidelity test), then the full `make verify` gate (690
passed), then pushed — pre-push's own independent full-suite run passed
clean.

## CHANNEL AUDIT

Closes DOCS-TUTORIAL-SOW-1's only open `carry_forward` item. No new
carry-forward from this filing.

— Master (AGENT, RULING-206), 2026-08-17
