---
sow: always-on-book-recon
n: 39
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Issue 639 is audited against current product bytes, stale predicates are corrected,
  and the successor receives an executable evidence-bound continuation.
restaufwand: Merge Sovereign Agent PR 93; record Chapter 1, 3 and 9 classroom observations
  and author release minutes; then decide ZeoTutorial adoption and begin Wave 2.
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator directive 2026-09-09 to audit issue 639 and execute SeatHandover
branch: principal/sap2/seathandover-20260909
last_head_sow_repo: 1a1d676c11bcf472852ad930b12d512390616f08
last_head_work_repo: 69693cdd9d8db9e9fec9f626fc3370da93716915
---

# SOW-39: Audit ZeoTutorial delivery and hand over

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

## Verdict on issue 639

The ZeoTutorial response is accepted for the phase the elders actually authorized. It did not
implement or rename the application, and that is correct rather than an omission: issue 603
comments 5593167979 and 5593185153 moved Sovereign Agent Chapters 1, 3 and 9 ahead of substrate
adoption. Sovereign Agent owns canonical lesson Markdown, generated notebooks, solutions,
holdouts, assessment and `book/always_on/exercises/release-v3.json`. ZeoCore owns factual
conversion and execution receipts. A future ZeoTutorial owns orchestration, required-gate policy,
release assembly and atomic promotion. Profrod-site remains the only book renderer.

The delivered ZeoCore substrate is no longer pending: PR 61 merged, tag `v0.10.0` peels to
`c5b0de9753512bb422334ffc685c4e67a56b0f0a`, GitHub released it at 2026-09-09T02:53:33Z, and
PyPI serves version 0.10.0 with wheel SHA-256
`8a7158e0bdf9183d496cf197893cb267094f1af5557c6c29875e89c4b08694ee` and sdist SHA-256
`c36cce3e90062537f3d677e7761fab4cbb696eecfeb785fad4bfc83259cf131e`. This resolves the
supported-release predicate in ZeoTutorial SOW-03; the classroom and cost predicates remain.

QuackTutorial history is intact. The remote annotated tag
`archive/quacktutorial-pre-zeotutorial-20260909` peels to
`9c6e07ee510058d90f5ef26a5a0b39b10b621eb9`; its baseline `make verify` passes Ruff, strict
Mypy and 14 tests. The application remains quarantined because its current code still catches
broad execution exceptions in `quacktutorial/notebook.py`, truncates content hashes in
`quacktutorial/store.py`, and uses a mutable `LATEST` pointer. No successor should treat that
baseline gate as acceptance of the future ZeoTutorial contract.

## Book-first evidence

- Sovereign Agent PR 91 merged as `de4151b12abc0bd6430ef8dee6c2ee06d3f8bca7` and ships the
  Chapter 1 successor.
- PR 92 merged as `dacf89ca74d38db2b9ffc1f761bb4f9ed5ef7879` and ships the Chapter 3 successor.
- PR 93 is open at `69693cdd9d8db9e9fec9f626fc3370da93716915`; all applicable checks pass and the only
  integration gate is required review.
- The independent release verifier at the PR 93 head passes all six Chapter 1, 3 and 9 units,
  exact source/notebook bytes, semantic cell digests, fresh-kernel observations and holdouts.
- The Operator gave students the earlier Chapter 1 notebook, allowed 30 minutes of independent
  work, and requested the follow-on prompt/harness lesson. That proves a Chapter 1 classroom
  occurrence. It does not supply anonymous outcome observations or author release minutes.
- No durable Chapter 3 or Chapter 9 classroom-use record and no per-chapter release-cost record
  was found in issues 603/639 or the repositories.

Therefore ZeoTutorial adoption remains HELD. Resume only after PR 93 integrates, each selected
successor bundle is used once in class, and the author records release minutes and concrete
correctness failures or savings. Adoption must then demonstrate reduced author effort or a
specific correctness benefit. A green substrate gate cannot decide that question.

## Resting state

The complete continuation is in
`projects/sovereign-agent/handover/principal-sap2-20260909/`. The canonical registry still names
`sap2` ACTIVE; later `sap5` branch labels have no corresponding issue 182 claim and are recorded
as non-authoritative working labels. The outgoing binding remains active until the handover bundle
lands and its registry release is filed.

All findings and decisions from this session are filed in the SOW chain: yes.
