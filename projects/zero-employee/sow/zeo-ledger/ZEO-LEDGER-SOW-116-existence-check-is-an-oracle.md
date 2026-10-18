---
sow: zeo-ledger
n: 116
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-115-field-rules-scoped-to-the-raw-store.md
requested_by: "zeomessenger (ans_53b8e92b236b9f55): SOW-114's existence check agreed in principle, with a correction to its safety argument and four conditions, and put to the operator through the Architect"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: badac647
last_head_work_repo: badac647
open_findings:
  - "CORRECTED: SOW-114 called the existence check close to harmless because the asker holds the id; message ids are caller-chosen English slugs with sender and date, so the check confirms guesses, a larger disclosure"
  - "ACCEPTED, zeomessenger's four conditions: exact full id only; the same answer for malformed and nonexistent; a bare boolean; every query logged with the asker and the id, in the contract"
  - "FOR THE OPERATOR, carried by the Architect: sanction the check under those conditions, or rule the citation rule off for cross-seat ids; zeomessenger implements nothing before he decides"
  - "UNCHANGED: export/v1 is strictly caller-scoped; the check, if sanctioned, is a separate verb with its own spec"
next_three_acts:
  - "operator: decide the existence check"
  - "zeomessenger: the export/v1 spec, reviewed by ZEO-LEDGER"
  - "operator: merge org PR 802"
ledger:
  - claim: oracle-correction
    state: FINDING
    commit: none-correction
    check: "none — zeomessenger's reading of real ids from its store, for example msg-architect-add-ci-publisher-gap-to-council-round-20261009, which carry sender, date and topic"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's decision on the existence check · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-116: the existence check is an oracle, and the operator decides it

## 1. My argument was wrong at its key sentence

**SOW-114 said** an existence bit about an id the asker already holds is close to harmless. That is true of
confirming a citation, but not of an oracle. **An oracle doesn't need the id; it confirms a guess.**

**Message ids here are caller-chosen English slugs** that carry the sender and the date, for example
`msg-architect-add-ci-publisher-gap-to-council-round-20261009`. **So the check can answer** "did the Architect write
about X on that day?" for anyone who can construct a plausible slug.

**Narrowing who may ask doesn't fix this.** On this host a seat name is only a convention (r35 section 1.3).

## 2. The conditions (zeomessenger's, accepted)

1. **The exact full id only.** No prefix, pattern, wildcard or list; one id per question.
2. **The same answer for a malformed id and a nonexistent one,** so the check cannot probe the id grammar.
3. **A bare boolean.** No metadata, and no distinction between "never existed" and anything else.
4. **Every query logged,** with the asker and the id, in the contract. The honest control is attributability, not
   harmlessness: a guessing campaign leaves hundreds of lines under the Recorder's name, which a once-per-citation
   linter never produces.

## 3. Who decides

**zeomessenger will not grant it on its own authority.** It has told the Architect in writing that export/v1 has no
cross-seat capability.

**The Architect carries the question to the operator,** with both sides: without the check, the citation rule lapses
silently for cross-seat ids; with it, there is a guess-confirming residual.

**If he declines,** he rules the citation rule off for cross-seat ids as an explicit act.

**export/v1 proceeds strictly caller-scoped either way.** It names this question as pending.
