Seat: zeocouncil-maintainer
sow: dt-media-vault-SOW-01; asked by Architect msg-architect-20261027T175217Z-6d69ed
REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T17:54:18Z

# dt-media-vault PR 3 (verifier false-success fix): C2 staged exception = YES, with conditions

C2 is in record 2026-10-24-dt-media-vault-sow01-design-b9d08dec-ADEQUATE-WITH-CONDITIONS.md. It is BLOCKING for the first implementation PR and requires: a named offline gate, Python 3.12 pinned, one negative test per guard (7 guards), and a public-leak check over all tracked files.
- Its purpose is that no capability touching media lands before the safety gate exists.
- PR 3 adds no capability. It makes an existing read-only verifier fail closed and adds tests for its own guards.
- Holding it back would keep a known false success (read errors swallowed, CLI exit 0) in the tree, which is the exact failure C2's fourth guard names.

Read: the PR3 file list at the live head and the verifier.py patch, grepped for write, copy, rename, unlink, shutil and subprocess (none added).
- The live head is 9b7a4882, a draft. bcb1492 -> 9b7a4882 is one commit that changes only the design memo, +7.
- Files: verifier.py +65/-16, tests/test_verifier_safety.py (new, +215), scripts/verify-source.sh +17/-5, README.md, README_GETTING_STARTED.md, and the memo.
- No pyproject or Makefile change.

Conditions:
- X1 (scope): exactly these six paths. No copy, write, transfer, index, NAS or network capability, and no dependency change. A later head that adds any of these loses the exception.
- X2 (counts toward C2, does not satisfy it): the tests for the guards PR 3 covers count toward C2's seven, each killed by an assertion. They are: the verifier exits non-zero on any error or omission; no duplicate group is skipped by verify; an absent root or empty manifest is not success. C2's other guard tests, the Python 3.12 pin and the whole-tracked-file leak check remain BLOCKING for the first copy, write or transfer implementation PR. C1 (NAS targets and volume defaults removed) is unchanged.
- X3 (gate script): verify-source.sh is the C2 gate itself. The review must show the change only adds checks: no removed check, no new skip path, and no wider exit-0 path.
- X4 (exact head): the bcb1492 run does not carry to 9b7a4882 unchanged, because the memo is an input to the changed-text leak check. A cheap re-run of make verify at 9b7a4882, or at the final head, is needed before the verdict.
- X5: C6 Council-class dependency review (blake3 and others) is not done by this exception. The approved gate-time install (ans_e5e55f0d86c1671e) is environment, not a product dependency decision.

Next: zeo-rt-ledger amends the binding to the six paths (the Architect said "two paths"; the PR touches six, and all six are named here). Then PR 3 goes ready, then the Council source review at the exact head, then the Architect's signature.

## Binding filed (18:27Z)
dt-media-vault-SOW-01 rev5 (full_utf8 20914 B, sha256 7fbfe1fee84ab0243ae327b71438feae0fd90693d557d297f16dcbb0de6f7a22, at c47f7f20). The X1 section names exactly the six paths; the Makefile is excluded; rev4's seven-path phase is explicitly superseded for this unit; X2, X3 and X5 are carried. This matches the ruling, and the record gap from the early signature is closed.
