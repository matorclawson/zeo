---
sow: always-on-book-recon
n: 46
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Two standalone student notebooks, separate worked instructor notebooks,
  ninety minute guide and distribution archives execute successfully and are available
  before class
restaufwand: Finish remote upload checks and distribute; operator classroom use and
  observations remain unmeasured
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 class in thirty minutes requires Chapter 2 notebooks
  for ninety minutes
---

# SOW-46: Deliver standalone Chapter 2 ninety minute classroom pack

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

## Operator deadline and delivered material

The operator requested Chapter 2 Jupyter notebooks for a ninety-minute class starting in thirty minutes, with the depth of an incremental, executable technical textbook. The existing successor A/B pair is planned for substantially longer work and depends on the repository. This classroom edition is a separately named, standalone ninety-minute path; the longer successor assignments remain preserved.

Product commit a32524ae9085ff9c0b73bb08b2fd0ae1b884983d adds book/always_on/classroom/ch02-90min-v1/ and scripts/build_ch02_classroom_v1.py on the existing product PR 94 branch. Two student notebooks each contain 25 cells; two instructor notebooks contain 28 cells each, with worked exercise implementations and additional transfer checks. The guide assigns every minute of the ninety-minute core and supplies an extension bank. Student and instructor ZIPs are separate. The local download paths were delivered to the operator while the mandatory push gate runs, so repository transport does not consume the classroom preparation window.

Notebook 1 teaches strict schemas, authoritative prices and need, builds a student calculation and invokes it through the actual book ExecutableTool. Notebook 2 exposes the actual Dispatcher, repairs an allowlist defect and authority-order defect with handler-event evidence, then connects a shared reservation rule to both stock reporting and draft validation. Positive cases reject blanket-refusal solutions. Changed products, prices, empty catalogs, duplicate identities, reservations and output-after-effect cases supply transfer and edge coverage.

## Provenance, compatibility and evidence

Reference definitions are extracted from book/always_on/learner/ch02.py at 4baba0a1c051d9d02af552b95a14a5b9c76f3f13. Their source hash is embedded in every notebook. The multi-exception syntax is spelled with parentheses for Python 3.10+; a scoped Ruff configuration preserves this compatibility. The reservation factory is explicitly labelled as a classroom extension, not a claim about an unchanged book boundary. No production runtime source or existing 32-unit release artifact changed.

All four final notebooks passed nbformat validation, Python 3.10 grammar parsing and execution in fresh Python 3.14.3 kernels with Pydantic 2.13.4. Instructor checks passed, including novel product arithmetic, empty/duplicate catalog behavior, connected reservation results and handler-effect ordering. Student notebooks executed without cell errors while retaining expected NEEDS_WORK feedback. The verification-v1.json receipt records exact hashes, cell counts, tested versions and limits. Student ZIP membership excludes instructor notebooks, instructor-only checks and the teaching answer guide; ZIP integrity checks passed. Ruff lint and format passed, and the existing complete exercise release verifier still passes all 32 units.

Actual Python 3.10 runtime execution and the Colab browser UI were not tested. The syntax is checked for 3.10 and all notebook execution is local Jupyter on the recorded version. Each notebook provides a Pydantic installation command only if needed; there is no repository clone, model key or live supplier prerequisite. No package was newly installed during authoring.

## Teaching and remaining evidence

The assumed cohort knows functions, dictionaries, exceptions and basic Python classes. An optional text question asked for a different baseline; no answer has arrived. Four core exercises, progressive hints, explicit prediction prompts, intermediate observations, causal traces and an exit ticket implement the requested depth. No external author endorsement or calibrated quality score is claimed.

The teacher receives the exact schedule, misconception/answer map, additional transfer cases, assessment rubric and anonymous classroom observation instructions. Ninety minutes is the planned duration; classroom completion and learning outcomes remain unknown until observed. The operator can review the local artifacts immediately. Remote product and org branches continue through required checks; no protected merge or site deployment is needed to use these standalone files in class.

All decisions and findings to this point are filed in this SOW chain: yes.
