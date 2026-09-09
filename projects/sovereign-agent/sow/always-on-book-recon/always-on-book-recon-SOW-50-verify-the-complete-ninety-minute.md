---
sow: always-on-book-recon
n: 50
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: All thirty two student units and matching instructor materials execute
  independently and are published with verified ticket links
restaufwand: Repository gate, commit, remote publication, download verification and
  ticket update remain in progress
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 implement self contained ninety minute notebooks
  for every chapter
---

# SOW-50: Verify the complete ninety minute practical course

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Implementation and notebook execution from SOW 49 are complete locally. Publication is still in progress; this receipt does not claim a remote delivery. The product branch remains master/book-notebooks-20260909 at base 444c5f6, with all reviewed changes explicitly staged. The org charter was rebased onto fresh origin/main without conflict; its current commit is b0cffbb3.

The new book/always_on/practicals/ninety-minute-v1 edition contains thirty-two student notebooks and thirty-two worked notebooks, each with canonical matching Markdown, sixteen chapter teaching guides, sixteen chapter indices, a course index, thirty-two chapter archives and two complete archives. Each student unit has its own ninety-minute plan, yielding forty-eight planned study hours. Existing published editions are preserved. PUBLICATION.json and the stable exercises README expose the new course.

Each unit introduces its specialized concepts with runnable examples. Shared foundations teach Python data representation and APIs, Pydantic and SQLite where used. Chapter-specific material covers model envelopes, tools and snapshots, bounded loops, memory, skills, messaging, scheduling, exact approvals, uncertain effects, worker fencing, dispatch isolation, evaluation, controlled improvement, delegation, restoration and acceptance. Unit A constructs and connects the real chapter runtime. Unit B reproduces and repairs a real fault. Both use prediction, retrieval, progressive hints and an additional changed-constraint task; Unit B explicitly retrieves that invariant from memory and asks for a new independent case. Instructor solutions and holdouts are distributed separately.

The frozen support runtime removes checkout and prior-kernel prerequisites. Python 3.14 and Pydantic 2 are explicit setup requirements. Unit B prepares a real successful Unit A artifact as a labelled SUPPLIED_REFERENCE start, or validates an explicitly selected learner artifact. Reference preparation is never credited as learner construction. Imported runtime modules are checked to originate inside the embedded course root.

The execution run recorded in verification-v1.json passed all sixty-four independent kernels, all sixty-four repeated executions in one kernel, and all sixteen selected learner handoff pairs. All instructor core holdouts and additional transfer holdouts passed. Untouched student exercises remain EXPECTED_UNFINISHED. All sixty-four canonical conversions reproduce byte-identical notebooks. Twenty-seven focused negative tests passed, covering wrong constant answers, fabricated returned errors, exact types, input mutation, false receipts, missing handoffs and payload provenance. A discovered bool-to-int equality loophole in mutation detection was repaired with recursive exact-type comparison and the entire execution run repeated successfully.

The pilot exposed missing BaseModel and append_event imports, both repaired before the final run. The download audit exposed chapter ZIP filename mismatches, repaired in the indices and authoring tool. Archive verification now checks exact members, bytes, integrity, student/instructor separation and links both in repository indices and inside all thirty-four archives. The complete student ZIP is about fourteen MiB; the instructor ZIP about twenty-eight MiB.

The full make verify is running in /tmp/course-make-verify-v1.log; do not infer its outcome from this receipt. After it passes, commit by the reviewed explicit pathspec, publish with the mandatory pre-push gate, open a protected-trunk PR, verify every published edition file against its local bytes, and update org issue 666 with commit-pinned links. File the next resting receipt with those actual results. Protected merge is not self-authorized by the merge ritual.

Ninety minutes is the teaching plan, not an observed completion duration. Instructor explanation quality and classroom outcomes remain human observations. Offline fixture results do not certify live providers, phone delivery, OS containment or supported-host operation. No computational score claims equivalence to a named author. All decisions and findings through this execution checkpoint are filed in the SOW chain: yes.
