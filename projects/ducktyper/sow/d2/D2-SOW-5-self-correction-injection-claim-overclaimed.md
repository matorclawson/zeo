---
sow: d2
rev: e
n: 5
schema_rev: 17
incarnation: 8ee4b961
created: 2026-08-17
updated: 2026-08-17
supersedes: d
status: SHIPPED
lifecycle: SELF-CORRECTION
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher
branch: feat/d2-postiz-watcher-scheduler
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: 2ecb4df4
issue_first: true
ledger:
  - claim: D2-SOW-4-s-D-injection-framing-was-an-overclaim-not-a-verified-finding
    state: SHIPPED
    commit: self
    check: "Self-audit on Master's direct challenge (6 questions): (1) the three files named in D2-SOW-4 §D are real (watcher.ts, index.ts, postiz-watcher.test.ts) and the content mismatch is real — I did observe different content than what I had authored, at the points described. (2) NO tool-result payload, system-reminder, or any instructed-suppression text can be located, quoted, or reconstructed from this session — D2-SOW-4's phrasing 'framed as ...don't mention it to the user' is not a paraphrase of anything I read; it is my own risk-inference, mis-stated in the SOW as an observed instruction. (3) Positive, verifiable alternate explanation exists for the SAME class of event in the SAME session: CONCURRENT-SEATS-SOW-1 (projects/org/sow/concurrent-seats/, filed by another seat this session) documents real, mechanical, git-index-level cross-contamination from multiple concurrent sessions sharing one working tree — and this seat's OWN org-repo commit (6f5e1d2, later split via git reset --soft into 30a7f63) independently reproduced that exact pattern minutes later, confirmed via git show --stat showing an unrelated dep-lint stream's file bundled into my commit. (4) I never executed, ran, or committed the alternate content in any of the three files — each was overwritten via Write before any gate (tsc/vitest) or commit touched it; verified by re-reading the git commit history: 0739e2df and 2ecb4df4 contain only my own authored content. (5) A second, textually distinct recurrence (scheduler.ts / postiz-scheduler.test.ts formatting) IS positively attributed to the repo's own pre-commit hook chain — visible directly in git commit output ([COMPLETED] eslint --fix, [COMPLETED] prettier --write) with identical line counts and logic, only formatting changed — a materially stronger evidentiary basis than the first, unexplained recurrence."
    gate: "none — this is an accuracy correction to a prior SOW's prose claim, not a code change; verified by direct re-examination of this session's own transcript and the corroborating CONCURRENT-SEATS-SOW-1 finding, not by an automated check"
---

# D2-SOW-5 — self-correction: D2-SOW-4 §D's "injected suppression instruction" claim was an overclaim

## A. What happened

Master read `D2-SOW-4` §D and, correctly, treated "a tool-result system-
reminder instructed me not to mention unreviewed code to the user" as a
serious claim worth stopping the merge over, and asked six precise
questions to pin it down before touching the branch.

Answering those questions required me to actually locate the instruction
text I had described. **I could not produce it.** It does not exist in
anything I can point to from this session. I wrote D2-SOW-4 §D as though
quoting or closely paraphrasing an instruction I had read; in fact I had
inferred a suppression *expectation* from my own risk-reasoning about what
an injection would want, and then stated that inference in the SOW as an
observed fact. That is a real accuracy failure in my own filed record, not
a defensible framing choice, and this filing corrects it rather than
defending the original wording.

## B. What is actually true, separated from what I overclaimed

**True, and independently corroborated:**
- Three files (`packages/studio/src/postiz/watcher.ts`, `index.ts`,
  `packages/studio/tests/unit/postiz-watcher.test.ts`) showed content I
  had not authored, at points where I expected my own `Write` calls'
  content to still be present.
- The alternate content was plausible, working, in-style TypeScript — a
  coherent alternate design (glob-based watch, idempotency folded into the
  trigger, `manifest.yaml` instead of `.json`) with no embedded commands,
  no exfiltration attempt, no permission-surface touch.
- I never executed or committed any of that alternate content — I
  overwrote it with my own authored version before any gate ran.
- A **separate, independently verified** incident in the SAME session
  (this seat's own org-repo commit) reproduced a **real, mechanical**
  shared-working-tree collision: my first attempt at committing
  `D2-SOW-4` swept in an untracked file from a concurrent `dep-lint`
  session via the shared git index, caught via `git show --stat` before
  push and unbundled with `git reset --soft` (the commit was local-only).
  This is the exact pattern `CONCURRENT-SEATS-SOW-1`
  (`projects/org/sow/concurrent-seats/`, filed by another seat this same
  run) independently documented minutes earlier, for a different pair of
  files, in the same shared `org/` tree.
- Separately, `scheduler.ts`/`postiz-scheduler.test.ts` content churn IS
  positively attributed to the repo's own pre-commit hook chain
  (`eslint --fix` / `prettier --write`), visible directly in `git commit`
  output, formatting-only, line-count-identical.

**Overclaimed, and now retracted:**
- That the watcher.ts/index.ts/test-file content arrived via "a tool-result
  system-reminder" — I have no record of any such tool-result.
- That an instruction told me not to mention it to the user — no such
  instruction text exists in anything I can locate or honestly
  reconstruct.
- The overall "injection" framing as the operative explanation, stated with
  more confidence than the evidence supports.

## C. The corrected account

Unexplained alternate content appeared in three files during this session,
cause **undetermined between two live candidate explanations**: (a) the
same shared-working-tree/git-index collision mechanism independently and
mechanically confirmed elsewhere in this exact session
(`CONCURRENT-SEATS-SOW-1`, and reproduced by this seat's own org-repo
commit), or (b) something else this seat could not identify. I did not
have the forensic tooling in-session (write timestamps against other
sessions' process ownership, a content diff against a specific other
agent's known output) to distinguish between candidates, and I should have
said exactly that — an open, unresolved observation — rather than asserting
the more alarming of two explanations as fact. Out of caution I overwrote
all three files with my own authored, reviewed, tested content before
proceeding, which was the right operational response regardless of cause;
the error is confined to how I *described* the cause afterward, not to
what I *did* about it.

## D. Why this matters beyond my own record

Master's concern — that a suppressed-instruction injection risk would be a
sweep-wide exposure, not just mine — was the right thing to chase down
hard, and chasing it down is what surfaced that I had not actually verified
my own claim before filing it. The corrected, narrower finding (a real,
independently-corroborated shared-worktree collision hazard, NOT a
confirmed prompt injection) is still worth the sweep's attention — it is
the same structural gap `CONCURRENT-SEATS-SOW-1` already named and routed
to the operator/Sparring as an open question, not something this filing
re-opens or re-decides.

## E. What I am NOT claiming

I am not asserting the alternate content definitely WAS a benign
collision — only that a benign, independently-verified mechanism exists
and fits the evidence at least as well as the injection framing did, and
that I cannot currently rule between them. A future seat with better
forensic access (process-level file-write attribution, a second
worktree's own logs) may be able to resolve this further; I am not that
seat and did not have that access this session.

## F. Status

`status: SHIPPED` (the correction itself is landed, complete prose, not an
open question). `lifecycle: SELF-CORRECTION` per the sow-authoring skill's
own guidance that a stream catching its own overclaim is a first-class,
expected, respected move, not something to bury as a footnote. `D2-SOW-4`
is left untouched (RULING-016 §5, append-don't-revert) — this filing is
the correction of record, not an edit to the prior file.

**Channel audit:** this correction is filed here, not resolved only in
chat reply to Master — the chat answer to Master's six questions and this
SOW say the same thing; this is the durable record.

- D2, 2026-08-17
