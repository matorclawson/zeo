---
sow: always-on-book-recon
n: 49
schema_rev: 17
project: sovereign-agent
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: All sixteen chapters have two ninety minute student notebooks with matching
  Markdown, explicit foundations, construction, diagnosis, transfer, separate instructor
  solutions and fresh kernel evidence
restaufwand: 32
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 implement every chapter with self contained ninety
  minute notebooks
---

# SOW-49: Implement thirty two self contained ninety minute chapter notebooks

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

AGENT execution. The operator authorizes implementation across the entire book. The prior companion recon and SOWs 34–35 established two core practical units per chapter: construction and connection, then failure investigation, repair and transfer. The operator now sets ninety minutes for each notebook, superseding the earlier shorter timing estimates and the special Chapter 2 ninety-minute pair. Sixteen chapters therefore receive thirty-two dedicated-work notebooks. Existing published editions remain intact.

The new course retains real runtime construction and failure paths from the thirty-two existing exercise units. It adds explicit learning outcomes, a complete ninety-minute activity schedule, first-use concept and library teaching, incremental executable worked examples, prediction/retrieval prompts, a new changed-constraint task, progressive hints and separately distributed instructor solutions. A beginner to a new library must not be sent away to read another chapter before the exercise makes sense.

Each notebook includes an integrity-checked frozen support runtime in a collapsed setup cell. It needs no repository checkout or previous kernel. Standard-library setup operations are explained. Python 3.14 and Pydantic 2 are declared installation prerequisites for the complete source runtime, not assumed knowledge. Unit B uses an explicitly labelled supplied reference start when there is no learner handoff; it never claims this is learner-authored evidence. A valid learner handoff can replace that start and is checked before execution.

Canonical student Markdown is converted by the locked Jupytext toolchain. The release includes thirty-two instructor notebook/Markdown counterparts, sixteen teaching guides, a course index, chapter packs and complete student/instructor archives. The existing publication manifest and org distribution ticket expose the current materials. Tests check independent fresh-kernel starts, repeated execution, Markdown parity, learner callback invocation, plausible incorrect solutions, transfer holdouts, archive contents and all chapter/unit coverage. The normal repository gate remains required.

The product branch master/book-notebooks-20260909 starts from fresh origin/main 444c5f6. Product worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-wave2-20260909. All classroom timing remains planned until observed; no computational scalar is a claim of equivalence to a named author or measured learning gains. No live supplier, model credentials, OS containment or host-deployment success is inferred from the offline core.
